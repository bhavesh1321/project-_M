import 'package:flutter/material.dart';

class ThumbstickWidget extends StatefulWidget {
  final Function(double x, double y) onPositionChanged;
  final double size;

  const ThumbstickWidget({
    super.key,
    required this.onPositionChanged,
    this.size = 150.0,
  });

  @override
  State<ThumbstickWidget> createState() => _ThumbstickWidgetState();
}

class _ThumbstickWidgetState extends State<ThumbstickWidget> {
  Offset _position = Offset.zero;

  void _updatePosition(Offset localPosition) {
    // Calculate center
    final center = Offset(widget.size / 2, widget.size / 2);
    // Calculate offset from center
    Offset delta = localPosition - center;

    // Constrain to circle
    final maxRadius = widget.size / 2;
    if (delta.distance > maxRadius) {
      delta = Offset.fromDirection(delta.direction, maxRadius);
    }

    setState(() {
      _position = delta;
    });

    // Normalize to -1.0 to 1.0 (deadzone logic can be added here)
    final normalizedX = delta.dx / maxRadius;
    final normalizedY = -(delta.dy / maxRadius); // Invert Y so up is positive

    widget.onPositionChanged(normalizedX, normalizedY);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) => _updatePosition(details.localPosition),
      onPanEnd: (_) {
        setState(() => _position = Offset.zero); // Snap back to center
        widget.onPositionChanged(0, 0);
      },
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: JoystickPainter(_position),
        ),
      ),
    );
  }
}

class JoystickPainter extends CustomPainter {
  final Offset knobPosition;
  JoystickPainter(this.knobPosition);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Draw Base
    final basePaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, size.width / 2, basePaint);

    // Draw Knob
    final knobPaint = Paint()
      ..color = Colors.blueAccent
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center + knobPosition, size.width / 4, knobPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
