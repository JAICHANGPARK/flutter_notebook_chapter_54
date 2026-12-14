import 'package:flutter_notebook_chapter_54/ep2745_personal_assistant_app/ui/assistant_main_page.dart';
import 'package:material_ui/material_ui.dart';

class PersonalAssistantApp extends StatelessWidget {
  const PersonalAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AssistantMainPage(),
    );
  }
}
