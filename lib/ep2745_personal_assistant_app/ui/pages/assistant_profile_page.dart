import 'package:material_ui/material_ui.dart';

class AssistantProfilePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AssistantProfilePage> createState() => _AssistantProfilePageState();
}

class _AssistantProfilePageState extends State<AssistantProfilePage> {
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
        Positioned.fill(child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(),
                Expanded(child: Center(child: Text("Profile"),)),
                CircleAvatar(),
                CircleAvatar(),
              ],
            )

          ],
        ))
      ],
    );
  }
}
