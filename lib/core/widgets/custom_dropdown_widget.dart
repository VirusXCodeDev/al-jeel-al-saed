// lib/core/cdcdc/custom_dropdown_form_field.dart
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import '../utils/dimensions.dart';
import '../utils/text_styles.dart';

class CustomDropdownFormField<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final String? hint;
  final String? label;
  final String? Function(T?)? validator;
  final bool isRequired;
  final bool isExpanded;
  final EdgeInsetsGeometry? padding;
  final Widget? prefixIcon;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double? borderRadius;
  final bool filled;
  final Color? fillColor;
  final bool enabled;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final double? buttonHeight;
  final double? buttonWidth;
  final double? itemHeight;
  final bool? isDense;
  final Widget? customButton;
  final Widget? icon;
  final double? iconSize;
  final BorderRadius? dropdownDecorationRadius;
  final double? dropdownMaxHeight;
  final bool? dropdownOverButton;
  final double? dropdownWidth;
  final FocusNode? focusNode;
  final void Function()? onTap;
  final AutovalidateMode? autovalidateMode;
  final String? initialValue;
  final bool? autoValidate;
  final String? helperText;
  final bool readOnly;

  const CustomDropdownFormField({
    super.key,
    this.value,
    required this.items,
    this.onChanged,
    this.hint,
    this.label,
    this.validator,
    this.isRequired = false,
    this.isExpanded = true,
    this.padding,
    this.prefixIcon,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderRadius,
    this.filled = true,
    this.fillColor,
    this.enabled = true,
    this.hintStyle,
    this.textStyle,
    this.buttonHeight,
    this.buttonWidth,
    this.itemHeight,
    this.isDense = true,
    this.customButton,
    this.icon,
    this.iconSize,
    this.dropdownDecorationRadius,
    this.dropdownMaxHeight,
    this.dropdownOverButton = false,
    this.dropdownWidth,
    this.focusNode,
    this.onTap,
    this.autovalidateMode,
    this.initialValue,
    this.autoValidate,
    this.helperText,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color getBorderColor() => AppColors.strokeColor;
    Color getHintColor() => AppColors.descriptionColor;
    Color getSectionLabelColor() => AppColors.descriptionColor;
    Color getFillColor() => fillColor ?? AppColors.fillColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null)
          Padding(
            padding: EdgeInsets.only(bottom: Dimensions.paddingSize5.h),
            child: RichText(
              text: TextSpan(
                text: label,
                style: monsterMedium(context).copyWith(
                  fontSize: Dimensions.fontSize14,
                  color: getSectionLabelColor(),
                ),
                children: isRequired
                    ? [
                        TextSpan(
                          text: ' *',
                          style: monsterBold(context).copyWith(
                            fontSize: Dimensions.fontSize16,
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ]
                    : null,
              ),
            ),
          ),

        if (helperText != null)
          Padding(
            padding: EdgeInsets.only(bottom: Dimensions.paddingSize5.h),
            child: Text(
              helperText!,
              style: monsterRegular(context).copyWith(
                fontSize: Dimensions.fontSize12,
                color: theme.hintColor,
              ),
            ),
          ),

        DropdownButtonFormField2<T>(
          value: value,
          items: items.map((item) {
            return DropdownMenuItem<T>(value: item.value, child: item.child);
          }).toList(),
          onChanged: enabled && !readOnly ? onChanged : null,
          validator: validator ??
              (isRequired
                  ? (value) {
                      if (value == null) {
                        return 'Please select ${label ?? ''}';
                      }
                      return null;
                    }
                  : null),
          hint: hint != null
              ? Text(
                  hint!,
                  style: hintStyle ??
                      monsterMedium(context).copyWith(
                        fontSize: Dimensions.fontSize14,
                        color: getHintColor(),
                      ),
                  textAlign: TextAlign.center,
                )
              : null,
          selectedItemBuilder: (context) {
            return items.map((item) {
              return item.child;
            }).toList();
          },
          isExpanded: isExpanded,
          customButton: customButton,
          focusNode: focusNode,
          autofocus: false,
          isDense: isDense ?? true,
          enableFeedback: true,
          autovalidateMode: autovalidateMode,
          dropdownStyleData: DropdownStyleData(
            maxHeight: dropdownMaxHeight ?? 200.h,
            width: dropdownWidth,
            decoration: BoxDecoration(
              borderRadius: dropdownDecorationRadius ??
                  BorderRadius.circular(Dimensions.radius12.r),
              color: theme.cardColor,
            ),
            offset: const Offset(0, 0),
            scrollbarTheme: ScrollbarThemeData(
              radius: Radius.circular(Dimensions.radius40.r),
              thickness: MaterialStateProperty.all(4),
              thumbColor: MaterialStateProperty.all(
                theme.primaryColor.withValues(alpha: 0.5),
              ),
            ),
          ),
          iconStyleData: IconStyleData(
            icon: icon ??
                Icon(
                  Icons.keyboard_arrow_down,
                  color: theme.hintColor,
                  size: iconSize ?? Dimensions.paddingSize20.w,
                ),
            iconSize: iconSize ?? Dimensions.paddingSize20.w,
          ),
          decoration: InputDecoration(
            filled: filled,
            fillColor: getFillColor(),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(
                color: borderColor ?? getBorderColor(),
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(
                color: borderColor ?? getBorderColor(),
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(
                color: focusedBorderColor ?? AppColors.primary,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(
                color: errorBorderColor ?? AppColors.error,
                width: 1.5,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(
                color: errorBorderColor ?? AppColors.error,
                width: 2,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? Dimensions.radius12.r,
              ),
              borderSide: BorderSide(color: getBorderColor(), width: 1.5),
            ),
            prefixIcon: prefixIcon != null
                ? Container(alignment: Alignment.center, child: prefixIcon)
                : null,
            prefixIconConstraints: BoxConstraints(
              minWidth: Dimensions.paddingSize30.w,
              minHeight: Dimensions.paddingSize30.h,
            ),
          ),
        ),
      ],
    );
  }
}
