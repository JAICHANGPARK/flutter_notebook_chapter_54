import 'package:flutter_notebook_chapter_54/ep2731_fashion_app/fashion_app.dart';
import 'package:flutter_notebook_chapter_54/ep2731_fashion_app/ui/fashion_home_page.dart';
import 'package:material_ui/material_ui.dart';

import 'fashion_dresses_page.dart';

class FashionMainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<FashionMainPage> createState() => _FashionMainPageState();
}

class _FashionMainPageState extends State<FashionMainPage> {
  int pageNum = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: pageNum,
                children: [FashionHomePage(), FashionDressesPage()],
              ),
            ),
            Align(
              alignment: .bottomCenter,
              child: Container(
                padding: .all(6),
                margin: .only(bottom: 32),
                decoration: ShapeDecoration(
                  shape: RoundedSuperellipseBorder(borderRadius: .circular(20)),
                  color: .fromRGBO(238, 238, 238, 1),
                ),
                child: Container(
                  padding: .all(8),
                  decoration: ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: .circular(16),
                    ),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    spacing: 12,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            pageNum = 0;
                          });
                        },
                        child: Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            borderRadius: .circular(16),
                            color: pageNum == 0
                                ? .fromRGBO(38, 39, 36, 1)
                                : Colors.white,
                          ),
                          child: Icon(
                            Icons.home_outlined,
                            size: 28,
                            color: pageNum == 0 ? Colors.white : Colors.black,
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
                          width: 52,
                          decoration: BoxDecoration(
                            borderRadius: .circular(16),
                            border: .all(color: Colors.grey[300]!),
                            color: pageNum == 1
                                ? .fromRGBO(38, 39, 36, 1)
                                : Colors.white,
                          ),
                          child: Icon(Icons.favorite_outline,
                            color: pageNum == 1 ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          borderRadius: .circular(16),
                          border: .all(color: Colors.grey[300]!),
                        ),
                        child: Icon(Icons.shopping_bag_outlined),
                      ),
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          borderRadius: .circular(16),
                          border: .all(color: Colors.grey[300]!),
                        ),
                        child: Icon(Icons.favorite_outline),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
