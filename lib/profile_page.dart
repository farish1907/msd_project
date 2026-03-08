import 'package:flutter/material.dart';
import 'bmi_page.dart';
import 'bmi_history_page.dart';
import 'settings_page.dart';

class ProfilePage extends StatelessWidget {
  final String userName;
  final int age;
  final double? currentBMI;
  final String bmiStatus;
  final List<Map<String, dynamic>> history;
  final VoidCallback onLogout;
  final Function(double, String) onBMIUpdated;
  final Function(String, int) onProfileUpdated;

  const ProfilePage({
    super.key,
    required this.userName,
    required this.age,
    this.currentBMI,
    required this.bmiStatus,
    required this.history,
    required this.onLogout,
    required this.onBMIUpdated,
    required this.onProfileUpdated,
  });

  // --- EDIT PROFILE LOGIC ---
  void _showEditSheet(BuildContext context) {
    final nameController = TextEditingController(text: userName);
    final ageController = TextEditingController(text: age.toString());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 24,
          left: 24,
          right: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Edit Profile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                onProfileUpdated(
                  nameController.text,
                  int.tryParse(ageController.text) ?? age,
                );
                Navigator.pop(context);
              },
              child: const Text("Save Changes"),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // --- LOGOUT LOGIC ---
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Are you sure you want to sign out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(c);
              onLogout(); // Triggers the _userName = null in main.dart
            },
            child: const Text("Log Out", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F4),
      appBar: AppBar(
        title: const Text("My Profile"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note_rounded, size: 28),
            onPressed: () => _showEditSheet(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 1. Header Section
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF8DAA91),
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              userName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(
              "$age years old",
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 30),

          // 2. BMI Score Card
          _buildBMICard(context),

          const SizedBox(height: 30),

          // 3. Settings & History Section
          const Text(
            "Account Settings",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),

          _buildSettingsTile(
            icon: Icons.history_rounded,
            title: "BMI History",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => BMIHistoryPage(history: history),
              ),
            ),
          ),
          _buildSettingsTile(
            icon: Icons.settings_suggest_rounded,
            title: "App Settings",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => const SettingsPage()),
            ),
          ),
          _buildSettingsTile(
            icon: Icons.logout_rounded,
            title: "Log Out",
            iconColor: Colors.redAccent,
            textColor: Colors.redAccent,
            onTap: () => _showLogoutDialog(context),
          ),
        ],
      ),
    );
  }

  // --- REUSABLE UI HELPERS ---

  Widget _buildBMICard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          const Text("Current BMI Score", style: TextStyle(color: Colors.grey)),
          Text(
            currentBMI?.toStringAsFixed(2) ?? "--",
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8DAA91),
            ),
          ),
          Text(
            bmiStatus.toUpperCase(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const Divider(height: 30),
          ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => BMICalculatorPage(onSave: onBMIUpdated),
              ),
            ),
            child: const Text("Re-calculate BMI"),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = const Color(0xFF8DAA91),
    Color textColor = Colors.black87,
  }) {
    return Card(
      elevation: 0,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
