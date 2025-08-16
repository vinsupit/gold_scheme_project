import 'package:flutter/material.dart';

class RoundedCheckbox extends StatefulWidget {
  final bool isChecked;
  final ValueChanged<bool>? onChanged;

  const RoundedCheckbox({
    super.key,
    required this.isChecked,
    this.onChanged,
  });

  @override
  _RoundedCheckboxState createState() => _RoundedCheckboxState();
}

class _RoundedCheckboxState extends State<RoundedCheckbox> {
  bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
          widget.onChanged?.call(_isChecked);
        });
      },
      child: Container(
        width: 25.0,
        height: 25.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey),
          color: _isChecked ? Colors.orange : Colors.transparent,
        ),
        child: _isChecked
            ? const Icon(
          Icons.check,
          color: Colors.white,
        )
            : null,
      ),
    );
  }
}