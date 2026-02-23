import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      home: SettingScreen(),
    );
  }
}

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _cellularDataEnabled = true;
  bool _wifiEnabled = false;
  String? _notificationSetting = 'allow';
  bool _microphoneAccess = true;
  bool _locationAccess = true;
  bool _hapticsEnabled = false;

  void showToast(String message, double fontSize) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black54,
      textColor: Colors.white,
      fontSize: fontSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;

    final responsiveFontSize = screenWidth * 0.04;
    final sectionTitleSize = screenWidth * 0.045;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text(
              "Toggle",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: sectionTitleSize,
              ),
            ),
          ),
          SwitchListTile(
            title: Text(
              'Cellular Data',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurpleAccent,
            activeTrackColor: Colors.deepPurple.shade300,
            value: _cellularDataEnabled,
            onChanged: (bool value) {
              setState(() => _cellularDataEnabled = value);
              showToast(
                "Cellular Data: ${value ? 'On' : 'Off'}",
                responsiveFontSize,
              );
            },
          ),
          SwitchListTile(
            title: Text(
              'Wi-Fi',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            value: _wifiEnabled,
            activeColor: Colors.deepPurpleAccent,
            activeTrackColor: Colors.deepPurple.shade300,
            onChanged: (bool value) {
              setState(() => _wifiEnabled = value);
              showToast("Wi-Fi: ${value ? 'On' : 'Off'}", responsiveFontSize);
            },
          ),
          const Divider(),
          ListTile(
            title: Text(
              'Single check',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: sectionTitleSize,
              ),
            ),
          ),
          RadioListTile<String>(
            title: Text(
              'Allow notifications',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurple,
            value: 'allow',
            groupValue: _notificationSetting,
            onChanged: (String? value) {
              setState(() => _notificationSetting = value);
              showToast("Notifications: On", responsiveFontSize);
            },
            controlAffinity: ListTileControlAffinity.trailing,
          ),
          RadioListTile<String>(
            title: Text(
              'Turn off notifications',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurple,
            value: 'turn_off',
            groupValue: _notificationSetting,
            onChanged: (String? value) {
              setState(() => _notificationSetting = value);
              showToast("Notifications: Off", responsiveFontSize);
            },
            controlAffinity: ListTileControlAffinity.trailing,
          ),
          const Divider(),
          ListTile(
            title: Text(
              'Multiple check',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: sectionTitleSize,
              ),
            ),
          ),
          CheckboxListTile(
            title: Text(
              'Microphone access',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurple,
            checkColor: Colors.white,
            value: _microphoneAccess,
            onChanged: (bool? value) {
              setState(() => _microphoneAccess = value ?? false);
              showToast(
                "Microphone: ${value == true ? 'Checked' : 'Unchecked'}",
                responsiveFontSize,
              );
            },
          ),
          CheckboxListTile(
            title: Text(
              'Location access',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurple,
            checkColor: Colors.white,
            value: _locationAccess,
            onChanged: (bool? value) {
              setState(() => _locationAccess = value ?? false);
              showToast(
                "Location: ${value == true ? 'Checked' : 'Unchecked'}",
                responsiveFontSize,
              );
            },
          ),
          CheckboxListTile(
            title: Text(
              'Haptics',
              style: TextStyle(fontSize: responsiveFontSize),
            ),
            activeColor: Colors.deepPurple,
            checkColor: Colors.white,
            value: _hapticsEnabled,
            onChanged: (bool? value) {
              setState(() => _hapticsEnabled = value ?? false);
              showToast(
                "Haptics: ${value == true ? 'Checked' : 'Unchecked'}",
                responsiveFontSize,
              );
            },
          ),
        ],
      ),
    );
  }
}
