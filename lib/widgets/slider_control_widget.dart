import 'package:flutter/material.dart';

class SliderControlWidget extends StatefulWidget {
  final double min;
  final double max;
  final ValueChanged<double> onValueChanged;

  const SliderControlWidget({
    super.key,
    this.min = 0,
    this.max = 180,
    required this.onValueChanged,
  });

  @override
  State<SliderControlWidget> createState() => _SliderControlWidgetState();
}

class _SliderControlWidgetState extends State<SliderControlWidget> {
  double _currentValue = 0;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.min;
  }

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _currentValue,
      min: widget.min,
      max: widget.max,
      onChanged: (value) {
        setState(() => _currentValue = value);
        widget.onValueChanged(value);
      },
    );
  }
}
