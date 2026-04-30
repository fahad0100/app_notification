import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class FieldCustom extends HookWidget {
  const FieldCustom({
    super.key,
    this.controller,
    this.hintText,
    required this.label,
    this.validator,
    this.isBoxField = false,
    this.keyboardType,
    this.obscureText = false,
    this.enabled = true,
    this.maxLength,
    this.onTap,
    this.onChanged,
    this.fillColor,
    this.prefixIcon,
    this.suffixIcon,
    this.activeOnTapShowPassword = false,
  });

  final TextEditingController? controller;
  final String label;
  final String? hintText;
  final String? Function(String?)? validator;
  final bool isBoxField;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool enabled;
  final int? maxLength;
  final Color? fillColor;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool activeOnTapShowPassword;

  @override
  Widget build(BuildContext context) {
    final isObscure = useState(obscureText);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        TextFormField(
          controller: controller,
          minLines: isBoxField ? 4 : 1, // إزالة الـ (!) لأننا ضمنا وجود قيمة
          maxLines: isBoxField ? 4 : 1,
          textInputAction: isBoxField
              ? TextInputAction.newline
              : TextInputAction.next,
          keyboardType: isBoxField ? TextInputType.multiline : keyboardType,
          obscureText: isObscure.value,
          enabled: enabled,
          maxLength: maxLength,
          onTap: onTap,
          onChanged: onChanged,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          decoration: InputDecoration(
            hintText: hintText ?? label,
            prefixIcon: isBoxField ? null : prefixIcon,
            suffixIcon: _buildSuffixIcon(isObscure),
            filled: true,
            fillColor: fillColor ?? Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget? _buildSuffixIcon(ValueNotifier<bool> isObscure) {
    if (activeOnTapShowPassword) {
      return IconButton(
        icon: Icon(isObscure.value ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          isObscure.value = !isObscure.value;
        },
      );
    }

    return suffixIcon;
  }
}
