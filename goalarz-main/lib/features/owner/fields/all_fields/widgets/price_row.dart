import 'package:flutter/material.dart';

class PriceRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String unit;

  final int step;

  const PriceRow({
    super.key,
    required this.label,
    required this.controller,
    this.unit = "EGP/hr",
    this.step = 20,
  });

  bool get _isTime => unit.toLowerCase().contains("hrs");

  void _adjust() {}

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF0A6C33);

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
            ),

          _PriceBox(
            controller: controller,
            isTime: _isTime,
            green: green,
            step: step,
          ),

          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              unit,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceBox extends StatefulWidget {
  final TextEditingController controller;
  final bool isTime;
  final int step;
  final Color green;

  const _PriceBox({
    required this.controller,
    required this.isTime,
    required this.step,
    required this.green,
  });

  @override
  State<_PriceBox> createState() => _PriceBoxState();
}

class _PriceBoxState extends State<_PriceBox> {
  void _inc() {
    if (widget.isTime) {
      _adjustMinutes(widget.step);
    } else {
      final v = int.tryParse(widget.controller.text.trim()) ?? 0;
      widget.controller.text = (v + widget.step).toString();
      setState(() {});
    }
  }

  void _dec() {
    if (widget.isTime) {
      _adjustMinutes(-widget.step);
    } else {
      final v = int.tryParse(widget.controller.text.trim()) ?? 0;
      widget.controller.text = (v - widget.step).toString();
      setState(() {});
    }
  }

  void _adjustMinutes(int delta) {
    final parts = widget.controller.text.trim().split(':');
    int totalMins;
    if (parts.length == 2) {
      final h = int.tryParse(parts[0]) ?? 0;
      final m = int.tryParse(parts[1]) ?? 0;
      totalMins = h * 60 + m;
    } else {
      totalMins = int.tryParse(widget.controller.text) ?? 0;
    }
    totalMins = (totalMins + delta).clamp(0, 24 * 60);
    final h2 = totalMins ~/ 60;
    final m2 = totalMins % 60;
    widget.controller.text = "$h2:${m2.toString().padLeft(2, '0')}";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: _dec,
            child: Icon(Icons.arrow_left, color: widget.green, size: 26),
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: widget.isTime ? 70 : 70,
            child: TextField(
              controller: widget.controller,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: _inc,
            child: Icon(Icons.arrow_right, color: widget.green, size: 26),
          ),
        ],
      ),
    );
  }
}
