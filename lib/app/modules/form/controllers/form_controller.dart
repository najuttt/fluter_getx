import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getx/app/modules/form/views/results_screen_view.dart';

class FormController extends GetxController {
  RxString name = ''.obs;
  RxString gender = ''.obs;
  Rxn<DateTime> birth = Rxn<DateTime>();
  RxString phone = ''.obs;

  RxString nameError = ''.obs;
  RxString genderError = ''.obs;
  RxString birthError = ''.obs;
  RxString phoneError = ''.obs;

  void validateName({required String name}) {
    if (name.length < 3) {
      nameError.value = 'Name tidak boleh kurang dari 3 karakter';
    } else {
      nameError.value = '';
    }
  }

  void validateGender({required String? gender}) {
    if (gender == null || gender.isEmpty) {
      genderError.value = 'Jenis kelamin harus dipilih';
    } else {
      genderError.value = '';
    }
  }

  void validateBirth({required DateTime? birth}) {
    if (birth == null) {
      birthError.value = 'Tanggal lahir harus dipilih';
    } else {
      final now = DateTime.now();
      final age = now.year - birth.year;
      if (age < 2) {
        birthError.value = 'Usia harus minimal 2 tahun';
      } else {
        birthError.value = '';
      }
    }
  }

  void validatePhone({required String phone}) {
    if (!GetUtils.isPhoneNumber(phone)) {
      phoneError.value = 'Nomor telepon tidak valid. Contoh: 081234567890';
    } else {
      phoneError.value = '';
    }
  }

  void submitForm() {
    validateName(name: name.value);
    validateGender(gender: gender.value);
    validateBirth(birth: birth.value);
    validatePhone(phone: phone.value);

    if (nameError.value.isEmpty &&
        genderError.value.isEmpty &&
        birthError.value.isEmpty &&
        phoneError.value.isEmpty) {
        Get.to(
  () => ResultsScreenView(
    name: name.value,
    gender: gender.value,
    birth: birth.value,
    phone: phone.value,
  ),
);

    } else {
      Get.snackbar(
        'Error',
        'Submit Gagal, Tolong Periksa Kembali',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: Icon(Icons.error, color: Colors.white),
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 2),
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
