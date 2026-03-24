import 'package:flutter/material.dart';

class ArrowButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const ArrowButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // لجعل الزر قابلًا للنقر
      child: CustomPaint(
        size: const Size(120, 50), // حجم السهم
        painter: ArrowPainter(),
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 50,
          padding: const EdgeInsets.only(right: 20), // يجعل النص متناسقًا
          child: Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = const Color(0xff12596b)..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width - 20, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width - 20, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
