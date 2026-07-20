// widgets/custom_dropdown.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDropdown extends StatelessWidget {
  final RxString selectedValue;
  final List<String> items;
  final String hintText;
  final Function(String?)? onChanged;
  final Color? borderColor;
  final double borderRadius;
  final Color? dropdownColor;
  final Color? iconColor;
  final Color? hintColor;
  final double? contentHorizontalPadding;
  final double? contentVerticalPadding;

  const CustomDropdown({
    super.key,
    required this.selectedValue,
    required this.items,
    this.hintText = 'Select...',
    this.onChanged,
    this.borderColor,
    this.borderRadius = 8,
    this.dropdownColor,
    this.iconColor,
    this.hintColor,
    this.contentHorizontalPadding,
    this.contentVerticalPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => DropdownButtonFormField<String>(
      initialValue: selectedValue.value.isEmpty ? null : selectedValue.value,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFE3E8), width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFE3E8), width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? Color(0xFFDFE3E8), width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        filled: true,
        fillColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(
          horizontal: contentHorizontalPadding ?? 16,
          vertical: contentVerticalPadding ?? 12,
        ),
      ),
      hint: Text(
        hintText,
        style: TextStyle(
          color: hintColor ?? Colors.grey[600],
          fontSize: 16,
        ),
      ),
      icon: Icon(
        Icons.arrow_drop_down,
        color: iconColor ?? Colors.grey[600],
      ),
      iconSize: 24,
      isExpanded: true,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            style: TextStyle(fontSize: 16),
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        selectedValue.value = newValue ?? '';
        if (onChanged != null) {
          onChanged!(newValue);
        }
      },
      dropdownColor: dropdownColor ?? Colors.white,
    ));
  }
}