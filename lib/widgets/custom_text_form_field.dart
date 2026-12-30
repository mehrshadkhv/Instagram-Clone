import 'package:instagram/constants/constants.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final bool obscureText;
  final List<String>? autofillHints;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final String? labelText;
  final String? hintText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    this.controller,
    this.obscureText = false,
    this.autofillHints,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.labelText,
    this.hintText,
    this.suffixIcon,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      autofillHints: autofillHints,
      autofocus: autofocus,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      style: const TextStyle(color: whiteColor),
      decoration: InputDecoration(
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: lightGreyColor, width: 3.0),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: pinkColor, width: 3.0),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.red, width: 3.0),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          borderSide: BorderSide(color: Colors.red, width: 3.0),
        ),
        labelText: labelText,
        hintText: hintText,
        hintStyle: const TextStyle(color: lightGreyColor),
        labelStyle: const TextStyle(
          fontFamily: 'GB',
          fontSize: 20,
          color: whiteColor,
        ),
        floatingLabelStyle: const TextStyle(
          fontFamily: 'GB',
          fontSize: 20,
          color: pinkColor,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
