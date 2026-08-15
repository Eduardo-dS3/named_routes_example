import 'package:flutter/material.dart';
import 'package:named_routes_example/utils/routes_config.dart';

class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page One'),
        actions: [
          IconButton(
            icon: const Icon(Icons.navigate_next),
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.SECOND.name);
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('This is Page One'),
      ),
    );
  }
}