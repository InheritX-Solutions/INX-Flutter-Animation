import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.suffixIcon,
    required this.controller,
    required this.isObSecure,
    this.obSecureIcon,
    this.onToggle,
    this.secure,
    required this.validator,
  });
  final String hint;
  final Icon suffixIcon;
  final TextEditingController controller;
  final Icon? obSecureIcon;
  final bool isObSecure;
  final void Function()? onToggle;
  final bool? secure;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) => FocusManager.instance.primaryFocus!.unfocus(),
      obscureText: isObSecure ? secure! : false,
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
        prefixIcon: suffixIcon,
        // suffixIcon: isObSecure ? IconButton(onPressed: onToggle, icon: obSecureIcon!) : null,
        suffixIcon:
            isObSecure
                ? AnimatedSwitcher(
                  duration: Duration(milliseconds: 100),
                  child: IconButton(
                    key: ValueKey(secure),
                    onPressed: onToggle,
                    icon: obSecureIcon!
                  ),
                )
                : null,
        fillColor: Colors.grey.shade100,
        filled: true,
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.white),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.grey.shade300),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.redAccent.shade200),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.grey.shade600),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(width: 2, color: Colors.redAccent.shade200),
        ),
      ),
      validator: validator,
    );
  }
}
