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
      home: VisiblityScreen(),
    );
  }
}

class VisiblityScreen extends StatefulWidget {
  const VisiblityScreen({super.key});

  @override
  State<VisiblityScreen> createState() => _VisiblityScreenState();
}

class _VisiblityScreenState extends State<VisiblityScreen> {
  bool isLogoVisible = true;

  void showLogo() => setState(() => isLogoVisible = true);
  void hideLogo() => setState(() => isLogoVisible = false);

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Visibility(
                visible: isLogoVisible,
                child: FlutterLogo(size: screenHeight * 0.29),
              ),
              SizedBox(height: screenHeight * 0.07),
              ElevatedButton(
                onPressed: isLogoVisible ? null : showLogo,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade300,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 100,
                    vertical: 12,
                  ),
                ),
                child: const Text('Show Logo'),
              ),

              SizedBox(height: screenHeight * 0.02),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade300,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 100,
                    vertical: 12,
                  ),
                ),
                onPressed: isLogoVisible ? hideLogo : null,
                child: const Text('Hide Logo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
