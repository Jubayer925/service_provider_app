// widgets/category_dropdown.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/category_model.dart';

class CategoryDropdown extends StatelessWidget {
  final RxInt selectedId;
  final List<Category> categories;
  final String hintText;
  final Function(Category?)? onChanged;
  final Color? borderColor;
  final double borderRadius;
  final Color? dropdownColor;
  final Color? iconColor;
  final Color? hintColor;
  final double? contentHorizontalPadding;
  final double? contentVerticalPadding;

  const CategoryDropdown({
    super.key,
    required this.selectedId,
    required this.categories,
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
    return Obx(() => DropdownButtonFormField<Category>(
      initialValue: categories.firstWhereOrNull(
              (c) => c.id == selectedId.value), // current selected
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? const Color(0xFFDFE3E8), width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? const Color(0xFFDFE3E8), width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? const Color(0xFFDFE3E8), width: 1),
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
      items: categories.map((Category category) {
        return DropdownMenuItem<Category>(
          value: category,
          child: Text(
            category.name,
            style: const TextStyle(fontSize: 16),
          ),
        );
      }).toList(),
      onChanged: (Category? newCategory) {
        if (newCategory != null) {
          selectedId.value = newCategory.id;
          print('Selected Category ID: ${newCategory.id}');
          if (onChanged != null) onChanged!(newCategory);
        }
      },
      dropdownColor: dropdownColor ?? Colors.white,
    ));
  }
}
