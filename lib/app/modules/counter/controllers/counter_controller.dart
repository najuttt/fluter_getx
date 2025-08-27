import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CounterController extends GetxController {
  RxInt hitung = 0.obs;

  void increment() {
    if (hitung < 100) {
      hitung++;
    } else {
      Get.snackbar(
        'Stop',
        'Counter tidak boleh kurang dari 1',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.warning, color: Colors.white),
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
      );
    }
  }

  void decrement() {
    if (hitung > 0) {
      hitung--;
    } else {
      Get.snackbar(
        'Stop',
        'Counter tidak boleh kurang dari 0',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.warning, color: Colors.white),
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
      );
    }
  }

  void reset() {
    hitung.value = 0;
  }
  
}
