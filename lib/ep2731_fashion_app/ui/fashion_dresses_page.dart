import 'package:material_ui/material_ui.dart';

class FashionDressesPage extends StatefulWidget {
  const new({super.key});

  @override
  State<FashionDressesPage> createState() => _FashionDressesPageState();
}

class _FashionDressesPageState extends State<FashionDressesPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            spacing: 8,
            children: [
              Container(
                padding: .all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: .circular(12),
                ),
                child: Icon(Icons.arrow_back),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    "Dresses",
                    style: TextStyle(fontWeight: .bold, fontSize: 24),
                  ),
                ),
              ),
              Container(
                padding: .all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: .circular(12),
                ),
                child: Icon(Icons.favorite_border),
              ),
              Container(
                padding: .all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: .circular(12),
                ),
                child: Badge(
                  child: Icon(Icons.shopping_bag_outlined),
                  label: Text("2"),
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: .circular(16),
            ),
            padding: .symmetric(horizontal: 8, vertical: 4),
            child: Row(
              spacing: 12,
              children: [
                Icon(Icons.search),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: .none,
                      hintText: "Search for brands, styles...",
                    ),
                  ),
                ),
                Container(
                  padding: .all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: .circular(16),
                  ),
                  child: Icon(Icons.tune, color: Colors.white),
                ),
              ],
            ),
          ),
          SizedBox(height: 58, child: Placeholder()),
          Expanded(child: )
        ],
      ),
    );
  }
}
