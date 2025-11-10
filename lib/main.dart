import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Buku Perpustakaan',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.lightBlue[50],
      ),
      home: const BukuPage(),
    );
  }
}

class BukuPage extends StatelessWidget {
  const BukuPage({super.key});

  Widget buildImage(String path) {
    return Container(
      width: 60,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Buku Perpustakaan"),
        centerTitle: true,
        backgroundColor: Colors.lightBlue[400],
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: <Widget>[
          ListTile(
            leading: buildImage("assets/images/laut_bercerita.jpg"),
            title: const Text(
              "Laut Bercerita",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : KPG\n"
              "Tahun Terbit : 2017\n"
              "Sinopsis : Kisah perjuangan aktivis era Orde Baru yang hilang secara misterius.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/negri_para_bedebah.jpg"),
            title: const Text(
              "Negeri Para Bedebah",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia\n"
              "Tahun Terbit : 2012\n"
              "Sinopsis : Thriller politik tentang konspirasi ekonomi dan kekuasaan.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/dompetayah_sepatuibu.jpg"),
            title: const Text(
              "Dompet Ayah Sepatu Ibu",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Elex Media\n"
              "Tahun Terbit : 2020\n"
              "Sinopsis : Buku perjalanan hidup tentang keluarga, cinta, dan pengorbanan.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/pulang_pergi.jpeg"),
            title: const Text(
              "Pulang Pergi",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia Pustaka Utama\n"
              "Tahun Terbit : 2021\n"
              "Sinopsis : Novel tentang perjalanan hidup seorang pembunuh bayaran dalam mencari jati diri dan cinta.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/perempuan_nol.jpg"),
            title: const Text(
              "Perempuan di Titik Nol",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia Pustaka Utama\n"
              "Tahun Terbit : 2021\n"
              "Sinopsis : Kisah perjuangan seorang perempuan melawan penindasan dan ketidakadilan sosial.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/bumi_manusia.jpg"),
            title: const Text(
              "Bumi Manusia",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia Pustaka Utama\n"
              "Tahun Terbit : 2021\n"
              "Sinopsis : Novel klasik tentang cinta dan perjuangan dalam masa kolonialisme di Indonesia.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/you_do_you.jpg"),
            title: const Text(
              "You Do You",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia Pustaka Utama\n"
              "Tahun Terbit : 2021\n"
              "Sinopsis : Buku pengembangan diri yang mengajarkan untuk menerima diri sendiri dan hidup autentik.",
            ),
          ),
          const Divider(),

          ListTile(
            leading: buildImage("assets/images/madiun_sejarah.jpg"),
            title: const Text(
              "Madiun",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            subtitle: const Text(
              "Penerbit : Gramedia Pustaka Utama\n"
              "Tahun Terbit : 2021\n"
              "Sinopsis : Novel sejarah yang mengangkat kisah peristiwa Madiun dan konflik ideologi bangsa.",
            ),
          ),
        ],
      ),
    );
  }
}
