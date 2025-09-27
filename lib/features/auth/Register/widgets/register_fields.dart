import 'package:finance/core/widgets/app_text_field.dart';
import 'package:finance/core/widgets/spacing_widget.dart';
import 'package:flutter/material.dart';

class RegisterFields extends StatelessWidget {
  const RegisterFields({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        AppTextField(hintText: "Username"),
        HeightSpace(height: 12),
        AppTextField(hintText: " Email"),
        HeightSpace(height: 12),
        AppTextField(hintText: "password"),
        HeightSpace(height: 12),
        AppTextField(hintText: "Confirm Password"),
      ],
    );
  }
}
