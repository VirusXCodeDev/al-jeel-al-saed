import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class CustomSearchField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final String? hintText;

  const CustomSearchField({
    super.key,
    required this.onChanged,
    this.onClear,
    this.hintText,
  });

  @override
  State<CustomSearchField> createState() => _CustomSearchFieldState();
}

class _CustomSearchFieldState extends State<CustomSearchField> {
  final _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final has = _controller.text.isNotEmpty;
      if (has != _hasText) setState(() => _hasText = has);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(Dimensions.radius12.r),
        border: Border.all(
          color: AppColors.strokeColor,
        ),
      ),
      child: TextField(
        controller: _controller,
        onChanged: widget.onChanged,
        textAlignVertical: TextAlignVertical.center,
        style: monsterRegular(context).copyWith(
          fontSize: Dimensions.fontSize14,
          color: AppColors.textColor,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText ?? 'Search...',
          hintStyle: monsterRegular(context).copyWith(
            fontSize: Dimensions.fontSize14,
            color: AppColors.descriptionColor,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            size: 20.w,
            color: AppColors.descriptionColor,
          ),
          suffixIcon: _hasText
              ? GestureDetector(
                  onTap: _clear,
                  child: Icon(
                    Icons.close_rounded,
                    size: 18.w,
                    color: AppColors.descriptionColor,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12.h),
          isDense: true,
        ),
      ),
    );
  }
}
