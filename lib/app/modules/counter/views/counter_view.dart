import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  const CounterView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CounterView'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Obx(
              () => Text(
                'Counter Value: ${controller.hitung.toString()}',
                style: TextStyle(fontSize: controller.hitung.toDouble()),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    controller.increment();
                  },
                  child: Text('Tambah Counter'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    controller.decrement();
                  },
                  child: Text('Kurang Counter'),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.reset();
              },
              child: Text('Reset Counter'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.toNamed('/form');
              },
              child: Text('Go to Form'),
            ),
          ],
        ),
      ),
    );
  }
}
