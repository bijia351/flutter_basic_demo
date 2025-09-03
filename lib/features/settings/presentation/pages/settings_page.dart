import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../controllers/settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          Obx(
            () => SwitchListTile(
              title: const Text('Dark Mode'),
              value: controller.isDarkMode.value,
              onChanged: (value) {
                controller.toggleDarkMode(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}
