// lib/screens/login_background_painter.dart
import 'package:flutter/material.dart';

class NeonBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Ana arkaplan rengi
    final backgroundPaint = Paint()
      ..color = const Color(0xFF0A001A)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);

    // Neon efektler için merkez noktası
    final center = Offset(size.width / 2, size.height * 0.35);
    final radius1 = size.width * 0.3;

    // Neon renkler
    final Color colorPink = const Color(0xFFFF00FF); // Neon Pembe
    final Color colorBlue = const Color(0xFF00FFFF);  // Neon Mavi
    final Color colorYellow = const Color(0xFFFFFF00); // Neon Sarı

    // Mavi daire - neon efekti
    final paintBlue = Paint()
      ..color = colorBlue.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10.0);
      
    // Pembe daire - neon efekti  
    final paintPink = Paint()
      ..color = colorPink.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10.0);
    
    // Ana daireler - daha belirgin
    final paintBlueMain = Paint()
      ..color = colorBlue.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
      
    final paintPinkMain = Paint()
      ..color = colorPink.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Daireleri çiz
    canvas.drawCircle(center, radius1, paintBlue);
    canvas.drawCircle(center, radius1, paintBlueMain);
    canvas.drawCircle(center, radius1 - 25, paintPink);
    canvas.drawCircle(center, radius1 - 25, paintPinkMain);
    
    // Küçük neon noktalar - geliştirilmiş
    final paintDots = Paint()
      ..color = colorYellow.withOpacity(0.4)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5.0);

    // Rastgele neon noktalar
    final dots = [
      Offset(center.dx - radius1 * 0.8, center.dy - radius1 * 0.6),
      Offset(center.dx + radius1 * 0.7, center.dy + radius1 * 0.5),
      Offset(center.dx - radius1 * 0.4, center.dy + radius1 * 0.3),
      Offset(center.dx + radius1 * 0.3, center.dy - radius1 * 0.7),
      Offset(center.dx - radius1 * 0.6, center.dy + radius1 * 0.8),
    ];

    for (final dot in dots) {
      canvas.drawCircle(dot, 4.0, paintDots);
    }

    // Alt kısım için gradient efekti
    final gradientPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          const Color(0xFF1F1836).withOpacity(0.8),
        ],
      ).createShader(Rect.fromLTWH(0, size.height * 0.5, size.width, size.height * 0.5));

    canvas.drawRect(Rect.fromLTWH(0, size.height * 0.5, size.width, size.height * 0.5), gradientPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}