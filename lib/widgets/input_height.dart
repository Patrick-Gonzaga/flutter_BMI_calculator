import 'package:flutter/material.dart';

class InputHeight extends StatefulWidget {
  final TextEditingController inputHeight;
  final bool showError;
  const InputHeight({super.key, required this.inputHeight, required this.showError});

  @override
  State<InputHeight> createState() => _InputHeightState();
}

class _InputHeightState extends State<InputHeight> {

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,123
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: widget.inputHeight,
        decoration: InputDecoration(
          errorText: widget.showError && widget.inputHeight.text.isEmpty ? 'Enter your height' : null,
          labelText: 'Height (cm)',
          border: InputBorder.none,
          suffixIcon: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Image.asset(
              'assets/icons/height.png',
              height: 12,
              alignment: AlignmentGeometry.topRight,
            ),
          ),
        ),
        keyboardType: TextInputType.number,
      ),
    );
  }
}
