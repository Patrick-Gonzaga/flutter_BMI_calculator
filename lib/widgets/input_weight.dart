import 'package:flutter/material.dart';

class InputWeight extends StatefulWidget {
  final TextEditingController inputWeight;
  final bool showError;
  const InputWeight({super.key, required this.inputWeight, required this.showError});

  @override
  State<InputWeight> createState() => _InputWeightState();
}

class _InputWeightState extends State<InputWeight> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 28),
      padding: EdgeInsets.only(left: 16, right: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: widget.inputWeight,
        decoration: InputDecoration(
          errorText: widget.showError && widget.inputWeight.text.isEmpty ? 'Enter your weight' : null,
          labelText: 'Weight (KG)',
          border: InputBorder.none,
          suffixIcon: Padding(
            padding: EdgeInsets.all(8),
            child: Image.asset(
              'assets/icons/weight.png',
              width: 24,
              height: 24,
              color: Colors.black,
            ),
          ),
        ),
        keyboardType: TextInputType.number,
      ),
    );
  }
}
