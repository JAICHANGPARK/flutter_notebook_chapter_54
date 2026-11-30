import 'package:gap/gap.dart';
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
        spacing: 24,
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
          SizedBox(
            height: 54,
            child: ListView(
              scrollDirection: .horizontal,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: .circular(15),
                    color: Colors.black,
                  ),
                  padding: .symmetric(horizontal: 24),
                  margin: .only(right: 12),
                  child: Center(
                    child: Text("All", style: TextStyle(color: Colors.white)),
                  ),
                ),
                Container(
                  padding: .symmetric(horizontal: 24),
                  margin: .only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: .circular(15),
                    color: Colors.grey[300],
                  ),
                  child: Center(child: Text("Dresses", style: TextStyle())),
                ),
                Container(
                  padding: .symmetric(horizontal: 24),
                  margin: .only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: .circular(15),
                    color: Colors.grey[300],
                  ),
                  child: Center(child: Text("Tops", style: TextStyle())),
                ),
                Container(
                  padding: .symmetric(horizontal: 24),
                  margin: .only(right: 12),
                  decoration: BoxDecoration(
                    borderRadius: .circular(15),
                    color: Colors.grey[300],
                  ),
                  child: Center(child: Text("Shoes", style: TextStyle())),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: .7,
              ),

              itemBuilder: (context, index) {
                return Container(
                  decoration: ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: .circular(20),
                    ),
                    color: Color.fromRGBO(212, 210, 211, 1),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: .all(12),
                          decoration: BoxDecoration(
                            borderRadius: .circular(14),
                            color: Colors.white,
                          ),
                          child: Icon(Icons.favorite_border),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: .circular(14),
                            gradient: LinearGradient(
                              begin: .bottomCenter,
                              end: .topCenter,
                              colors: [
                                .fromRGBO(229, 231, 231, 1),
                                .fromRGBO(212, 210, 211, 1),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        bottom: 12,
                        child: Column(
                          spacing: 6,
                          crossAxisAlignment: .start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: .circular(4),
                              ),
                              padding: .symmetric(horizontal: 12, vertical: 6),
                              child: Text(
                                "New in",
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Gap(2),
                            Text("Knitted Sweater"),
                            Text(
                              '\$49.00',
                              style: TextStyle(fontWeight: .bold, fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
