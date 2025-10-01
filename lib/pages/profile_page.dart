import 'package:flutter/material.dart';

import 'package:quiz_124230030/models/food_list.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  final List<Food> recentFood; // Data food yang diterima

  const ProfilePage({
    super.key,
    required this.username,
    required this.recentFood,
  });

  @override
  Widget build(BuildContext context) {
    // ... (warna dan app bar tetap sama)
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        title: Text('Profile: $username'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Bagian Atas: Foto Profil dan Nama ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://picsum.photos/id/1084/536/354?grayscale",
                      ),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.amber, width: 1),
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Bio',
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 30),

            // --- 2. Header Recently food ---
            const Text(
              "List food",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // --- 3. Daftar food menggunakan ListView.builder ---
            // Gunakan Column.children karena sudah di dalam SingleChildScrollView
            ...recentFood.map((food) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildfoodItem(food),
              );
            }).toList(),

            // --------------------------------------------------
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk menampilkan satu item food
  Widget _buildfoodItem(Food food) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Foto food (Kiri)
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.network(
            food.image,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 16),

        // 2. Judul dan Deskripsi (Kanan)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul food
              Text(
                food.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              // Deskripsi Singkat food
              Text(
                // Ambil potongan deskripsi agar ringkas
                food.description.length > 150
                    ? '${food.description.substring(0, 150)}...'
                    : food.description,
                style: const TextStyle(fontSize: 14, color: Colors.white),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
