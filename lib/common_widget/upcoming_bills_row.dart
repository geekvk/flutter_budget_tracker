import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';

class UpcomingBillsRow extends StatelessWidget {
  final Map sObj;
  final VoidCallback onPressed;

  const UpcomingBillsRow({super.key, required this.onPressed,required this.sObj});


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
                Container(
                  height: 40,
                  width: 40,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: TColor.border.withOpacity(0.15))
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Jun",
                        style: TextStyle(
                          color: TColor.gray30,
                          fontSize: 10,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                      Text(
                        "25",
                        style: TextStyle(
                          color: TColor.gray30,
                          fontSize: 14,
                          fontWeight: FontWeight.w500
                        ),
                      )
                    ],
                  ),
                ),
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