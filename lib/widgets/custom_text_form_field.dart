import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  CustomTextFormField({
    required this.hint,
    required this.ispass,
    required this.icon,
    this.controller,
    this.onchanged,
  });

  final String hint;
  final IconData icon;
  bool ispass;
  Function(String)? onchanged;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool isobs;
  @override
  void initState() {
    isobs = widget.ispass;
  }

  Function(String)? onchanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return 'the value is not must be null';
        }
      },
      onChanged: widget.onchanged,
      style: TextStyle(color: Colors.white),
      controller: widget.controller,
      obscureText: isobs,
      decoration: InputDecoration(
        suffixIcon: widget.ispass
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isobs = !isobs;
                  });
                },
                icon: Icon(
                  this.isobs ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white,
                ),
              )
            : null,
        filled: true,
        fillColor: Colors.white38,
        prefixIcon: Icon(this.widget.icon),
        prefixIconColor: Colors.white,
        hintText: this.widget.hint,
        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color.fromARGB(255, 179, 225, 231))),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color.fromARGB(255, 8, 161, 231))),
      ),
    );
  }
}
