import 'package:flutter/material.dart';

import 'calc_button.dart';
import 'input_height.dart';
import 'input_weight.dart';

class FormBmi extends StatefulWidget {
  final Function imcCalc;
  final TextEditingController inputWeight;
  final TextEditingController inputHeight;
  final bool showError;
  final Function(bool) toggleError;

  const FormBmi({
    super.key,
    required this.imcCalc,
    required this.inputWeight,
    required this.inputHeight,
    required this.showError,
    required this.toggleError
  });

  @override
  State<FormBmi> createState() => _FormBmiState();
}

class _FormBmiState extends State<FormBmi> {
  void _handleCalc() {
    setState(() {
      widget.toggleError(true);
    });
    if (widget.inputHeight.text.isNotEmpty &&
        widget.inputWeight.text.isNotEmpty) {
      widget.imcCalc(
        height: widget.inputHeight.text,
        weight: widget.inputWeight.text,
      );
      setState(() {
        widget.toggleError(false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 12),
              child: Image.asset(
                'assets/icons/user.png',
                height: 120,
                color: Colors.white,
              ),
            ),
            InputWeight(inputWeight: widget.inputWeight, showError: widget.showError),
            InputHeight(inputHeight: widget.inputHeight, showError: widget.showError),
            CalcButton(onPressed: _handleCalc),
          ],
        ),
      ),
    );
  }
}
