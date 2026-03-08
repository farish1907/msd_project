import 'package:flutter/material.dart';

class WaterIntakePage extends StatefulWidget {
  // 1. ADD THESE ARGUMENTS
  final int waterCount;
  final Function(int) onWaterUpdate;

  const WaterIntakePage({
    super.key,
    required this.waterCount,
    required this.onWaterUpdate,
  });

  @override
  State<WaterIntakePage> createState() => _WaterIntakePageState();
}

class _WaterIntakePageState extends State<WaterIntakePage> {
  // 2. INITIALIZE FROM WIDGET
  late int glassesDrunk;
  final int dailyGoal = 8;

  @override
  void initState() {
    super.initState();
    glassesDrunk = widget.waterCount;
  }

  // Custom Sage Color Palette
  final Color sageMain = const Color(0xFF8DAA91);
  final Color sageLight = const Color(0xFFC1D3C5);
  final Color sageDark = const Color(0xFF6E8D73);

  String get _hydrationStatus {
    double percent = glassesDrunk / dailyGoal;
    if (percent == 0) return "Start your day with a glass!";
    if (percent < 0.5) return "Keep going, you're getting there.";
    if (percent < 1.0) return "Almost at your daily goal!";
    return "Perfectly Hydrated! Great job.";
  }

  @override
  Widget build(BuildContext context) {
    double progress = (glassesDrunk / dailyGoal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF9),
      appBar: AppBar(
        title: const Text("Daily Hydration"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
        // 3. SEND DATA BACK WHEN USER PRESSES BACK BUTTON
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            widget.onWaterUpdate(glassesDrunk);
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Center(
            child: Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: sageMain.withOpacity(0.1),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 10,
                      backgroundColor: sageLight.withOpacity(0.3),
                      color: sageMain,
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "$glassesDrunk",
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: sageDark,
                        ),
                      ),
                      Text(
                        "of $dailyGoal glasses",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              _hydrationStatus,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: sageDark,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 20,
                  offset: const Offset(0, -10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _actionButton(Icons.remove, Colors.grey, () {
                  if (glassesDrunk > 0) {
                    setState(() => glassesDrunk--);
                    widget.onWaterUpdate(glassesDrunk); // Sync immediately
                  }
                }),
                GestureDetector(
                  onTap: () {
                    if (glassesDrunk < 20) {
                      setState(() => glassesDrunk++);
                      widget.onWaterUpdate(glassesDrunk); // Sync immediately
                    }
                  },
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      color: sageMain,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: sageMain.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.local_drink,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ),
                _actionButton(Icons.refresh, Colors.grey, () {
                  setState(() => glassesDrunk = 0);
                  widget.onWaterUpdate(0);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, Color color, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: sageLight.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: sageDark, size: 28),
        padding: const EdgeInsets.all(12),
      ),
    );
  }
}
