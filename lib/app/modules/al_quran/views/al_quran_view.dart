import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/al_quran_controller.dart';
import 'package:flutter_getx/app/data/models/alquran.dart';
import 'package:flutter_getx/app/modules/al_quran/views/quran_detail_view.dart';

class AlQuranView extends GetView<AlQuranController> {
  const AlQuranView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Surah')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(controller.errorMessage.value),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: controller.fetchQurans,
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          );
        }

        final surahList = controller.surahList;
        if (surahList.isEmpty) {
          return const Center(child: Text('Data kosong'));
        }

        return ListView.separated(
          itemCount: surahList.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (ctx, i) {
            final AlquranModel surah = surahList[i];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  surah.nomor ?? "-",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                surah.nama ?? "Nama Surah",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                "${surah.type?.toUpperCase()} • ${surah.ayat} ayat",
              ),
              trailing: Text(
                surah.asma ?? "",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () => Get.to(() => QuranDetailView(surah: surah)),
            );
          },
        );
      }),
    );
  }
}
