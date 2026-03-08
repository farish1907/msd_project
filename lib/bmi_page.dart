import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BMICalculatorPage extends StatefulWidget {
  final Function(double, String) onSave;
  const BMICalculatorPage({super.key, required this.onSave});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController _heightController = TextEditingController(
    text: "170",
  );
  final TextEditingController _weightController = TextEditingController(
    text: "70",
  );

  double get bmi {
    double h = double.tryParse(_heightController.text) ?? 0;
    double w = double.tryParse(_weightController.text) ?? 0;
    if (h <= 0 || w <= 0) return 0.0;
    return double.parse((w / ((h / 100) * (h / 100))).toStringAsFixed(2));
  }

  String get status {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Healthy Weight";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F4),
      appBar: AppBar(
        title: const Text("Calculate BMI"),
        backgroundColor: const Color(0xFF8DAA91),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Text(
                    "LIVE BMI RESULT",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    bmi.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8DAA91),
                    ),
                  ),
                  Text(
                    status.toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _buildInputField(
              controller: _heightController,
              label: "Height",
              unit: "cm",
              icon: Icons.height,
            ),
            const SizedBox(height: 16),
            _buildInputField(
              controller: _weightController,
              label: "Weight",
              unit: "kg",
              icon: Icons.monitor_weight_outlined,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D3E2F),
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                widget.onSave(bmi, status);
                Navigator.pop(context);
              },
              child: const Text(
                "SAVE DATA",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String unit,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
        ],
        onChanged: (val) => setState(() {}),
        decoration: InputDecoration(
          icon: Icon(icon, color: const Color(0xFF8DAA91)),
          labelText: label,
          suffixText: unit,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
