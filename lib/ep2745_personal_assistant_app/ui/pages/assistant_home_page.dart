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
        Positioned.fill(child: Container()),
        Positioned.fill(
          child: Column(
            children: [
              Row(
                children: [
                  Text("Mate"),
                  Container(
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(shape: .circle)
                  ),
                  Container(
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(shape: .circle)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
