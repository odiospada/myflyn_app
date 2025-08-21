import 'package:flutter/material.dart';
import 'app_text.dart';

class LabeledTextField extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  final String? hintText;
  final String? initialValue;
  final bool obscureText;
  final bool readOnly;
  final IconData? prefixIcon;
  final bool haveButton;
  final String buttonText;
  final VoidCallback? onButtonPressed;
  final bool isMandatory; 

  const LabeledTextField({
    Key? key,
    required this.title,
    this.controller,
    this.hintText,
    this.initialValue,
    this.obscureText = false,
    this.readOnly = false,
    this.prefixIcon,
    this.haveButton = false,
    this.buttonText = "Action",
    this.onButtonPressed,
    this.isMandatory = false, 
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textController =
        controller ?? TextEditingController(text: initialValue);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16), // padding 16
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppText(
                title,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              if (isMandatory) ...[
                const SizedBox(width: 4),
                const AppText(
                  "*",
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: TextFormField(
                    controller: textController,
                    obscureText: obscureText,
                    readOnly: readOnly,
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: readOnly,
                      fillColor: readOnly ? Colors.grey[300] : null,
                      prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(width: 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(width: 1, color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            const BorderSide(width: 1, color: Colors.blue),
                      ),
                    ),
                  ),
                ),
              ),
              if (haveButton) ...[
                const SizedBox(width: 8),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: onButtonPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8130EF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: AppText(
                      buttonText,
                      color: Colors.white, // tombol text putih
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
