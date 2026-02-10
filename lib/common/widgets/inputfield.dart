import 'package:flutter/material.dart';
import 'package:kino/theme/app_colors.dart';
import 'package:kino/theme/app_text_style.dart';

class InputField extends StatefulWidget {
  final String hint;
  final bool isPassword;
  final TextEditingController? controller;

  const InputField({
    super.key,
    required this.hint,
    this.isPassword = false,
    this.controller,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  late bool obscure;

  @override
  void initState() {
    super.initState();
    obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 19, 28, 54),

        borderRadius: BorderRadius.circular(40),

        border: Border.all(
          color: const Color.fromARGB(255, 79, 220, 255),
          width: 2.6,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              obscureText: obscure,
              cursorColor: AppColors.primaryBlue,
              style: TextStyle(
                fontSize: 20,
                color: const Color.fromARGB(255, 226, 226, 226),
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                filled: false,
                hintText: widget.hint,
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 226, 226, 226),
                ),
              ),
            ),
          ),
          if (widget.isPassword)
          Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  obscure = !obscure;
                });
              },
              child: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: const Color.fromARGB(255, 79, 220, 255),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
