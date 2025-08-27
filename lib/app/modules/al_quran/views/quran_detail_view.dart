import 'package:flutter/material.dart';
import 'package:flutter_getx/app/data/models/alquran.dart';

class QuranDetailView extends StatelessWidget {
  final AlquranModel surah;
  const QuranDetailView({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(surah.nama ?? "Detail Surah"),
        centerTitle: true,
        backgroundColor: Colors.green[700],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Nama Surah
          Center(
            child: Text(
              surah.asma ?? "",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              surah.nama ?? "",
              style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
          ),

          const SizedBox(height: 20),

          // Info Surah
          Text("Arti: ${surah.arti ?? '-'}",
              style: const TextStyle(fontSize: 16)),
          Text("Jumlah Ayat: ${surah.ayat ?? 0}",
              style: const TextStyle(fontSize: 16)),
          Text("Jenis: ${surah.type ?? '-'}",
              style: const TextStyle(fontSize: 16)),
          Text("Nomor Surah: ${surah.nomor ?? '-'}",
              style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 20),

          // Keterangan
          Text(
            surah.keterangan ?? "Tidak ada keterangan.",
            textAlign: TextAlign.justify,
            style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
          ),
        ],
      ),
    );
  }
}
