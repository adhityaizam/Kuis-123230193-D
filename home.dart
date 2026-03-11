import 'package:flutter/material.dart';
import 'models/menu_model.dart';
import 'detail.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MenuModel> displayedMenus = List.from(MenuModel.menuList);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome, ${widget.username}"),
        backgroundColor: const Color.fromARGB(255, 255, 251, 0),
        foregroundColor: Colors.red,
      ),
      body: Column(
        children: [
          
          // List Menu
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: displayedMenus.length,
              itemBuilder: (context, index) {
                final menu = displayedMenus[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailPage(menu: menu)),
                  ),
                  child: Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    clipBehavior: Clip.antiAlias, // Agar gambar pas di card
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar (Wide)
                        Image.network(
                          menu.image,
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover, // Membuat gambar memenuhi area tanpa gepeng
                        ),
                        
                        // Judul n Teks
                       Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                menu.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              /*Text(
                                menu.category,
                                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                              ),*/
                              const SizedBox(height: 8),
                              Text(
                                menu.desc,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis, //limit teks
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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