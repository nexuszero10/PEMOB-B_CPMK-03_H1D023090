import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<String> kategoriList = ['Jaket', 'Sweater', 'Kemeja', 'Kaos'];
    final List<Map<String, String>> produkPopuler = [
      {'nama': 'KREMLIN Bomber Jacket Space Putih - NOVA', 'deskripsi': 'KREMLIN CYBERNETIC SERIES.'},
      {'nama': 'KREMLIN x EVOS Sweatshirt Crewneck - NEXUS', 'deskripsi': 'Siap membawa KING EVOS agar IS BACKKK !'},
      {'nama': 'KREMLIN Shirt Kemeja Shortsleeve Denim Cotton Hidden Pocket - EDEN', 'deskripsi': 'Kemeja lengan pendek dengan looks denim cotton dari bahan chambray, bertekstur lembut, ringan, dan breathable .'},
      {'nama': 'KREMLIN T-Shirt Oversized Relaxed Fit Black - Fighter', 'deskripsi': 'Menggunakan bahan Cotton Combed 20s Premium yang lembut dan ketebalan yang pas.'},
      {'nama': 'KREMLIN Zipper Hoodie Limited series Infinity Freedom Red - FREEDOM', 'deskripsi': 'Dalam memperingati HUT RI ke-80, kami menghadirkan sebuah konsep yang terinspirasi dari makna angka delapan.'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Beranda',
          style: TextStyle(fontFamily: 'Poppins'),
        ),
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.PROFILE),
            icon: const Icon(Icons.person),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.blue[100],
              child: Center(
                child: Text(
                  'Promo Awal Bulan Anak Kost!',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    color: Colors.blue[900],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Kategori Produk',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.2, 
                ),
                itemCount: kategoriList.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    color: Colors.blue[50],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        kategoriList[index],
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.blue[900],
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Produk Populer',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                  fontSize: 18,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: produkPopuler.length,
              itemBuilder: (context, index) {
                final produk = produkPopuler[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: ListTile(
                      title: Text(
                        produk['nama']!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.blue[900],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        produk['deskripsi']!,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.blueGrey,
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => Get.toNamed(AppRoutes.PRODUCT_DETAIL),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
