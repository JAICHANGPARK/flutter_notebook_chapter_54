import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class TripPlanHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanHomePage> createState() => _TripPlanHomePageState();
}

class _TripPlanHomePageState extends State<TripPlanHomePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 16,
        children: [
          Row(
            spacing: 8,
            children: [
              Text("Home", style: TextStyle(fontWeight: .bold, fontSize: 28)),
              Spacer(),
              Container(
                padding: .all(8),
                decoration: BoxDecoration(
                  shape: .circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 12,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(Icons.notifications),
              ),
              Container(
                padding: .all(8),
                decoration: BoxDecoration(
                  shape: .circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 12,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(Icons.menu),
              ),
            ],
          ),
          Gap(12),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: "Weekend", style: TextStyle(fontSize: 32)),
                TextSpan(
                  text: " Escape to",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: .w300,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Row(
            spacing: 12,
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: .circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .15),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                padding: .all(2),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(12),
                    color: Colors.black,
                  ),
                ),
              ),
              Text("Beautiful Bali", style: TextStyle(fontSize: 32)),
            ],
          ),
          Row(
            children: [
              Container(
                height: 42,
                width: 120,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 62,
                        decoration: ShapeDecoration(
                          shape: StadiumBorder(
                            side: BorderSide(color: Colors.white),
                          ),
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 62,
                        decoration: ShapeDecoration(
                          shape: StadiumBorder(
                            side: BorderSide(color: Colors.white),
                          ),
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 48,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 62,
                        decoration: ShapeDecoration(
                          shape: StadiumBorder(
                            side: BorderSide(color: Colors.white),
                          ),
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text("3 traveler", style: TextStyle(fontSize: 32)),
            ],
          ),
          Gap(12),
          Row(
            spacing: 5,
            children: [
              Text("Sunset", style: TextStyle(fontSize: 20)),
              Text("at", style: TextStyle(fontSize: 20)),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: Colors.white),
              ),
              Text("Korea", style: TextStyle(fontSize: 20)),
              Text("before dinner", style: TextStyle(fontSize: 20)),
            ],
          ),
          Divider(),
          Column(
            spacing: 12,
            children: [
              Row(
                children: [
                  Text(
                    "2 Booking, 2 Locations",
                    style: TextStyle(color: Colors.grey, fontWeight: .w400),
                  ),
                  Spacer(),
                  Text("Timeline"),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
              Container(
                height: 120,
                padding: .symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        spacing: 4,
                        children: [
                          Text(
                            "Fri @ 7:30pm",
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            "Surf Spot Point",
                            style: TextStyle(fontSize: 20, fontWeight: .bold),
                          ),
                          Text(
                            "Busan, Korea",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 90,
                      decoration: ShapeDecoration(
                        shape: RoundedSuperellipseBorder(
                          borderRadius: .circular(16),
                        ),
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 120,
                padding: .symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .center,
                        spacing: 4,
                        children: [
                          Text(
                            "Fri @ 7:30pm",
                            style: TextStyle(color: Colors.grey),
                          ),
                          Text(
                            "Surf Spot Point",
                            style: TextStyle(fontSize: 20, fontWeight: .bold),
                          ),
                          Row(
                            spacing: 8,
                            children: [
                              Text(
                                "Busan, Korea",
                                style: TextStyle(color: Colors.grey),
                              ),
                              Container(
                                decoration: ShapeDecoration(
                                  shape: StadiumBorder(),
                                  color: Colors.green[100],
                                ),
                                child: Row(

                                  children: [
                                    CircleAvatar(
                                      radius: 10,
                                      backgroundColor: Colors.lightGreen,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      child: Text("Booking",style: TextStyle(
                                        fontSize: 10,
                                      ),),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 90,
                      decoration: ShapeDecoration(
                        shape: RoundedSuperellipseBorder(
                          borderRadius: .circular(16),
                        ),
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
