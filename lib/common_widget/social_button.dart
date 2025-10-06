import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  final String imagePath;
  final String logoPath;
  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  const SocialButton({super.key, required this.imagePath, required this.title, required this.color, required this.logoPath, required this.textColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          image : DecorationImage(
            image: AssetImage(imagePath)
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color : color.withOpacity(0.35), 
              blurRadius: 5, 
              offset :  const Offset(0,4)
            )
          ]
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
            Image.asset(
              logoPath,
              width: 25,
              height: 25,
            ),
            SizedBox(width: 20),
            Text(title, style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w600
            ),
            ),
          ],
        ),
      ),
    );
  }
}