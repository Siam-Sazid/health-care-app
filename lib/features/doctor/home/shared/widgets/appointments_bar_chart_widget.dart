import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entities/appointment_bar_entity.dart';

class AppointmentsBarChartWidget extends StatelessWidget {
  final List<AppointmentBarEntity> bars;
  final double maxValue;

  const AppointmentsBarChartWidget({
    super.key,
    required this.bars,
    this.maxValue = 60,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210.h,
      child: CustomPaint(
        painter: _BarChartPainter(
          bars: bars,
          maxValue: maxValue,
          yLabels: const [60, 45, 30, 15, 0],
        ),
        size: Size(double.infinity, 210.h),
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<AppointmentBarEntity> bars;
  final double maxValue;
  final List<int> yLabels;

  const _BarChartPainter({
    required this.bars,
    required this.maxValue,
    required this.yLabels,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const yAxisWidth = 30.0;
    const xAxisHeight = 22.0;
    const chartPadTop = 6.0;

    final chartW = size.width - yAxisWidth;
    final chartH = size.height - xAxisHeight - chartPadTop;

    final gridPaint = Paint()
      ..color = const Color(0xFFEEEEEE)
      ..strokeWidth = 1;

    final yLabelStyle = TextStyle(
      fontSize: 10,
      color: Colors.grey[500],
      fontFamily: 'Helvetica',
    );
    final xLabelStyle = TextStyle(
      fontSize: 10,
      color: Colors.grey[600],
      fontFamily: 'Helvetica',
    );

    // Gridlines + Y labels
    for (final yVal in yLabels) {
      final y = chartPadTop + chartH * (1 - yVal / maxValue);
      canvas.drawLine(
        Offset(yAxisWidth, y),
        Offset(size.width, y),
        gridPaint,
      );
      final tp = TextPainter(
        text: TextSpan(text: '$yVal', style: yLabelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(yAxisWidth - tp.width - 4, y - tp.height / 2));
    }

    // Bars + X labels
    final groupW = chartW / bars.length;
    const barPad = 7.0;
    const topRadius = Radius.circular(4);

    for (int i = 0; i < bars.length; i++) {
      final bar = bars[i];
      final barW = groupW - barPad * 2;
      final barH = (bar.value / maxValue) * chartH;
      final left = yAxisWidth + i * groupW + barPad;
      final top = chartPadTop + chartH - barH;

      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(left, top, barW, barH),
        topLeft: topRadius,
        topRight: topRadius,
      );
      canvas.drawRRect(rect, Paint()..color = bar.color);

      // X label
      final xTp = TextPainter(
        text: TextSpan(text: bar.day, style: xLabelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      xTp.paint(
        canvas,
        Offset(
          left + barW / 2 - xTp.width / 2,
          size.height - xAxisHeight + 6,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(_BarChartPainter old) =>
      old.bars != bars || old.maxValue != maxValue;
}
