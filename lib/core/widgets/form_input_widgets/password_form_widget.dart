import 'package:flutter/material.dart';

import '../text_field_utils/common_text_form_field_widget.dart';

class PasswordFormWidget extends StatelessWidget {
  final TextEditingController passwordController;
  final String? Function(String?)? passwordOnChanged;
  final String? Function(String?)? passwordValidator;
  final Function()? onSuffixTap;
  final bool? showPasswordText;
  final String? hintText;
  final Color? borderColor;
  final Color? showPasswordColor;

  const PasswordFormWidget({
    super.key,
    required this.passwordController,
    required this.passwordOnChanged,
    this.passwordValidator,
    this.onSuffixTap,
    this.hintText,
    this.showPasswordText = true,
    this.borderColor,
    this.showPasswordColor,
  });

  @override
  Widget build(BuildContext context) {
    return CommonTextFormField(
      controller: passwordController,
      keyboardType: TextInputType.text,
      minLines: 1,
      maxLines: 1,
      isPassword: showPasswordText!,
      hintKey: hintText,
      validator:
          passwordValidator ??
          (value) {
            if (value!.isEmpty) {
              return 'Password field is empty';
            } else if (value.length < 6) {
              return 'Password length is less than 6';
            } else {
              return null;
            }
          },
      onChanged: passwordOnChanged,
    );
  }
}
