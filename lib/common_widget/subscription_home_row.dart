import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';

class SubscriptionHomeRow extends StatelessWidget {
  final Map sObj;
  final VoidCallback onPressed;

  const SubscriptionHomeRow({super.key, required this.onPressed,required this.sObj});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: TColor.border.withOpacity(0.15))
            ),
            alignment: Alignment.center,
            child: Row(
              children: [
                const SizedBox(width: 8),
                Image.asset(sObj["icon"], width: 50, height: 50,),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(sObj["name"], 
                  style: TextStyle(
                      color: TColor.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text("\$${sObj["price"]}", 
                style: TextStyle(
                    color: TColor.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600
                  ),
                ),
                const SizedBox(width: 8),
              ],
            )
          ),
        ),
    );
  }
}