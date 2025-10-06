import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const SecondaryButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            image : DecorationImage(
              image: AssetImage("assets/images/secodry_btn.png")
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(this.title, style: TextStyle(
              color: TColor.white,
              fontSize: 16,
              fontWeight: FontWeight.w600
            ),
          ),
        ),
      );
  }
}