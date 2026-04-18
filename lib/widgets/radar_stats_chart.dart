import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RadarStatsChart extends StatelessWidget {
  final Map<String, double> stats;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;
  final Color labelColor;

  const RadarStatsChart({
    super.key,
    required this.stats,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
    required this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    final entries = stats.entries.toList(growable: false);

    return Column(
      children: [
        SizedBox(
          height: 220,
          width: double.infinity,
          child: CustomPaint(
            painter: _RadarPainter(
              values:
                  entries.map((entry) => entry.value).toList(growable: false),
              lineColor: lineColor,
              fillColor: fillColor,
              gridColor: gridColor,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in entries)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: gridColor),
                ),
                child: Text(
                  '${entry.key}: ${entry.value.toStringAsFixed(0)}',
                  style: GoogleFonts.inter(
                    color: labelColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _RadarPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;

  _RadarPainter({
    required this.values,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) {
      return;
    }

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.36;
    final axisCount = values.length;

    final gridPaint = Paint()
      ..color = gridColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    const levels = 4;
    for (var level = 1; level <= levels; level++) {
      final levelRadius = radius * (level / levels);
      final levelPath = Path();
      for (var i = 0; i < axisCount; i++) {
        final point = _pointFor(center, levelRadius, axisCount, i);
        if (i == 0) {
          levelPath.moveTo(point.dx, point.dy);
        } else {
          levelPath.lineTo(point.dx, point.dy);
        }
      }
      levelPath.close();
      canvas.drawPath(levelPath, gridPaint);
    }

    for (var i = 0; i < axisCount; i++) {
      final endPoint = _pointFor(center, radius, axisCount, i);
      canvas.drawLine(center, endPoint, gridPaint);
    }

    final dataPath = Path();
    for (var i = 0; i < axisCount; i++) {
      final valueRadius = radius * (values[i].clamp(0, 100) / 100);
      final point = _pointFor(center, valueRadius, axisCount, i);
      if (i == 0) {
        dataPath.moveTo(point.dx, point.dy);
      } else {
        dataPath.lineTo(point.dx, point.dy);
      }
    }
    dataPath.close();

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(dataPath, fillPaint);

    final linePaint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;
    canvas.drawPath(dataPath, linePaint);
  }

  Offset _pointFor(Offset center, double radius, int count, int index) {
    final angle = (-math.pi / 2) + ((2 * math.pi / count) * index);
    return Offset(
      center.dx + (radius * math.cos(angle)),
      center.dy + (radius * math.sin(angle)),
    );
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.gridColor != gridColor;
  }
}
