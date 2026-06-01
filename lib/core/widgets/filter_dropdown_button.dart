import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class FilterDropdownButton extends StatefulWidget {
  final String? activeKarat;
  final String? activeCondition;
  final void Function(String?) onKaratSelected;
  final void Function(String?) onConditionSelected;
  final bool isDark;

  const FilterDropdownButton({
    super.key,
    required this.activeKarat,
    required this.activeCondition,
    required this.onKaratSelected,
    required this.onConditionSelected,
    required this.isDark,
  });

  @override
  State<FilterDropdownButton> createState() => _FilterDropdownButtonState();
}

class _FilterDropdownButtonState extends State<FilterDropdownButton> {
  final _layerLink = LayerLink();
  OverlayEntry? _overlay;

  static const _karatValues = [null, 'K24', 'K22', 'K21', 'K18'];

  int get _activeCount =>
      (widget.activeKarat != null ? 1 : 0) +
      (widget.activeCondition != null ? 1 : 0);

  @override
  void didUpdateWidget(FilterDropdownButton old) {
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

    _overlay = OverlayEntry(builder: (ctx) {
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
                width: 200.w,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: AppColors.strokeColor,
                  ),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(title: 'Karat'),
                    ..._karatValues.map((k) => _OptionRow(
                          label: _karatLabel(k),
                          selected: widget.activeKarat == k,
                          onTap: () => widget.onKaratSelected(
                              widget.activeKarat == k ? null : k),
                        )),
                    const _DropdownDivider(),
                    _SectionHeader(title: 'Condition'),
                    _OptionRow(
                      label: 'All',
                      selected: widget.activeCondition == null,
                      onTap: () => widget.onConditionSelected(null),
                    ),
                    _OptionRow(
                      label: 'New',
                      selected: widget.activeCondition == 'NEW',
                      onTap: () => widget.onConditionSelected(
                          widget.activeCondition == 'NEW' ? null : 'NEW'),
                    ),
                    _OptionRow(
                      label: 'Used',
                      selected: widget.activeCondition == 'USED',
                      isLast: true,
                      onTap: () => widget.onConditionSelected(
                          widget.activeCondition == 'USED' ? null : 'USED'),
                    ),
                  ],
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

  String _karatLabel(String? karat) {
    switch (karat) {
      case null:
        return 'All';
      case 'K24':
        return '24K';
      case 'K22':
        return '22K';
      case 'K21':
        return '21K';
      case 'K18':
        return '18K';
      default:
        return karat;
    }
  }

  @override
  Widget build(BuildContext context) {
    final count = _activeCount;
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggle,
        child: Container(
          width: 38.w,
          height: 38.w,
          decoration: BoxDecoration(
            color: count > 0 ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(Dimensions.radius10.r),
            border: Border.all(
              color: count > 0 ? AppColors.primary : AppColors.strokeColor,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  Icons.tune_rounded,
                  size: 20.w,
                  color: count > 0 ? Colors.white : AppColors.descriptionColor,
                ),
              ),
              if (count > 0)
                Positioned(
                  top: 5.h,
                  right: 5.w,
                  child: Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$count',
                        style: monsterBold(context).copyWith(
                          fontSize: 7.sp,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, 4.h),
      child: Text(
        title,
        style: monsterSemiBold(context).copyWith(
          fontSize: Dimensions.fontSize11,
          color: AppColors.descriptionColor,
        ),
      ),
    );
  }
}

// ── Option row ────────────────────────────────────────────────────────────────

class _OptionRow extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isLast;

  const _OptionRow({
    required this.label,
    required this.selected,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(14.w, 8.h, 14.w, isLast ? 12.h : 8.h),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 16.w,
              height: 16.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.primary : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.strokeColor,
                  width: 1.5,
                ),
              ),
              child: selected
                  ? Icon(Icons.check_rounded, color: Colors.white, size: 10.w)
                  : null,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                label,
                style: (selected
                        ? monsterSemiBold(context)
                        : monsterRegular(context))
                    .copyWith(
                  fontSize: Dimensions.fontSize13,
                  color: selected ? AppColors.primary : AppColors.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Divider ───────────────────────────────────────────────────────────────────

class _DropdownDivider extends StatelessWidget {
  const _DropdownDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.5,
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      color: AppColors.strokeColor,
    );
  }
}
