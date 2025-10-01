import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:quiz_124230030/models/food_list.dart';

class Detailpage extends StatelessWidget {
  final Food food;
  const Detailpage({super.key, required this.food});

  // Fungsi untuk meluncurkan URL
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    // Mencoba membuka URL. LaunchMode.externalApplication akan membukanya di browser eksternal.
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Menangani kesalahan jika URL tidak dapat dibuka
      throw Exception('Tidak dapat membuka tautan: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(food.image, height: 200),
            SizedBox(height: 20),
            Text(
              food.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // --- Tentang food (About) ---
            // const Text(
            //   'About food:',
            //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            // ),
            // const SizedBox(height: 8),
            Text(
              food.category,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const Divider(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Calories : ${food.calories}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                Text(
                  '💰 Price: ${food.price}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            // --- Ulasan (Review) ---
            const Text(
              'Description:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '${food.description}',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            // Text(
            //   '👥 Total Review: ${food.}',
            //   style: const TextStyle(fontSize: 16),
            // ),
            const Divider(height: 24),

            // --- Tags ---
            const Text(
              'Ingredients:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8.0, // Jarak antar tag horizontal
              runSpacing: 4.0, // Jarak antar baris tag vertikal
              children: food.ingredients.map((tag) {
                return Chip(
                  label: Text(tag),
                  backgroundColor: Colors.blue.shade50,
                  labelStyle: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                );
              }).toList(),
            ),
            const Divider(height: 30),

            // --- Link Store (Tombol yang Dapat Diklik) ---
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Panggil fungsi _launchUrl untuk membuka tautan toko
                  _launchUrl(food.recipeUrl);
                },

                icon: const Icon(Icons.open_in_new),
                label: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Text(
                    'Kunjungi Halaman Toko',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Jumlah dipesan : 1',
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                Text(
                  '💰 Price: ${food.price}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // TextFormField(
            //   // controller: counter, //agar bisa diambil valuenya
            //   style: TextStyle(
            //     color: Colors.white,
            //     fontWeight: FontWeight.bold,
            //   ),
            //   decoration: InputDecoration(
            //     hintText: "jumlah",
            //     hintStyle: TextStyle(
            //       color: Colors.white,
            //       fontWeight: FontWeight.bold,
            //     ),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.all(Radius.circular(10)),
            //     ),
            //     fillColor: Colors.blueGrey,
            //     filled: true,
            //   ),
            // ),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},

                icon: const Icon(Icons.open_in_new),
                label: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Text('Checkout', style: TextStyle(fontSize: 18)),
                ),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
