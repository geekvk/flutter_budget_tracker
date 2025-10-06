import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:budget_tracker/common_widget/custom_text_input.dart';
import 'package:budget_tracker/common_widget/primary_button.dart';
import 'package:budget_tracker/common_widget/secondary_button.dart';
import 'package:budget_tracker/view/login/signup_view.dart';
import 'package:budget_tracker/view/main_tab/main_tab_screen.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController txtEmail = TextEditingController();
  TextEditingController txtpPassword = TextEditingController();

  @override
  void dispose() {
    // Always clean up controllers
    txtEmail.dispose();
    txtpPassword.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: TColor.gray,
      body: SafeArea(
            child: SingleChildScrollView(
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
                    const SizedBox(
                      height: 250,
                    ),
                    CustomTextInput(
                      title: "Email Address",
                      keybordType: TextInputType.emailAddress,
                      controller: txtEmail,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomTextInput(
                      title: "Password",
                      controller: txtpPassword,
                      isObsecure: true,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
              
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            height: 5,
                            decoration: BoxDecoration(
                              color: TColor.gray70,
                            
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            height: 5,
                            decoration: BoxDecoration(
                              color: TColor.gray70,
                            
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            height: 5,
                            decoration: BoxDecoration(
                              color: TColor.gray70,
                            
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            height: 5,
                            decoration: BoxDecoration(
                              color: TColor.gray70,
                            
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Use 8 or more characters with a mix letters/ numbers & symbols",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color : TColor.gray50, 
                        fontSize: 14
                      ),
                    ),
                    const SizedBox(height: 30),
                    PrimaryButton(
                      title: "Sign In",
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const MainTabScreen(),));
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "If you don't have an account",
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
                      title: "Sign Up",
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpScreen(),));
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    
                  ],
                ),
              ),
            ),
          )
    );
  }
}