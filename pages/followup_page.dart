import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import '../styles.dart';
import 'update_calorie_page.dart';
import 'update_weight_page.dart';
import 'update_goal_page.dart';

class FollowUpPage extends StatefulWidget {
  @override
  State<FollowUpPage> createState() => _FollowUpPageState();
}

class _FollowUpPageState extends State<FollowUpPage> {
  final _notesController = TextEditingController();
  bool notificationsEnabled = false;
  TimeOfDay? waterTime;
  TimeOfDay? workoutTime;

  final FlutterLocalNotificationsPlugin
  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings
    initializationSettingsAndroid = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    final InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
        );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
    );
  }

  Future<void> _scheduleNotification(
    String title,
    String body,
    TimeOfDay time,
    int id,
  ) async {
    final now = DateTime.now();
    final scheduleTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    final tz.TZDateTime tzSchedule = tz.TZDateTime.from(
      scheduleTime,
      tz.local,
    );

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tzSchedule,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'reminder_channel',
          'Reminders',
          channelDescription: 'Notification channel for reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  void _pickTime(bool isWater) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        if (isWater) {
          waterTime = picked;
          if (notificationsEnabled) {
            _scheduleNotification(
              "Water Reminder",
              "Time to drink water 💧",
              picked,
              1,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "💧 Water reminder set for ${picked.format(context)}",
                ),
                backgroundColor: Colors.blue,
                duration: Duration(seconds: 2),
              ),
            );
          }
        } else {
          workoutTime = picked;
          if (notificationsEnabled) {
            _scheduleNotification(
              "Workout Reminder",
              "Time to exercise 💪",
              picked,
              2,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "🏋️ Workout reminder set for ${picked.format(context)}",
                ),
                backgroundColor: Colors.orange,
                duration: Duration(seconds: 2),
              ),
            );
          }
        }
      });
    }
  }

  Widget _optionCard(String text, {VoidCallback? onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: ListTile(
        title: Text(
          text,
          style: optionStyle.copyWith(fontWeight: FontWeight.bold),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.grey.shade600,
        ),
        onTap: onTap ?? () {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Follow Up", style: headingStyle)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text("Track your progress", style: headingStyle),
            SizedBox(height: 10),

            _optionCard(
              "Change Calorie Intake",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UpdateCaloriePage(),
                  ),
                );
              },
            ),

            _optionCard(
              "Update Weight",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UpdateWeightPage(),
                  ),
                );
              },
            ),

            _optionCard(
              "Change Goal",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ChangeGoalPage()),
                );
              },
            ),

            SizedBox(height: 30),

            // Suggestions section
            Text("Suggestions", style: headingStyle),
            SizedBox(height: 10),
            TextField(
              controller: _notesController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Enter your advice/notes",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: neonGreen,
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 30,
                ),
              ),
              onPressed: () {
                if (_notesController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Please enter a suggestion first",
                      ),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Suggestion sent successfully "),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
                _notesController.clear();
              },
              child: Text(
                "Send Suggestion",
                style: TextStyle(color: Colors.black),
              ),
            ),

            SizedBox(height: 30),

            // Notifications section
            Text("Notifications", style: headingStyle),
            SizedBox(height: 10),

            SwitchListTile(
              value: notificationsEnabled,
              activeThumbColor: const Color.fromARGB(
                255,
                105,
                125,
                27,
              ),
              title: Text("Set Reminders", style: optionStyle),
              onChanged: (val) {
                setState(() {
                  notificationsEnabled = val;
                });
              },
            ),

            if (notificationsEnabled) ...[
              ListTile(
                title: Text("💧 Water Reminder", style: optionStyle),
                subtitle: Text(
                  waterTime != null
                      ? "Set at ${waterTime!.format(context)}"
                      : "Not set",
                ),
                trailing: Icon(Icons.timer, color: Colors.blue),
                onTap: () => _pickTime(true),
              ),
              ListTile(
                title: Text(
                  "🏋️ Workout Reminder",
                  style: optionStyle,
                ),
                subtitle: Text(
                  workoutTime != null
                      ? "Set at ${workoutTime!.format(context)}"
                      : "Not set",
                ),
                trailing: Icon(
                  Icons.fitness_center,
                  color: Colors.orange,
                ),
                onTap: () => _pickTime(false),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
