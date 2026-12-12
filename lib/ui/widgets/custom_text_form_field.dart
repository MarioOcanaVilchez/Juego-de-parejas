import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorMessage;
  final IconData? icono;
  final String? Function(String?)? validator;
  final Function(String)? onChange;
  final bool? obscureText;
  final String? initialValue;

  const CustomTextFormField({
    super.key,
    this.label,
    this.hint,
    this.errorMessage,
    this.validator,
    this.onChange,
    this.icono,
    this.obscureText,
    this.initialValue,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(20));
    return TextFormField(
      onChanged: onChange,
      initialValue: initialValue,
      validator: validator,
      obscureText: obscureText != null ? obscureText! : false,
      decoration: InputDecoration(
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: colors.primary)),
        errorBorder: border.copyWith(borderSide: BorderSide(color: Colors.red.shade800)),
        label: label != null ? Text(label!) : null ,
        hintText: hint,
        focusColor: colors.primary,
        prefixIcon: icono != null ? Icon(icono) : null,
        prefixIconColor: colors.primary,
        errorText: errorMessage
      ),
    );
  }
}
