import 'package:budget_tracker/common/color_extenstion.dart';
import 'package:budget_tracker/common_widget/custom_ark_painter.dart';
import 'package:budget_tracker/common_widget/segment_button.dart';
import 'package:budget_tracker/common_widget/status_button.dart';
import 'package:budget_tracker/common_widget/subscription_home_row.dart';
import 'package:budget_tracker/common_widget/upcoming_bills_row.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSubscription = true;
  List subscriptions = [
    {"name": "Spotify", "icon": "assets/images/spotify_logo.png", "price": "5.99"},
    {
      "name": "YouTube Premium",
      "icon": "assets/images/youtube_logo.png",
      "price": "18.99"
    },
    {
      "name": "Microsoft OneDrive",
      "icon": "assets/images/onedrive_logo.png",
      "price": "29.99"
    },
    {"name": "NetFlix", "icon": "assets/images/netflix_logo.png", "price": "15.00"}
  ];

  List bills = [
    {"name": "Spotify", "date": DateTime(2023, 07, 25), "price": "5.99"},
    {
      "name": "YouTube Premium",
      "date": DateTime(2023, 07, 25),
      "price": "18.99"
    },
    {
      "name": "Microsoft OneDrive",
      "date": DateTime(2023, 07, 25),
      "price": "29.99"
    },
    {"name": "NetFlix", "date": DateTime(2023, 07, 25), "price": "15.00"}
  ];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: TColor.gray,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: media.width * 1.1,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: TColor.gray70.withOpacity(0.5),
                borderRadius: BorderRadius.only(
                  bottomLeft: const Radius.circular(25),
                  bottomRight: const Radius.circular(25)
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/images/home_bg.png"
                  ),
                  Container(
                    padding: EdgeInsets.only(bottom: media.width * 0.1),
                    width: media.width * 0.75,
                    height: media.width * 0.75,
                    child: CustomPaint(
                      painter: CustomArkPainter(),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/images/app_logo.png",
                        width: media.width * 0.35,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 15,),
                      Text("\$1,2456", style: TextStyle(
                        color: TColor.white,
                        fontSize: 35,
                        fontWeight: FontWeight.w700
                      ),),
                      const SizedBox(height: 15,),
                      Text("This month bills", style: TextStyle(
                        color: TColor.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w100
                      ),),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: TColor.border.withOpacity(0.15)
                          ),
                          color: TColor.gray60.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12)
                        ),
                        child: Text(
                          "See your budget",
                          style: TextStyle(
                            color: TColor.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Spacer(),
                        Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: StatusButton(
                              title: "Active Subs",
                              value: "\$10.50",
                              onPressed: (){},
                              statusColor: TColor.secondary,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: StatusButton(
                              title: "Highest subs",
                              value: "\$10.50",
                              onPressed: (){},
                              statusColor: TColor.secondaryG,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: StatusButton(
                              title: "Lowest Subs",
                              value: "\$10.50",
                              onPressed: (){},
                              statusColor: TColor.primary,
                            ),
                          )
                        ],
                      ),
                      ]
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical:20, horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical:8, horizontal: 8),
              height: 50,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15)
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SegmentButton(
                        onPressed : (){
                          setState(() {
                            isSubscription = !isSubscription;
                          });
                        },
                        isActive: isSubscription,
                        title: "Your Subscription",
                      )
                    ),
                    Expanded(
                    child: SegmentButton(
                        onPressed : (){
                          setState(() {
                            isSubscription = !isSubscription;
                          });
                        },
                        isActive: !isSubscription,
                        title: "Upcomming bills",
                      )
                    )
                ],
              ),
            ),
            if(isSubscription)
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: subscriptions.length,
              itemBuilder: (context, index) {
                var sObj = subscriptions[index] as Map<String, dynamic>? ?? {};
                return SubscriptionHomeRow(
                  sObj: sObj,
                  onPressed: () {
                    
                  },
                );
              },
            ),
            if(!isSubscription)
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: subscriptions.length,
              itemBuilder: (context, index) {
                var sObj = bills[index] as Map<String, dynamic>? ?? {};
                return UpcomingBillsRow(
                  sObj: sObj,
                  onPressed: () {
                    
                  },
                );
              },
            ),
            
            SizedBox(height: 100),


          ],
        ),
      ),
    );
  }
}