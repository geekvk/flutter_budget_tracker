import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:budget_tracker/view/buget/budget_screen.dart';
import 'package:budget_tracker/view/home/home_screen.dart';
import 'package:flutter/material.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int selectedTab = 0;
  PageStorageBucket pageStorageBucket = PageStorageBucket();
  Widget currentTabView = const HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.gray,
      body: Stack(
        
        children: [
          PageStorage(
            bucket: pageStorageBucket, 
            child: currentTabView,
          ),
          SafeArea(
            child: Column(
            children: [
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        "assets/images/bottom_bar_bg.png",
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          IconButton(
                            onPressed: (){
                              setState(() {
                                selectedTab = 0;
                                currentTabView = HomeScreen();
                              });
                            },
                            icon: Image.asset(
                              "assets/images/home.png", 
                              width: 20, 
                              height: 20,
                              color: selectedTab == 0 ? TColor.white : TColor.gray30 ,
                            ),
                          ),
                          IconButton(
                            onPressed: (){
                              setState(() {
                                selectedTab = 1;
                                currentTabView = BudgetScreen();
                              });
                            },
                            icon: Image.asset(
                              "assets/images/budgets.png", 
                              width: 20, 
                              height: 20,
                              color: selectedTab == 1 ? TColor.white : TColor.gray30 ,
                            ),
                          ),
                          SizedBox(width: 50, height: 50),
                          IconButton(
                            onPressed: (){
                              setState(() {
                                selectedTab = 2;
                                currentTabView = HomeScreen();
                              });
                            },
                            icon: Image.asset(
                              "assets/images/calendar.png",
                              width: 20, 
                              height: 20,
                              color: selectedTab == 2 ? TColor.white : TColor.gray30 ,
                            ),
                          ),
                          IconButton(
                            onPressed: (){
                              setState(() {
                                selectedTab = 3;
                                currentTabView = HomeScreen();
                              });
                            },
                            icon: Image.asset(
                              "assets/images/creditcards.png",
                              width: 20, 
                              height: 20,
                              color: selectedTab == 3 ? TColor.white : TColor.gray30 ,
                            ),
                          ),
                          
                        ],
                      )
                    ],
                  ),
                  InkWell(
                    onTap: (){
                      
                    },
                    child: Container(
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: TColor.secondary.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4)
                          )
                        ],
                        borderRadius: BorderRadius.circular(50),
                        
                      ),
                      child: Image.asset(
                        "assets/images/center_btn.png",
                        width: 55,
                        height: 55,
                      ),
                    ),
                  )
                  ],
                ),
              )
            ],
            )
          ),
        ],
      ),
    );
  }
}