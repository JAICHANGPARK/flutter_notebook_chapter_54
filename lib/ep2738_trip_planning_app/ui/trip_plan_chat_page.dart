import 'package:material_ui/material_ui.dart';

class TripPlanChatPage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanChatPage> createState() => _TripPlanChatPageState();
}

class _TripPlanChatPageState extends State<TripPlanChatPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 16,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Container(
                decoration: ShapeDecoration(
                  shape: StadiumBorder(),
                  color: Colors.white,
                  shadows: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .1),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                padding: .symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  spacing: 4,
                  children: [Icon(Icons.notifications), Text("2")],
                ),
              ),
              Container(
                decoration: ShapeDecoration(
                  shape: StadiumBorder(),
                  color: Colors.white,
                  shadows: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .1),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                padding: .symmetric(horizontal: 6, vertical: 6),
                child: Icon(Icons.menu),
              ),
            ],
          ),
          Text("Chat", style: TextStyle(fontWeight: .bold, fontSize: 32)),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Container(
                  height: 60,
                  margin: .only(bottom: 16),
                  child: Row(
                    spacing: 12,

                    children: [
                      CircleAvatar(radius: 26),
                      Expanded(
                        child: Column(
                          spacing: 4,
                          mainAxisAlignment: .center,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "Move",
                              style: TextStyle(fontWeight: .bold, fontSize: 16),
                            ),
                            Text(
                              "Your Seoul is ready",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 120,
                        child: Center(
                          child: Container(
                            height: 42,
                            width: 42,
                            clipBehavior: .antiAlias,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: .circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: .1),
                                  spreadRadius: 4,
                                  blurRadius: 12,
                                  offset: Offset(0, 6)
                                )
                              ],
                            ),
                            padding: .all(1),
                            child: Container(
                              clipBehavior: .antiAlias,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: .circular(12),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(alignment: .topCenter, child: Text("9:12AM")),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
