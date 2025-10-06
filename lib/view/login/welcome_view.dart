import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:budget_tracker/common_widget/primary_button.dart';
import 'package:budget_tracker/common_widget/secondary_button.dart';
import 'package:budget_tracker/view/login/social_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void init(){
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }
  
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            "assets/images/welcome_screen.png",
            width: media.width,
            height: media.height,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/app_logo.png",
                    width: media.width * 0.5,
                    fit: BoxFit.contain,
                  ),
                  const Spacer(),
                  Text(
                    "Spend wise, Eearn More", 
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: TColor.white
                    ),
                  ),
                  const SizedBox(height: 30),
                  PrimaryButton(
                    title: "Get Start",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SocialLoginScreen(),));
                    },
                  ),
                  const SizedBox(height: 14),
                  SecondaryButton(
                    title: "I have an account",
                    onTap: () {
                      
                    },
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}