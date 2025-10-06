import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:flutter/material.dart';
import 'package:vector_math/vector_math.dart';

class CustomArkPainter extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
    var rect = Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: size.width / 2);
    var gradient = LinearGradient(colors: [TColor.secondary, TColor.secondary50, TColor.secondary0], begin: Alignment.topCenter, end: Alignment.bottomCenter);
    
    Paint activePaint = Paint()..shader = gradient.createShader(rect);
    activePaint.style = PaintingStyle.stroke;
    activePaint.strokeWidth = 15;
    activePaint.strokeCap = StrokeCap.round;

    Paint backgroundPaint = Paint();
    backgroundPaint.color = TColor.gray60.withOpacity(0.5);
    backgroundPaint.style = PaintingStyle.stroke;
    backgroundPaint.strokeWidth = 15;
    activePaint.strokeCap = StrokeCap.round;

    canvas.drawArc(rect, radians(135), radians(270), false, backgroundPaint);
    canvas.drawArc(rect, radians(135), radians(50), false, activePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    throw UnimplementedError();
  }

}