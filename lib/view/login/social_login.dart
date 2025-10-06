import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:budget_tracker/common_widget/primary_button.dart';
import 'package:budget_tracker/common_widget/secondary_button.dart';
import 'package:budget_tracker/common_widget/social_button.dart';
import 'package:budget_tracker/view/login/signup_view.dart';
import 'package:flutter/material.dart';

class SocialLoginScreen extends StatefulWidget {
  const SocialLoginScreen({super.key});

  @override
  State<SocialLoginScreen> createState() => _SocialLoginScreenState();
}

class _SocialLoginScreenState extends State<SocialLoginScreen> {
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: TColor.gray,
      body: SafeArea(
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
                  const SizedBox(height: 30),
                  SocialButton(
                    imagePath: "assets/images/google_btn.png", 
                    title: "Sign up with Google", 
                    color: Colors.white, 
                    logoPath: "assets/images/g_logo_8.png",
                    textColor: Colors.black,
                    onTap: (){},
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SocialButton(
                    imagePath: "assets/images/fb_btn.png", 
                    title: "Sign Up with Facebook", 
                    color: Colors.blue, 
                    logoPath: "assets/images/fb.png",
                    textColor: TColor.white,
                    onTap: (){},
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "or",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color : TColor.white, 
                      fontSize: 14
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SecondaryButton(
                    title: "Sign Up with e-mail",
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen(),));
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "By registering, you agree to our tems and conditions. Learn how we collect, user and share your data",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color : TColor.white, 
                      fontSize: 14
                    ),
                  )
                ],
              ),
            ),
          )
    );
  }
}