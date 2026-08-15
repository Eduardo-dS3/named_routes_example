import 'package:flutter/material.dart';
import 'package:named_routes_example/utils/routes_config.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Two'),
        actions: [
          IconButton(
            icon: const Icon(Icons.navigate_next),
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.THIRD.name);
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('This is Page Two'),
      ),
    );
  }
}