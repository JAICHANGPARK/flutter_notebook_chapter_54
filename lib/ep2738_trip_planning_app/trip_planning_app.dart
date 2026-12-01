import 'package:material_ui/material_ui.dart';

import 'ui/trip_planning_main_page.dart';

class TripPlanningApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TripPlanningMainPage(),
    );
  }
}