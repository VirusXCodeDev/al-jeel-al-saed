import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/features/lessons/data/datasources/lessons_remote_datasource.dart';
import 'package:app/features/lessons/data/models/lesson_details_model.dart';
import '../cubit/lesson_player_cubit.dart';
import '../cubit/lesson_player_state.dart';

// ── Entry ─────────────────────────────────────────────────────────────────────

class LessonPlayerScreen extends StatelessWidget {
  final List<String> lessonIds;
  final int initialIndex;
  final String chapterTitle;
  final String courseTitle;

  const LessonPlayerScreen({
    super.key,
    required this.lessonIds,
    required this.initialIndex,
    required this.chapterTitle,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LessonPlayerCubit(
        LessonsRemoteDatasource(ApiService()),
        lessonIds: lessonIds,
        chapterTitle: chapterTitle,
        initialIndex: initialIndex,
      )..loadLesson(),
      child: _LessonPlayerView(courseTitle: courseTitle),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _LessonPlayerView extends StatelessWidget {
  final String courseTitle;
  const _LessonPlayerView({required this.courseTitle});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LessonPlayerCubit, LessonPlayerState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: switch (state) {
            LessonPlayerInitial() || LessonPlayerLoading() =>
              const _LessonSkeleton(),
            LessonPlayerError(:final message) => Column(
                children: [
                  _VideoPlaceholder(title: courseTitle),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.error_outline_rounded,
                                size: 48, color: AppColors.error),
                            const SizedBox(height: 16),
                            Text(message,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: AppColors.descriptionColor)),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<LessonPlayerCubit>()
                                  .loadLesson(),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary),
                              child: const Text('إعادة المحاولة',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            LessonPlayerLoaded(
              :final lesson,
              :final chapterTitle,
              :final lessonIndex,
              :final totalLessons,
            ) =>
              _LoadedBody(
                lesson: lesson,
                courseTitle: courseTitle,
                chapterTitle: chapterTitle,
                lessonIndex: lessonIndex,
                totalLessons: totalLessons,
              ),
          },
        );
      },
    );
  }
}

// ── Loaded body ───────────────────────────────────────────────────────────────

enum _PlayerTab { description, attachments }

class _LoadedBody extends StatefulWidget {
  final LessonDetailsModel lesson;
  final String courseTitle;
  final String chapterTitle;
  final int lessonIndex;
  final int totalLessons;

  const _LoadedBody({
    required this.lesson,
    required this.courseTitle,
    required this.chapterTitle,
    required this.lessonIndex,
    required this.totalLessons,
  });

  @override
  State<_LoadedBody> createState() => _LoadedBodyState();
}

class _LoadedBodyState extends State<_LoadedBody> {
  VideoPlayerController? _vpCtrl;
  ChewieController? _chewieCtrl;
  YoutubePlayerController? _ytCtrl;
  bool _navigatingToFullscreen = false;

  _PlayerTab _tab = _PlayerTab.description;

  String? get _videoUrl => widget.lesson.videoUrl;

  bool get _isYouTube {
    final url = _videoUrl ?? '';
    return url.contains('youtube.com') || url.contains('youtu.be');
  }

