import 'package:flutter/material.dart';
import 'package:imc_calc/widgets/calc_button.dart';
import 'package:imc_calc/widgets/form_bmi.dart';
import 'package:imc_calc/widgets/input_height.dart';
import 'package:imc_calc/widgets/input_weight.dart';
import 'package:imc_calc/widgets/result_box.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController inputHeight = TextEditingController();
  final TextEditingController inputWeight = TextEditingController();
  bool haveImc = false;
  double? result;
  String imcDesc = '';
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF9BC7E0),
        elevation: 5.0,
        shadowColor: Color(0xFF88B9BE),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: IconButton(
              onPressed: () {
                setState(() {
                  inputWeight.clear();
                  inputHeight.clear();
                  showError = false;
                  haveImc = false;
                });
              },
              icon: Icon(Icons.sync_sharp, size: 34, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF93C2E2), Color(0xFF9EE3B7)],
                begin: AlignmentGeometry.topLeft,
                end: AlignmentGeometry.bottomRight,
              ),
            ),
          ),
          Opacity(
            opacity: 0.05,
            child: Image.asset(
              'assets/icons/pattern_bg.jpg',
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FormBmi(
                    imcCalc: imcCalc,
                    inputHeight: inputHeight,
                    inputWeight: inputWeight,
                    showError: showError,
                    toggleError: (bool value) {
                      setState(() => showError = value);
                    },
                  ),
                  if (haveImc)
                    ResultBox(result: result, imcDesc: imcDesc)
                  else
                    SizedBox(width: 0, height: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void imcCalc({required String height, required String weight}) {
    final heightParsed = double.tryParse(height);
    final weightParsed = double.tryParse(weight);
    String desc = '';
    double imc = 0;

    if (heightParsed != null && weightParsed != null) {
      final height = heightParsed / 100;
      imc = weightParsed / (height * height);

      if (imc < 18.5) {
        desc = "Underweight 😔";
      } else if (imc < 25) {
        desc = "Normal weight 💪😎";
      } else if (imc < 30) {
        desc = "Overweight ⚠️";
      } else if (imc < 35) {
        desc = "Obesity class I 😕";
      } else if (imc < 40) {
        desc = "Obesity class II 😟";
      } else {
        desc = "Obesity class III 😨";
      }
      setState(() {
        haveImc = true;
        result = imc;
        imcDesc = desc;
        inputWeight.clear();
        inputHeight.clear();
      });
    } else {
      haveImc = false;
    }
  }
}
