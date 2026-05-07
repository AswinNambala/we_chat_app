import 'package:flutter/material.dart';

class LiquidSaveButton extends StatefulWidget {
  const LiquidSaveButton({super.key, required this.buttonText, this.voidFunction});
  final String buttonText;
  final VoidCallback? voidFunction;
  @override
  State<LiquidSaveButton> createState() => _LiquidSaveButtonState();
}

class _LiquidSaveButtonState extends State<LiquidSaveButton> {
  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.voidFunction,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            width: 200,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: (Colors.indigo)
                      .withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child:  Text(
                    widget.buttonText,
                    key: const ValueKey('text'),
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 24),
                  ),
          ),
        ],
      ),
    );
  }
}