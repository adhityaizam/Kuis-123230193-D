import 'package:flutter/material.dart';
import 'models/menu_model.dart';

class DetailPage extends StatefulWidget {
  final MenuModel menu;
  const DetailPage({super.key, required this.menu});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // State tombol Like
  bool isLiked = false;
  late TextEditingController komentarController;

  @override
  void initState() {
    super.initState();
    komentarController = TextEditingController();
  }

  @override
  void dispose() {
    komentarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.menu.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Foto (Lebar/Wide)
            Image.network(
              widget.menu.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            //Detail (Judul, Deskripsi)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Judul dan Tombol Like
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.menu.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                          size: 30,
                        ),
                        onPressed: () {
                          setState(() {
                            isLiked = !isLiked;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(isLiked ? "Ditambahkan ke Favorit" : "Dihapus dari Favorit"),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
    
                  const Divider(height: 40, thickness: 1),

                  //Deskripsi
                  const Text(
                    "Tentang Menu Ini:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.menu.desc,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5, 
                      color: Colors.black87,
                    ),
                  ),
                  
                  const SizedBox(height: 30),

                  TextField(
                    controller: komentarController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: "Tulis Komentar Anda",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),

                  const Divider(height: 40, thickness: 1),
                  
                  // Tombol Tambahan
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {},
                      child: const Text("Berikan Komentar", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}