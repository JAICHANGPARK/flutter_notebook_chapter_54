import 'package:flutter_notebook_chapter_54/ep2745_personal_assistant_app/ui/pages/assistant_profile_page.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/assistant_home_page.dart';

class AssistantMainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AssistantMainPage> createState() => _AssistantMainPageState();
}

class _AssistantMainPageState extends State<AssistantMainPage> {
  int pageNum = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(
              index: pageNum,
              children: [
                AssistantHomePage(),
                Container(),
                Container(),
                AssistantProfilePage(),
              ],
            ),
          ),
          Align(
            alignment: .bottomCenter,
            child: Container(
              margin: .only(bottom: 32, left: 24, right: 24),
              padding: .symmetric(vertical: 6, horizontal: 6),
              decoration: ShapeDecoration(
                shape: StadiumBorder(),
                color: Colors.white,
                shadows: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .1),
                    spreadRadius: 10,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                // spacing: 16,
                mainAxisAlignment: .center,
                mainAxisSize: .min,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        pageNum = 0;
                      });
                    },
                    child: Container(
                      height: 52,
                      padding: .symmetric(horizontal: 16),
                      decoration: pageNum == 0
                          ? ShapeDecoration(
                              shape: StadiumBorder(),
                              gradient: LinearGradient(
                                begin: .bottomCenter,
                                end: .topCenter,
                                colors: [
                                  .fromRGBO(24, 133, 130, 1),
                                  .fromRGBO(31, 147, 188, 1),
                                ],
                              ),
                            )
                          : null,
                      child: pageNum == 0
                          ? Row(
                              spacing: 4,
                              children: [
                                Icon(Icons.home_filled, color: Colors.white),
                                Text(
                                  "Home",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            )
                          : IconButton(
                              onPressed: () {
                                setState(() {
                                  pageNum = 0;
                                });
                              },
                              icon: Icon(Icons.home_filled),
                            ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        pageNum = 1;
                      });
                    },
                    child: Container(
                      height: 52,
                      padding: .symmetric(horizontal: 16),
                      decoration: pageNum == 1
                          ? ShapeDecoration(
                              shape: StadiumBorder(),
                              gradient: LinearGradient(
                                begin: .bottomCenter,
                                end: .topCenter,
                                colors: [
                                  .fromRGBO(24, 133, 130, 1),
                                  .fromRGBO(31, 147, 188, 1),
                                ],
                              ),
                            )
                          : null,
                      child: pageNum == 1
                          ? Row(
                              spacing: 4,
                              children: [
                                Icon(Icons.chat_bubble_outline, color: Colors.white),
                                Text(
                                  "Chat",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            )
                          : IconButton(
                              onPressed: () {
                                setState(() {
                                                                  pageNum = 1;
                                                                });
                              },
                              icon: Icon(Icons.chat_bubble_outline),
                            ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        pageNum = 2;
                      });
                    },
                    child: Container(
                      height: 52,
                      padding: .symmetric(horizontal: 16),
                      decoration: pageNum == 2
                          ? ShapeDecoration(
                        shape: StadiumBorder(),
                        gradient: LinearGradient(
                          begin: .bottomCenter,
                          end: .topCenter,
                          colors: [
                                .fromRGBO(24, 133, 130, 1),
                                .fromRGBO(31, 147, 188, 1),
                          ],
                        ),
                      )
                          : null,
                      child: pageNum == 2
                          ? Row(
                        spacing: 4,
                        children: [
                          Icon(Icons.timer_outlined, color: Colors.white),
                          Text(
                            "History",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      )
                          : IconButton(
                        onPressed: () {
                          setState(() {
                            pageNum = 2;
                          });
                        },
                        icon: Icon(Icons.timer_outlined),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        pageNum = 3;
                      });
                    },
                    child: Container(
                      height: 52,
                      padding: .symmetric(horizontal: 16),
                      decoration: pageNum == 3
                          ? ShapeDecoration(
                        shape: StadiumBorder(),
                        gradient: LinearGradient(
                          begin: .bottomCenter,
                          end: .topCenter,
                          colors: [
                                .fromRGBO(24, 133, 130, 1),
                                .fromRGBO(31, 147, 188, 1),
                          ],
                        ),
                      )
                          : null,
                      child: pageNum == 3
                          ? Row(
                        spacing: 4,
                        children: [
                          Icon(Icons.person_3_outlined, color: Colors.white),
                          Text(
                            "Profile",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      )
                          : IconButton(
                        onPressed: () {
                          setState(() {
                            pageNum = 3;
                          });
                        },
                        icon: Icon(Icons.person_3_outlined),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
