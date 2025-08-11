// lib/widgets/AudioWaveformVisualizer.dart
import 'package:flutter/material.dart';

class AudioWaveformVisualizer extends StatelessWidget {
  final List<double> amplitudes;
  final Color color;

  const AudioWaveformVisualizer({
    super.key,
    required this.amplitudes,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _WaveformPainter(amplitudes, color),
      child: const SizedBox(
        height: 40,
        width: 150,
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> amplitudes;
  final Color color;

  _WaveformPainter(this.amplitudes, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    double barWidth = size.width / amplitudes.length;

    for (int i = 0; i < amplitudes.length; i++) {
      double barHeight = amplitudes[i] * size.height;
      if (barHeight < 2) barHeight = 2; // للحفاظ على الحد الأدنى من الارتفاع

      final rect = Rect.fromLTWH(
        i * barWidth,
        (size.height - barHeight) / 2,
        barWidth - 1, // مسافة صغيرة بين كل عمود
        barHeight,
      );
      canvas.drawRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}