import 'package:flutter/material.dart';

class CoordFormField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const CoordFormField({
    super.key,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
      ),
      keyboardType: TextInputType.number,
      autovalidateMode: AutovalidateMode.always,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Required";
        }

        try {
          double.parse(value);
        } catch (_) {
          return "Invalid format";
        }

        return null;
      },
    );
  }
}
