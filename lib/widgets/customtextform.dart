import 'package:flutter/material.dart';

class CustomeTextForm extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController Mycontroller;
  final String? Function(String?)? validator;

  const CustomeTextForm({
    super.key,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    required this.Mycontroller,
    required this.validator, // ✅
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: Mycontroller,
      obscureText: obscureText,
      validator: validator, // ✅ هنا بنستخدمها
      decoration: InputDecoration(
        fillColor: Colors.grey[200],
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.blue),
      ),
    );
  }
}
