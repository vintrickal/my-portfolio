import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// The recurring outlined uppercase label used on About / Skills / Portfolio /
/// Contact section headers. Mirrors `.about-box` from the source CSS.
class SectionBox extends StatelessWidget {
  const SectionBox({
    super.key,
    required this.text,
    this.borderColor = AppColors.ink,
    this.textColor = AppColors.ink,
  });

  final String text;
  final Color borderColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 15),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Text(
        text.toUpperCase(),
        style: AppFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 7,
          color: textColor,
        ),
      ),
    );
  }
}

/// Horizontal line + zig-zag mark + horizontal line ornament (".ornament").
class Ornament extends StatelessWidget {
  const Ornament({super.key, this.color = AppColors.iconSq});
  final Color color;

  @override
  Widget build(BuildContext context) {
    final lineColor = color.withValues(alpha: 0.5);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(child: Container(height: 1, color: lineColor)),
          const SizedBox(width: 14),
          SizedBox(
            width: 64,
            height: 16,
            child: CustomPaint(painter: _ZigZagPainter(color: color)),
          ),
          const SizedBox(width: 14),
          Flexible(child: Container(height: 1, color: lineColor)),
        ],
      ),
    );
  }
}

class _ZigZagPainter extends CustomPainter {
  _ZigZagPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.miter;
    // points="22 3 28 13 34 3 40 13 46 3" within viewBox 64x16
    final pts = [
      const Offset(22, 3),
      const Offset(28, 13),
      const Offset(34, 3),
      const Offset(40, 13),
      const Offset(46, 3),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ZigZagPainter old) => old.color != color;
}
