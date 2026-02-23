import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TextFieldScreen(),
    );
  }
}

class TextFieldScreen extends StatefulWidget {
  const TextFieldScreen({super.key});

  @override
  State<TextFieldScreen> createState() => _TextFieldScreenState();
}

class _TextFieldScreenState extends State<TextFieldScreen> {
  late FocusNode _usernameFocusNode;
  late FocusNode _passwordFocusNode;

  @override
  void initState() {
    super.initState();
    _usernameFocusNode = FocusNode();
    _passwordFocusNode = FocusNode();

    _usernameFocusNode.addListener(() => setState(() {}));
    _passwordFocusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "TextField FirstApp",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              focusNode: _usernameFocusNode,
              cursorColor: Colors.blue,
              decoration: InputDecoration(
                labelText: "Your User Name",
                hintText: "iamnewuser",
                labelStyle: TextStyle(
                  color: _usernameFocusNode.hasFocus
                      ? Colors.blue
                      : Colors.grey,
                ),
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.blue,
                    width: screenWidth * 0.005,
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            TextField(
              focusNode: _passwordFocusNode,
              cursorColor: Colors.blue,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Your Password",
                hintText: "Enter Password",
                labelStyle: TextStyle(
                  color: _passwordFocusNode.hasFocus
                      ? Colors.blue
                      : Colors.grey,
                ),
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.blue,
                    width: screenWidth * 0.005,
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.045),
            SizedBox(
              width: screenWidth * 0.28,
              height: screenHeight * 0.05,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(screenWidth * 0.008),
                  ),
                ),
                onPressed: () {},
                child: const Text("Sign In"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
