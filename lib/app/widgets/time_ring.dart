import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Small circular progress ring with a numeric label in the center.
/// [progress] is in 0..1 (clamped). [color] defaults to the
/// theme's field green; pass `context.earthy.clay` for urgency.
class TimeRing extends StatelessWidget {
  const TimeRing({
    required this.progress,
    required this.label,
    this.sub,
    this.size = 48,
    this.color,
    super.key,
  });

  final double progress;
  final String label;
  final String? sub;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.earthy.field;
    final track = context.earthy.paperLine;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          progress: progress.clamp(0.0, 1.0),
          color: c,
          track: track,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: size * 0.30,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              if (sub != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    sub!.toUpperCase(),
                    style: TextStyle(
                      fontSize: size * 0.18,
                      letterSpacing: 0.06 * (size * 0.18),
                      color: context.earthy.inkMute,
                      height: 1,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.color,
    required this.track,
  });
  final double progress;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) / 2 - 2;
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = track;
    canvas.drawCircle(center, r, trackPaint);
    final fg = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = color;
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r),
      -math.pi / 2,
      sweep,
      false,
      fg,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}
