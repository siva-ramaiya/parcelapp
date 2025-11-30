import 'package:flutter/material.dart';
import 'package:parcel_app/style/cus_textstyle.dart';

import '../../style/cus_color.dart';

class CustomTextForm extends StatelessWidget {
  final String title;
  final IconData? prefixIcon;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? hintText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final Widget? suffixIcon;
  const CustomTextForm({
    super.key,
    required this.title,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: Colors.grey)
            : null,
        suffixIcon: suffixIcon, // <-- add this line
        filled: true,
        fillColor: Colors.grey[100],
        labelStyle: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Custom_Color.bgColor),
        ),
      ),
      style: Custom_Textstyle.bodyXSmall(
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
