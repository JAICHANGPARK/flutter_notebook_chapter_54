import 'package:material_ui/material_ui.dart';

class TripPlanningMainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanningMainPage> createState() => _TripPlanningMainPageState();
}

class _TripPlanningMainPageState extends State<TripPlanningMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: .fromRGBO(242, 242, 242, 1),
      body: SafeArea(
        child: Stack(children: [
          Positioned.fill(child: IndexedStack(
            children: [
              Placeholder(),
              Placeholder()
            ],
          )),
          Positioned(
              left: 24,
              right: 24,
              bottom: 12,
              child: Container(
            height: 72,
            child: Placeholder(),
          ))
        ]),
      ),
    );
  }
}
