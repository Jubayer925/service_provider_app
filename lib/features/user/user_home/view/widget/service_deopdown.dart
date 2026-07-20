// widgets/service_dropdown.dart

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/parse_route.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:tapeit12/features/user/user_home/data/model/service_model.dart';

class ServiceDropdown extends StatelessWidget {
  final RxInt selectedId;
  final List<Service> services;
  final String hintText;
  final Function(Service?)? onChanged;
  final Color? borderColor;
  final double borderRadius;
  final Color? dropdownColor;
  final Color? iconColor;
  final Color? hintColor;
  final double? contentHorizontalPadding;
  final double? contentVerticalPadding;

  const ServiceDropdown({
    super.key,
    required this.selectedId,
    required this.services,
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
    return Obx(() => DropdownButtonFormField<Service>(
      initialValue: services.firstWhereOrNull(
              (s) => s.id == selectedId.value), // current selected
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
      items: services.map((Service service) {
        return DropdownMenuItem<Service>(
          value: service,
          child: Text(
            service.name,
            style: const TextStyle(fontSize: 16),
          ),
        );
      }).toList(),
      onChanged: (Service? newService) {
        if (newService != null) {
          selectedId.value = newService.id;
          if (kDebugMode) {
            print('Selected Service ID: ${newService.id}');
          }
          if (onChanged != null) onChanged!(newService);
        }
      },
      dropdownColor: dropdownColor ?? Colors.white,
    ));
  }
}
