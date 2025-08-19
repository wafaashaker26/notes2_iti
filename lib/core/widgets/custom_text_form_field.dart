import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({super.key, required this.hintText, required this.errorMsg, required this.inputType, required this.controller1, required this.maxLines});
final int maxLines;
final String hintText;
final String errorMsg;
final TextInputType inputType;
final TextEditingController controller1;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller1,
      keyboardType: inputType,
      validator: (value){
        if(value ==null || value.isEmpty)
          {
            return errorMsg;
          }
        return null;
      },
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
