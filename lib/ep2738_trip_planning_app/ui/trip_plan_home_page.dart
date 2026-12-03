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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            spacing: 8,
            children: [
              Text("Home",style: TextStyle(
                fontWeight: .bold,
                fontSize: 28,
              ),),
              Spacer(),
              Container(
                padding: .all(8),
                decoration: BoxDecoration(
                  shape: .circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .05),
                      blurRadius: 12,
                      spreadRadius: 4

                    )
                  ],
                ),
                child: Icon(Icons.notifications),
              ),
              Container(
                padding: .all(8),
                decoration: BoxDecoration(
                  shape: .circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: .05),
                        blurRadius: 12,
                        spreadRadius: 4
                    )
                  ],
                ),
                child: Icon(Icons.menu),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
