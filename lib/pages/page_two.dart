import 'package:flutter/material.dart';
import 'package:named_routes_example/utils/routes_config.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {

    final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final cardNumber = arguments?['cardNumber'] as String?;
    final cvv = arguments?['cvv'] as String?;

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
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Card Number: $cardNumber'),
            Text('CVV: $cvv'),
          ],
        ), // Column
      ), // Padding
    );
  }
}