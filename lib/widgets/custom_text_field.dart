import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hint;
  final int maxLines;
  final Function(String?) onSaved;
  String initialText;
  bool expands;
  CustomTextField({
    super.key,
    required this.hint,
    this.maxLines = 1,
    required this.onSaved,
    this.initialText = '',
    this.expands = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  // late final TextEditingController controller;
  // @override
  // void initState() {
  //   controller = TextEditingController(text: widget.initialText);
  //   super.initState();
  // }

  // @override
  // void dispose() {
  //   controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.initialText,
      // controller: controller,
      onSaved: widget.onSaved,
      expands: widget.expands,
      maxLines: widget.maxLines,

      validator: (value) {
        if (value?.trim().isEmpty ?? true) {
          return "Field is empty";
        } else {
          return null;
        }
      },
      decoration: InputDecoration(
        hintText: widget.hint,
        border: myBorder(),
        enabledBorder: myBorder(),
        focusedBorder: myBorder(),
      ),
    );
  }
}

OutlineInputBorder myBorder({Color color = Colors.white}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: BorderSide(color: color),
  );
}
