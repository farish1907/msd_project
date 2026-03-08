import 'package:flutter/material.dart';
import 'package:firebase_analytics/firebase_analytics.dart'; // Import for Analytics
import 'food_diary_view.dart';
import 'health_dashboard.dart';
import 'profile_page.dart';
import 'water_page.dart';
import 'db/database_helper.dart'; // Import for DB

class MainNavigationScreen extends StatefulWidget {
  final String userName;
  final int userAge;
  final VoidCallback onLogout;
  final FirebaseAnalytics analytics; // Add this field for Lab 11

  const MainNavigationScreen({
    super.key,
    required this.userName,
    required this.userAge,
    required this.onLogout,
    required this.analytics, // Added to constructor
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 1;

  late String _currentName;
  late int _userAge;
  int _waterCount = 0;
  double? _bmiValue;
  String _bmiStatus = "Not Calculated";
  List<Map<String, dynamic>> _bmiHistory = [];

  @override
  void initState() {
    super.initState();
    _currentName = widget.userName;
    _userAge = widget.userAge;
    _loadBmiFromDatabase();
  }

  Future<void> _loadBmiFromDatabase() async {
    final history = await DbHelper().getBmiHistory();
    if (history != null) {
      setState(() => _bmiHistory = history);
      if (history.isNotEmpty) {
        final latestRecord = history.last;
        setState(() {
          _bmiValue = latestRecord['value'];
          _bmiStatus = latestRecord['status'];
        });
      }
    }
  }

  // Lab 11 - Step 4: Event Logger
  void _logAnalyticsEvent(String btnName) async {
    await widget.analytics.logEvent(
      name: 'button_pressed',
      parameters: {'button_id': btnName},
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const ViewFoodDiaryScreen(),
      HealthDashboard(
        waterCount: _waterCount,
        bmi: _bmiValue ?? 0.0,
        bmiStatus: _bmiStatus,
        onNavigateToWater: () {
          _logAnalyticsEvent('navigate_to_water'); // Trigger log
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WaterIntakePage(
                waterCount: _waterCount,
                onWaterUpdate: (newVal) => setState(() => _waterCount = newVal),
              ),
            ),
          );
        },
      ),
      ProfilePage(
        userName: _currentName,
        age: _userAge,
        currentBMI: _bmiValue,
        bmiStatus: _bmiStatus,
        history: _bmiHistory,
        onLogout: () {
          _logAnalyticsEvent('logout_button'); // Trigger log
          widget.onLogout();
        },
        onBMIUpdated: (val, status) async {
          await DbHelper().saveBmiRecord(val, status);

          _loadBmiFromDatabase();

          setState(() {
            _bmiValue = val;
            _bmiStatus = status;
            _bmiHistory.add({
              'value': val,
              'status': status,
              'date': DateTime.now().toString().split(' ')[0],
            });
          });
        },
        onProfileUpdated: (newName, newAge) async {
          // SAVE TO DATABASE
          await DbHelper().saveUser(newName, newAge);

          setState(() {
            _currentName = newName;
            _userAge = newAge;
          });
        },
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: const Color(0xFF8DAA91),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'Diary',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: 'Health',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
