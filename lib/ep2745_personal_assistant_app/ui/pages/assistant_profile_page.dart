import 'package:gap/gap.dart';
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
        Positioned.fill(
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    spacing: 4,
                    children: [
                      CircleAvatar(radius: 24),
                      Expanded(child: Center(child: Text("Profile"))),
                      CircleAvatar(radius: 24),
                      CircleAvatar(radius: 24),
                    ],
                  ),
                ),
                Gap(82),
                Expanded(child: Container(decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: .only(topRight: .circular(32),
                  topLeft: .circular(32),)
                ),),)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
