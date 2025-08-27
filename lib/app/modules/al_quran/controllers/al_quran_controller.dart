import 'package:get/get.dart';
import 'package:flutter_getx/app/data/models/alquran.dart';
import 'package:flutter_getx/app/service/quran_service.dart';

class  AlQuranController extends GetxController {
  final QuranService _QuranService = Get.put<QuranService>(QuranService());

  RxList surahList = <AlquranModel>[].obs; 
  RxBool isLoading = true.obs;
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchQurans();
  }

  void fetchQurans() async {
    try {
      isLoading(true);
      errorMessage('');
      final response = await _QuranService.fetchQurans();

      if (response.statusCode == 200) {
        final data = (response.body as List)
            .map((e) => AlquranModel.fromJson(e))
            .toList();
        surahList.assignAll(data);
      } else {
        errorMessage('Error: ${response.statusText}');
      }
    } catch (e) {
      errorMessage('Exception: $e');
    } finally {
      isLoading(false);
    }
  }
}
