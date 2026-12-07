import 'dart:ui';

import 'package:flutter_notebook_chapter_54/ep2738_trip_planning_app/ui/trip_plan_chat_page.dart';
import 'package:flutter_notebook_chapter_54/ep2738_trip_planning_app/ui/trip_plan_home_page.dart';
import 'package:material_ui/material_ui.dart';

class TripPlanningMainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanningMainPage> createState() => _TripPlanningMainPageState();
}

class _TripPlanningMainPageState extends State<TripPlanningMainPage> {
  int pageNum = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: .fromRGBO(242, 242, 242, 1),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: pageNum,
                children: [TripPlanChatPage(), TripPlanHomePage()],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: switch (pageNum) {
                1 => SizedBox.shrink(),
                0 => ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 3),
                    child: Container(height: 220),
                  ),
                ),
                // TODO: Handle this case.
                int() => throw UnimplementedError(),
              },
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 32,
              child: Container(
                height: 62,
                child: Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: Container(
                        padding: .symmetric(horizontal: 12, vertical: 12),
                        decoration: ShapeDecoration(
                          shape: StadiumBorder(),
                          color: Colors.white,
                          shadows: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: .05),
                              spreadRadius: 2,
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  contentPadding: .only(bottom: 12, left: 12),
                                  border: .none,
                                  hintText: "Type away..",
                                ),
                              ),
                            ),
                            Icon(Icons.mic_outlined),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 68,
                      width: 130,
                      decoration: ShapeDecoration(
                        shape: StadiumBorder(),
                        color: Colors.white,
                        shadows: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .05),
                            spreadRadius: 2,
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      padding: .all(4),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  pageNum = 0;
                                });
                              },
                              child: Container(
                                height: 52,
                                decoration: ShapeDecoration(
                                  shape: StadiumBorder(),
                                  color: pageNum == 0
                                      ? Colors.grey[100]
                                      : Colors.transparent,
                                ),
                                child: Icon(Icons.chat_bubble_outline),
                              ),
                            ),
                          ),

                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  pageNum = 1;
                                });
                              },
                              child: Container(
                                height: 52,
                                decoration: ShapeDecoration(
                                  shape: StadiumBorder(),
                                  color: pageNum == 1
                                      ? Colors.grey[100]
                                      : Colors.transparent,
                                ),
                                child: Icon(Icons.timer_outlined),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
