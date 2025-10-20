import 'package:flutter/material.dart';
import 'package:imc_calc/widgets/input_weight.dart';

import 'input_height.dart';

class CalcButton extends StatefulWidget {
  final VoidCallback onPressed;
  const CalcButton({super.key, required this.onPressed});

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 12),
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Color(0xFF7CA8F1),
            Color(0xFF88C7CF),
            Color(0xFF9EE3B7),
          ],
          begin: AlignmentGeometry.bottomLeft,
          end: AlignmentGeometry.topRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(
          shape: CircleBorder(
            side: BorderSide(
              width: 3,
              color: Color(0xFFA3FEE7),
              strokeAlign: -4,
            ),
          ),
          foregroundColor: Colors.white,
        ),
        child: Text(
          'Calcular',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
