import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';

class CustomTextInput extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  final TextInputType? keybordType;
  final bool isObsecure;

  const CustomTextInput({super.key, required this.title, this.controller,this.keybordType, this.isObsecure = false});

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color : TColor.gray50,
              fontSize: 14
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Container(
            width: double.maxFinite,
            height: 48,
            decoration: BoxDecoration(
              color: TColor.gray60.withOpacity(0.05),
              border: Border.all(color: TColor.gray70),
              borderRadius: BorderRadius.circular(15)
            ),
            child: TextField(
              controller: controller,
              style: TextStyle(
                color: TColor.white
              ),
              decoration: const InputDecoration(
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15)
                
              ),
              keyboardType: keybordType,
              obscureText: isObsecure,
            ),
          )
        ],
      );
  }
}