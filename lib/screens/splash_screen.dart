import 'package:flutter/material.dart';
import 'package:waste_ops_field/constants/colors.dart';
import 'package:waste_ops_field/screens/login_screen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../utils/screen_size.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Wait 3 seconds then navigate to home
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  LoginScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white
                    ]
                )
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: AppMedia.height(context) * 0.2,
                  width: AppMedia.width(context) * 0.4,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/images/logo.gif"), fit: BoxFit.contain)
                  ),
                ),
                /*TyperAnimatedTextKit(
                  text: ["Vandal BAR"],
                textStyle: TextStyle(
                  color: whiteColor,
                  fontSize: 40,
                  fontWeight: FontWeight.bold
                ),
                displayFullTextOnTap: true,
              )*/
                AnimatedTextKit(
                    pause: const Duration(milliseconds: 500),
                    displayFullTextOnTap: true,
                    stopPauseOnTap: true,
                    animatedTexts: [
                      WavyAnimatedText(
                        'WasteOps Field',
                        textStyle: const TextStyle(
                          fontSize: 25,
                          color: darkGreen,
                          fontWeight: FontWeight.w600,
                        ),
                        speed: const Duration(milliseconds: 150),
                      ),
                    ]
                )
              ],
            ),
          )
          ,
        ],
      ),
    );
  }
}
