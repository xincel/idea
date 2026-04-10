import 'package:flutter/material.dart';

/// Thin stroke icons — travel / ledger motif (line art, no fills).

class NewTripLineIcon extends StatelessWidget {
  const NewTripLineIcon({super.key, this.size = 22, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.onSurface;
    return CustomPaint(
      size: Size(size, size),
      painter: _PlaneLinePainter(color: c),
    );
  }
}

class _PlaneLinePainter extends CustomPainter {
  _PlaneLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;
    final path = Path();
    // Folded paper plane (more like common "send" / origami icon).
    // Nose
    path.moveTo(w * 0.90, h * 0.16);
    // Upper wing edge back to tail
    path.lineTo(w * 0.12, h * 0.48);
    // Tail notch
    path.lineTo(w * 0.42, h * 0.58);
    // Lower wing edge to nose
    path.lineTo(w * 0.90, h * 0.16);
    // Lower wing trailing edge
    path.lineTo(w * 0.68, h * 0.88);
    // Back to tail
    path.lineTo(w * 0.56, h * 0.62);
    // Close towards tail
    path.lineTo(w * 0.12, h * 0.48);
    canvas.drawPath(path, p);
    // Inner fold line
    canvas.drawLine(
      Offset(w * 0.42, h * 0.58),
      Offset(w * 0.66, h * 0.40),
      p..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _PlaneLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Pencil writing on ruled lines — for「记一笔」.
class RecordExpenseLineIcon extends StatelessWidget {
  const RecordExpenseLineIcon({super.key, this.size = 22, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.onSurface;
    return CustomPaint(
      size: Size(size, size),
      painter: _PencilRuledPainter(color: c),
    );
  }
}

class _PencilRuledPainter extends CustomPainter {
  _PencilRuledPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    final ink = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;
    for (var i = 0; i < 4; i++) {
      final y = h * (0.28 + i * 0.14);
      canvas.drawLine(Offset(w * 0.08, y), Offset(w * 0.62, y), line);
    }
    // Pencil body
    final path = Path();
    path.moveTo(w * 0.58, h * 0.22);
    path.lineTo(w * 0.78, h * 0.42);
    path.lineTo(w * 0.52, h * 0.68);
    path.lineTo(w * 0.38, h * 0.72);
    path.lineTo(w * 0.34, h * 0.58);
    path.close();
    canvas.drawPath(path, ink);
    // Tip
    canvas.drawLine(
      Offset(w * 0.34, h * 0.58),
      Offset(w * 0.28, h * 0.64),
      ink,
    );
    // Lead
    canvas.drawLine(
      Offset(w * 0.28, h * 0.64),
      Offset(w * 0.22, h * 0.7),
      ink..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _PencilRuledPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Person + plus, thin stroke — for「添加成员」.
class PersonAddLineIcon extends StatelessWidget {
  const PersonAddLineIcon({super.key, this.size = 22, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.onSurface;
    return CustomPaint(
      size: Size(size, size),
      painter: _PersonAddLinePainter(color: c),
    );
  }
}

class _PersonAddLinePainter extends CustomPainter {
  _PersonAddLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // Head
    final headCenter = Offset(w * 0.45, h * 0.36);
    canvas.drawCircle(headCenter, w * 0.12, p);

    // Body (two shoulders + inner line)
    canvas.drawLine(Offset(w * 0.34, h * 0.54), Offset(w * 0.34, h * 0.74), p);
    canvas.drawLine(Offset(w * 0.56, h * 0.54), Offset(w * 0.56, h * 0.74), p);
    canvas.drawLine(Offset(w * 0.34, h * 0.54), Offset(w * 0.56, h * 0.54), p);

    // Plus (top-right)
    final plusCenter = Offset(w * 0.75, h * 0.30);
    final plusHalf = w * 0.14;
    canvas.drawLine(
      Offset(plusCenter.dx - plusHalf, plusCenter.dy),
      Offset(plusCenter.dx + plusHalf, plusCenter.dy),
      p,
    );
    canvas.drawLine(
      Offset(plusCenter.dx, plusCenter.dy - plusHalf),
      Offset(plusCenter.dx, plusCenter.dy + plusHalf),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant _PersonAddLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
