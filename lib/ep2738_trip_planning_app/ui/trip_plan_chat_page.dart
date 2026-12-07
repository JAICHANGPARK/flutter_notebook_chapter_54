import 'package:material_ui/material_ui.dart';

class TripPlanChatPage extends StatefulWidget {
  const new({super.key});

  @override
  State<TripPlanChatPage> createState() => _TripPlanChatPageState();
}

class _TripPlanChatPageState extends State<TripPlanChatPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              decoration: ShapeDecoration(
                shape: StadiumBorder(),
                color: Colors.white,
                shadows: [
                  BoxShadow(color: Colors.black.withValues(alpha: .1), blurRadius: 8, spreadRadius: 2),

                ],

              ),
              child: Row(
                children: [
                  Icon(Icons.notifications),
                  Text("2"),

                ],
              ),

            ),
          ],
        ),
      ],
    );
  }
}
