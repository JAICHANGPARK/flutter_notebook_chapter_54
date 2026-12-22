import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class AssistantHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AssistantHomePage> createState() => _AssistantHomePageState();
}

class _AssistantHomePageState extends State<AssistantHomePage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              color: Color.fromRGBO(175, 226, 245, 1),
              gradient: RadialGradient(
                center: .topRight,
                radius: .7,
                colors: [
                  .fromRGBO(77, 181, 184, 1),
                  .fromRGBO(114, 190, 214, 1),
                  .fromRGBO(118, 193, 218, 1),
                  .fromRGBO(195, 232, 247, 1),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: SafeArea(
            bottom: false,
            child: Column(
              spacing: 24,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Text(
                            "Mate",
                            style: TextStyle(fontWeight: .bold, fontSize: 28),
                          ),
                          Spacer(),
                          Container(
                            height: 52,
                            width: 52,
                            decoration: BoxDecoration(
                              shape: .circle,
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Badge(
                                child: Icon(
                                  Icons.notifications_active_outlined,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 52,
                            width: 52,
                            decoration: BoxDecoration(
                              shape: .circle,
                              gradient: LinearGradient(
                                begin: .topCenter,
                                end: .bottomCenter,
                                colors: [
                                  .fromRGBO(31, 145, 182, 1),
                                  .fromRGBO(25, 136, 140, 1),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Gap(32),
                      Text("Hello Dream"),
                      Text(
                        "Clever tips.",
                        style: TextStyle(
                          fontSize: 32,
                          fontStyle: .italic,
                          fontWeight: .bold,
                        ),
                      ),
                      Text(
                        "Easier choices",
                        style: TextStyle(
                          fontSize: 32,
                          fontStyle: .italic,
                          fontWeight: .bold,
                        ),
                      ),
                      Gap(32),
                      Container(
                        height: 54,
                        decoration: ShapeDecoration(
                          shape: StadiumBorder(),
                          color: Colors.white,
                        ),
                        padding: .only(left: 16, right: 4, top: 4, bottom: 4),
                        child: Row(
                          spacing: 12,
                          children: [
                            Icon(Icons.search),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  border: .none,
                                  hintText: "Ask Anything...",
                                  // hintStyle: TextStyle(color: Colors.grey),
                                ),
                              ),
                            ),
                            Container(
                              padding: .all(12),
                              decoration: BoxDecoration(
                                shape: .circle,
                                gradient: LinearGradient(
                                  begin: .topCenter,
                                  end: .bottomCenter,
                                  colors: [
                                    .fromRGBO(31, 145, 182, 1),
                                    .fromRGBO(25, 136, 140, 1),
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.subdirectory_arrow_right,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .only(
                        topLeft: .circular(42),
                        topRight: .circular(42),
                      ),
                    ),
                    padding: .all(20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              "Advisers",
                              style: TextStyle(fontSize: 24, fontWeight: .bold),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                border: Border(bottom: BorderSide()),
                              ),
                              child: Row(
                                spacing: 3,
                                children: [
                                  Text("See all"),
                                  Icon(Icons.arrow_right_alt),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 1.25,
                                ),

                            itemBuilder: (context, index) {
                              return Container(
                                padding: .all(20),
                                decoration: BoxDecoration(
                                  borderRadius: .circular(24),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: .05,
                                      ),
                                      blurRadius: 10,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: .start,
                                  mainAxisAlignment: .spaceBetween,
                                  spacing: 24,
                                  children: [
                                    Icon(Icons.wallet, size: 32,),
                                    Text(
                                      "Finance Adviser",
                                      style: TextStyle(fontWeight: .bold,
                                      fontSize: 18,),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
