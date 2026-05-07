import 'package:flutter/material.dart';

class AllTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? label;
  final bool readOnly;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final Widget? preffixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChange;
  final bool obscureText;

  const AllTextFormField(
      {super.key,
      required this.controller,
      this.suffixIcon,
      this.hint = "",
      this.label,
      this.validator,
      this.readOnly = false,
      this.onTap,
      this.preffixIcon,
      this.onChange,
      required this.obscureText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white, width: 0.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: validator,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChange,
            obscureText: obscureText,
            decoration: InputDecoration(
                labelText: label,
                prefixIcon: preffixIcon,
                suffixIcon: suffixIcon,
                hintText: hint,
                hintStyle:
                    TextStyle(color: Theme.of(context).textTheme.bodyMedium!.color),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: Theme.of(context).colorScheme.tertiary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide(color: Theme.of(context).colorScheme.primary),
                )),
          ),
        ),
      ],
    );
  }
}