import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class SortDropdownButton extends StatefulWidget {
  final String activeSortBy;
  final String defaultSortBy;
  final List<(String, String)> options;
  final void Function(String) onSortSelected;
  final bool isDark;

  const SortDropdownButton({
    super.key,
    required this.activeSortBy,
    required this.defaultSortBy,
    required this.options,
    required this.onSortSelected,
    required this.isDark,
  });

  @override
  State<SortDropdownButton> createState() => _SortDropdownButtonState();
}

class _SortDropdownButtonState extends State<SortDropdownButton> {
  final _layerLink = LayerLink();
  OverlayEntry? _overlay;

  bool get _isActive => widget.activeSortBy != widget.defaultSortBy;

  @override
  void didUpdateWidget(SortDropdownButton old) {
    super.didUpdateWidget(old);
    _overlay?.markNeedsBuild();
  }

  @override
  void dispose() {
    _close();
    super.dispose();
  }

  void _toggle() => _overlay != null ? _close() : _open();

  void _open() {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    _overlay = OverlayEntry(builder: (overlayCtx) {
      return Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _close,
              child: const SizedBox.expand(),
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor:
                isRtl ? Alignment.bottomLeft : Alignment.bottomRight,
            followerAnchor:
                isRtl ? Alignment.topLeft : Alignment.topRight,
            offset: Offset(0, 6.h),
            child: Material(
              elevation: 0,
              color: Colors.transparent,
              child: Container(
                width: 210.w,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.strokeColor),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: widget.options.asMap().entries.map((entry) {
                    final i = entry.key;
                    final opt = entry.value;
                    final isSelected = widget.activeSortBy == opt.$1;
                    final isLast = i == widget.options.length - 1;

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        _close();
                        widget.onSortSelected(opt.$1);
                      },
                      child: Column(
                        children: [
                          if (i > 0)
                            Container(
                              height: 0.5,
                              margin: EdgeInsets.symmetric(horizontal: 12.w),
                              color: AppColors.strokeColor,
                            ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                                14.w, 11.h, 14.w, isLast ? 12.h : 11.h),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    opt.$2,
                                    style: (isSelected
                                            ? monsterSemiBold(overlayCtx)
                                            : monsterRegular(overlayCtx))
                                        .copyWith(
                                      fontSize: Dimensions.fontSize13,
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.textColor,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(Icons.check_rounded,
                                      color: AppColors.primary,
                                      size: 16.w),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      );
    });
    Overlay.of(context).insert(_overlay!);
  }

  void _close() {
    _overlay?.remove();
    _overlay = null;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggle,
        child: Container(
          width: 38.w,
          height: 38.w,
          decoration: BoxDecoration(
            color: _isActive ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(Dimensions.radius10.r),
            border: Border.all(
              color: _isActive ? AppColors.primary : AppColors.strokeColor,
            ),
          ),
          child: Icon(
            Icons.sort_rounded,
            size: 20.w,
            color: _isActive ? Colors.white : AppColors.descriptionColor,
          ),
        ),
      ),
    );
  }
}
