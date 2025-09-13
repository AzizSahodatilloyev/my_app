import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          children: [
            Options(
              title: 'Dark Mode',
              trailing: Switch.adaptive(
                value: darkMode,
                onChanged: (value) {
                  setState(() {
                    darkMode = value;
                  });
                },
              ),
            ),
            Options(
              title: 'Export Date',
              trailing: IconButton(
                onPressed: () {},
                icon: Icon(Icons.chevron_right, size: 30, color: Colors.black),
              ),
            ),
            Options(
              title: 'Clear Data',

              trailing: IconButton(
                onPressed: () {},
                icon: Icon(Icons.chevron_right, size: 30, color: Colors.black),
              ),
            ),
            Options(
              title: 'App version',
              trailing: Text(
                '1.0.0',
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Options extends StatelessWidget {
  final String title;
  final Widget trailing;
  const Options({super.key, required this.title, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Color(0xFF008080),
      elevation: 4,
      child: ListTile(
        title: Text(
          title.toString(),
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        trailing: trailing,
      ),
    );
  }
}
