import 'package:flutter/material.dart';

class ToggleButtonWidget extends StatefulWidget {
  final ValueChanged<bool> onToggled;

  const ToggleButtonWidget({super.key, required this.onToggled});

  @override
  State<ToggleButtonWidget> createState() => _ToggleButtonWidgetState();
}

class _ToggleButtonWidgetState extends State<ToggleButtonWidget> {
  bool _isToggled = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isToggled ? Icons.power_settings_new : Icons.power_off,
        color: _isToggled ? Colors.green : Colors.red,
        size: 50,
      ),
      onPressed: () {
        setState(() => _isToggled = !_isToggled);
        widget.onToggled(_isToggled);
      },
    );
  }
}
