import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text('Posts Demo'),
            subtitle: const Text('View a list of posts from a remote API.'),
            onTap: () => controller.navigateToPosts(),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings Demo'),
            subtitle: const Text('Change settings and persist them locally.'),
            onTap: () => controller.navigateToSettings(),
          ),
          ListTile(
            leading: const Icon(Icons.list_alt),
            title: const Text('Database Demo'),
            subtitle: const Text('A demo of local database with sqflite.'),
            onTap: () => controller.navigateToTodos(),
          ),
        ],
      ),
    );
  }
}
