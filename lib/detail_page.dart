import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String deskripsi;
  final String gambar;

  const DetailPage({
    super.key,
    required this.judul,
    required this.deskripsi,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E9F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3E9F4),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          judul,
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "DETAIL BUKU",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 20),
              
              Text(
                judul,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  gambar,
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                deskripsi,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17, height: 1.5),
              ),
            ],
          ),
        ),
      ),
   );
 }
}