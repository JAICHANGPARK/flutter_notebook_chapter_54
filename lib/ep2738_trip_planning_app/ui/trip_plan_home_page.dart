import 'package:material_ui/material_ui.dart';

class TripPlanHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanHomePage> createState() => _TripPlanHomePageState();
}

class _TripPlanHomePageState extends State<TripPlanHomePage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Home"),
            Container(
              decoration: BoxDecoration(
                shape: .circle,
                color: Colors.white,
                boxShadow: [],
              ),
              child: Icon(Icons.notifications),
            ),
          ],
        ),
      ],
    );
  }
}