  String? get _youTubeId =>
      _isYouTube ? YoutubePlayer.convertUrlToId(_videoUrl ?? '') : null;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  @override
  void didUpdateWidget(_LoadedBody old) {
    super.didUpdateWidget(old);
    if (old.lesson.id != widget.lesson.id) {
      // Capture refs and null them out immediately so the widget tree rebuilds
      // without them — deferred dispose prevents flushSemantics crash that
      // happens when a Chewie/YT controller is disposed mid-frame.
      final oldChewie = _chewieCtrl;
      final oldVp = _vpCtrl;
      final oldYt = _ytCtrl;
      oldYt?.removeListener(_onYTStateChange);
      _chewieCtrl = null;
      _vpCtrl = null;
      _ytCtrl = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        oldChewie?.dispose();
        oldVp?.dispose();
        oldYt?.dispose();
      });
      _initVideo();
    }
  }

  void _initVideo() {
    if (_isYouTube) {
      final id = _youTubeId;
      if (id == null) return;
      _ytCtrl = YoutubePlayerController(
        initialVideoId: id,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          enableCaption: false,
          disableDragSeek: false,
          loop: false,
        ),
      );
      // Intercept the YouTube player's built-in fullscreen toggle
      _ytCtrl!.addListener(_onYTStateChange);
      if (mounted) setState(() {});
    } else {
      final url = _videoUrl;
      if (url == null || url.isEmpty) return;
      _vpCtrl = VideoPlayerController.networkUrl(Uri.parse(url))
        ..initialize().then((_) {
          if (!mounted) return;
          _chewieCtrl = ChewieController(
            videoPlayerController: _vpCtrl!,
            autoPlay: false,
            looping: false,
            allowFullScreen: true,
            routePageBuilder: (ctx, anim, secAnim, provider) =>
                _RegularFullscreenPage(vpCtrl: _vpCtrl!),
            placeholder: const ColoredBox(color: Colors.black),
            materialProgressColors: ChewieProgressColors(
              playedColor: AppColors.primary,
              handleColor: AppColors.primary,
              backgroundColor: Colors.white24,
              bufferedColor: Colors.white38,
            ),
          );
          setState(() {});
        });
    }
  }

  void _onYTStateChange() {
    final ctrl = _ytCtrl;
    if (ctrl == null || _navigatingToFullscreen) return;
    if (ctrl.value.isFullScreen) {
      _navigatingToFullscreen = true;
      ctrl.toggleFullScreenMode();
      final id = _youTubeId;
      if (id == null) {
        _navigatingToFullscreen = false;
        return;
      }
      final position = ctrl.value.position;
      ctrl.pause();
      // Defer to after the current frame so we don't push mid-draw
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          _navigatingToFullscreen = false;
          return;
        }
        Navigator.of(context)
            .push(MaterialPageRoute(
              builder: (_) =>
                  _YTFullscreenPage(videoId: id, startAt: position),
            ))
            .then((_) {
          _navigatingToFullscreen = false;
          if (mounted) ctrl.play();
        });
      });
    }
  }

  void _disposeAll() {
    _ytCtrl?.removeListener(_onYTStateChange);
    _chewieCtrl?.dispose();
    _vpCtrl?.dispose();
    _ytCtrl?.dispose();
    _chewieCtrl = null;
    _vpCtrl = null;
    _ytCtrl = null;
  }

  @override
  void dispose() {
    _disposeAll();
    super.dispose();
  }

  bool get _hasNext => widget.lessonIndex < widget.totalLessons - 1;
  bool get _hasPrev => widget.lessonIndex > 0;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LessonPlayerCubit>();
    final lesson = widget.lesson;

    return Column(
      children: [
        // Video at natural 16:9 — AspectRatio handles height, no LayoutBuilder needed
        AspectRatio(
          aspectRatio: 16 / 9,
          child: _VideoSection(
            isYouTube: _isYouTube,
            ytCtrl: _ytCtrl,
            vpCtrl: _vpCtrl,
            chewieCtrl: _chewieCtrl,
            courseTitle: widget.courseTitle,
          ),
        ),

        // Everything else fills the remaining height
        Expanded(
          child: Column(
            children: [
              // Title + chapter
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      lesson.title,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.chapterTitle} - الدرس ${widget.lessonIndex + 1}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Tab selector
              _TabSelector(
                active: _tab,
                onChanged: (t) => setState(() => _tab = t),
              ),

              const SizedBox(height: 4),

              // Tab content fills remaining
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _tab == _PlayerTab.description
                      ? _DescriptionTab(
                          key: const ValueKey('desc'),
                          description: lesson.description,
                        )
                      : _AttachmentsTab(
                          key: const ValueKey('attach'),
                          pdfLink: lesson.pdfLink,
                          pdfName: lesson.title,
                        ),
                ),
              ),

              // Bottom nav
              _BottomNav(
                hasPrev: _hasPrev,
                hasNext: _hasNext,
                quizId: lesson.quiz?.id,
                onPrev: _hasPrev ? cubit.goPrev : null,
                onNext: _hasNext ? cubit.goNext : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Skeleton loading ──────────────────────────────────────────────────────────

class _LessonSkeleton extends StatelessWidget {
  const _LessonSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Video placeholder
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(color: Colors.black),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Title + subtitle
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        height: 20,
                        width: 200,
                        decoration: BoxDecoration(
                          color: AppColors.fillColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 14,
                        width: 140,
                        decoration: BoxDecoration(
                          color: AppColors.fillColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Tab selector
                Container(
                  height: 48,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.fillColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                const SizedBox(height: 16),

                // Description lines
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(6, (i) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          height: 14,
                          width: i == 5 ? 160 : double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.fillColor,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Video section (inline) ────────────────────────────────────────────────────

class _VideoSection extends StatelessWidget {
  final bool isYouTube;
  final YoutubePlayerController? ytCtrl;
  final VideoPlayerController? vpCtrl;
  final ChewieController? chewieCtrl;
  final String courseTitle;

  const _VideoSection({
    required this.isYouTube,
    required this.ytCtrl,
    required this.vpCtrl,
    required this.chewieCtrl,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    // Parent (AspectRatio 16/9) owns the sizing — just fill it with a Stack.
    return Stack(
      fit: StackFit.expand,
      children: [
        // Player — ExcludeSemantics prevents flushSemantics crashes from
        // the WebView (YouTube) or Chewie's internal Semantics nodes.
        ExcludeSemantics(
          child: ColoredBox(
            color: Colors.black,
            child: isYouTube && ytCtrl != null
                ? YoutubePlayer(
                    controller: ytCtrl!,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: AppColors.primary,
                    progressColors: const ProgressBarColors(
                      playedColor: AppColors.primary,
                      handleColor: AppColors.primary,
                    ),
                  )
                : chewieCtrl != null
                    ? Chewie(controller: chewieCtrl!)
                    : const Center(
                        child: Icon(Icons.play_circle_outline_rounded,
                            color: Colors.white38, size: 64),
                      ),
          ),
        ),

        // Top gradient — IgnorePointer so it never intercepts taps on the player
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.65),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),

        // Back button + title — only the IconButton needs hit-testing;
        // the title text is wrapped in IgnorePointer so it never blocks
        // taps on the play/pause area of the video.
        Positioned(
          top: MediaQuery.of(context).padding.top + 2,
          left: 4,
          right: 4,
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 20),
                onPressed: () => Navigator.of(context).pop(),
              ),
              Expanded(
                child: IgnorePointer(
                  child: Text(
                    courseTitle,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ),
      ],
    );
  }
}

class _VideoPlaceholder extends StatelessWidget {
  final String title;
  const _VideoPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: Colors.black),
          const Center(
            child: Icon(Icons.play_circle_outline_rounded,
                color: Colors.white24, size: 64),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 2,
            left: 4,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

// ── YouTube fullscreen page ───────────────────────────────────────────────────

class _YTFullscreenPage extends StatefulWidget {
  final String videoId;
  final Duration startAt;

  const _YTFullscreenPage({required this.videoId, required this.startAt});

  @override
  State<_YTFullscreenPage> createState() => _YTFullscreenPageState();
}

class _YTFullscreenPageState extends State<_YTFullscreenPage> {
  late final YoutubePlayerController _ctrl;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _ctrl = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: YoutubePlayerFlags(
        autoPlay: true,
        startAt: widget.startAt.inSeconds,
        mute: false,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          ExcludeSemantics(
            child: Center(
              child: YoutubePlayer(
                controller: _ctrl,
                showVideoProgressIndicator: true,
                progressIndicatorColor: AppColors.primary,
                progressColors: const ProgressBarColors(
                  playedColor: AppColors.primary,
                  handleColor: AppColors.primary,
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: SafeArea(
              child: IconButton(
                icon: const Icon(Icons.fullscreen_exit_rounded,
                    color: Colors.white, size: 28),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Regular video fullscreen page ─────────────────────────────────────────────

class _RegularFullscreenPage extends StatefulWidget {
  final VideoPlayerController vpCtrl;

  const _RegularFullscreenPage({required this.vpCtrl});

  @override
  State<_RegularFullscreenPage> createState() => _RegularFullscreenPageState();
}

class _RegularFullscreenPageState extends State<_RegularFullscreenPage> {
  late final ChewieController _chewieCtrl;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _chewieCtrl = ChewieController(
      videoPlayerController: widget.vpCtrl,
      autoPlay: true,
      looping: false,
      allowFullScreen: false,
      deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
      materialProgressColors: ChewieProgressColors(
        playedColor: AppColors.primary,
        handleColor: AppColors.primary,
        backgroundColor: Colors.white24,
        bufferedColor: Colors.white38,
      ),
    );
  }

  @override
  void dispose() {
    _chewieCtrl.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          ExcludeSemantics(child: Center(child: Chewie(controller: _chewieCtrl))),
          Positioned(
            top: 12,
            left: 12,
            child: SafeArea(
              child: IconButton(
                icon: const Icon(Icons.fullscreen_exit_rounded,
                    color: Colors.white, size: 28),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tab selector ──────────────────────────────────────────────────────────────

class _TabSelector extends StatelessWidget {
  final _PlayerTab active;
  final ValueChanged<_PlayerTab> onChanged;

  const _TabSelector({required this.active, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.fillColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _TabItem(
            label: 'الوصف',
            isActive: active == _PlayerTab.description,
            onTap: () => onChanged(_PlayerTab.description),
          ),
          _TabItem(
            label: 'المرفقات',
            isActive: active == _PlayerTab.attachments,
            onTap: () => onChanged(_PlayerTab.attachments),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color:
                  isActive ? AppColors.textColor : AppColors.descriptionColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Description tab ───────────────────────────────────────────────────────────

class _DescriptionTab extends StatelessWidget {
  final String? description;
  const _DescriptionTab({super.key, this.description});

  @override
  Widget build(BuildContext context) {
    if (description == null || description!.trim().isEmpty) {
      return const _EmptyState(message: 'لا يوجد وصف لهذا الدرس');
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Text(
        description!,
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontFamily: AppConstants.fontFamily,
          fontSize: 14,
          height: 1.8,
          color: AppColors.textColor,
        ),
      ),
    );
  }
}

// ── Attachments tab ───────────────────────────────────────────────────────────

class _AttachmentsTab extends StatelessWidget {
  final String? pdfLink;
  final String pdfName;
  const _AttachmentsTab({super.key, this.pdfLink, required this.pdfName});

  @override
  Widget build(BuildContext context) {
    if (pdfLink == null || pdfLink!.trim().isEmpty) {
      return const _EmptyState(message: 'لا توجد مرفقات لهذا الدرس');
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [_PdfCard(url: pdfLink!, name: '$pdfName.pdf')],
    );
  }
}

// ── Shared empty state ────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImages.emptyCourse, width: 200, fit: BoxFit.contain),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── PDF card ──────────────────────────────────────────────────────────────────

class _PdfCard extends StatelessWidget {
  final String url;
  final String name;
  const _PdfCard({required this.url, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.strokeColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.picture_as_pdf_rounded,
                color: AppColors.error, size: 30),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _launch(url),
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: const Text('عرض'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _launch(url),
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('تنزيل'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launch(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

// ── Bottom nav ────────────────────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
  final bool hasPrev;
  final bool hasNext;
  final String? quizId;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  const _BottomNav({
    required this.hasPrev,
    required this.hasNext,
    required this.quizId,
    this.onPrev,
    this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final showQuiz = quizId != null && !hasNext;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (hasPrev)
              _NavButton(
                label: 'السابق',
                icon: Icons.chevron_right_rounded,
                iconOnRight: true,
                filled: false,
                onTap: onPrev,
              )
            else
              const SizedBox(width: 80),
            const Spacer(),
            if (showQuiz)
              _NavButton(
                label: 'أختبر نفسك',
                icon: Icons.quiz_rounded,
                iconOnRight: false,
                filled: true,
                color: AppColors.secondary,
                onTap: () {},
              )
            else if (hasNext)
              _NavButton(
                label: 'التالي',
                icon: Icons.chevron_left_rounded,
                iconOnRight: false,
                filled: true,
                onTap: onNext,
              ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool iconOnRight;
  final bool filled;
  final Color? color;
  final VoidCallback? onTap;

  const _NavButton({
    required this.label,
    required this.icon,
    required this.iconOnRight,
    required this.filled,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!iconOnRight) ...[Icon(icon, size: 20), const SizedBox(width: 4)],
        Text(
          label,
          style: TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: filled ? Colors.white : c,
          ),
        ),
        if (iconOnRight) ...[const SizedBox(width: 4), Icon(icon, size: 20)],
      ],
    );
    if (filled) {
      return ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: c,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: child,
      );
    }
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: c,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      child: child,
    );
  }
}
