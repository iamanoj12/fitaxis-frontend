import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../styles.dart';
import 'welcome_page.dart';

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  bool _notificationsEnabled = true;
  double _fontSize = 16;
  String _language = "English";

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool("dark_mode") ?? false;
      _notificationsEnabled =
          prefs.getBool("notifications_enabled") ?? true;
      _fontSize = prefs.getDouble("font_size") ?? 16;
      _language = prefs.getString("language") ?? "English";
    });
  }

  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("dark_mode", value);
    setState(() => _darkMode = value);
  }

  Future<void> _toggleNotifications(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("notifications_enabled", value);
    setState(() => _notificationsEnabled = value);
  }

  Future<void> _changeLanguage(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("language", value);
    setState(() => _language = value);
  }

  Future<void> _changeFontSize(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble("font_size", value);
    setState(() => _fontSize = value);
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => WelcomePage()),
      (route) => false,
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(title, style: headingStyle.copyWith(fontSize: 20)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings", style: headingStyle)),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          //  General Settings
          _sectionTitle("General Settings"),
          ListTile(
            leading: Icon(Icons.language, color: Colors.blue),
            title: Text("Language", style: optionStyle),
            trailing: DropdownButton<String>(
              value: _language,
              underline: SizedBox(),
              items: ["English", "Hindi", "Nepali"]
                  .map(
                    (lang) => DropdownMenuItem(
                      value: lang,
                      child: Text(lang),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) _changeLanguage(val);
              },
            ),
          ),
          SwitchListTile(
            value: _darkMode,
            activeColor: const Color.fromARGB(255, 105, 125, 27),
            title: Text("Dark Mode", style: optionStyle),
            onChanged: _toggleDarkMode,
          ),
          ListTile(
            leading: Icon(Icons.format_size, color: Colors.purple),
            title: Text("Font Size", style: optionStyle),
            subtitle: Text("Adjust text size"),
            trailing: DropdownButton<double>(
              value: _fontSize,
              underline: SizedBox(),
              items: [14.0, 16.0, 18.0, 20.0]
                  .map(
                    (size) => DropdownMenuItem(
                      value: size,
                      child: Text(size.toString()),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) _changeFontSize(val);
              },
            ),
          ),
          SwitchListTile(
            value: _notificationsEnabled,
            activeColor: const Color.fromARGB(255, 105, 125, 27),
            title: Text("Enable Notifications", style: optionStyle),
            onChanged: _toggleNotifications,
          ),

          Divider(height: 40),

          //  About & Help Section
          _sectionTitle("About & Help"),
          ListTile(
            leading: Icon(Icons.info, color: Colors.teal),
            title: Text("About App", style: optionStyle),
            subtitle: Text("Version 1.0.0 • Developed by Group-2"),
          ),
          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.orange),
            title: Text("Help / FAQ", style: optionStyle),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("FAQ section coming soon 🚀"),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.feedback, color: Colors.green),
            title: Text("Send Feedback", style: optionStyle),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Feedback feature coming soon 📩"),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),

          Divider(height: 40),

          //  Logout
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _logout,
            child: Text(
              "Logout",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
