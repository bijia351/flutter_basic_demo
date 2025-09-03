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
          // You can add more list tiles here to navigate to other features.
        ],
      ),
    );
  }
}
