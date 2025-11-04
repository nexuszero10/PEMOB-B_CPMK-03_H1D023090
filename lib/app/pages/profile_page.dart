import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil Saya')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue[100],
              child: Icon(Icons.person, size: 60, color: Colors.blue[800]),
            ),
            SizedBox(height: 16),
            Text(
              'Tansah Jumeneng Prayogi',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue[900]),
            ),
            Text(
              'tansah.prayogi@mhs.unsoed.ac.id',
              style: TextStyle(color: Colors.blueGrey),
            ),
            SizedBox(height: 16),
            Divider(),
            ListTile(
              leading: Icon(Icons.shopping_bag_outlined, color: Colors.blue),
              title: Text('Riwayat Transaksi'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.location_on_outlined, color: Colors.blue),
              title: Text('Daftar Alamat'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Logout'),
              onTap: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }
}
