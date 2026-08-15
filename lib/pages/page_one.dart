import 'package:flutter/material.dart';
import 'package:named_routes_example/utils/routes_config.dart';

class PageOne extends StatelessWidget {
  
  PageOne({super.key});

  TextEditingController cardNumberController = TextEditingController();
  TextEditingController cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page One'),
        actions: [
          IconButton(
            icon: const Icon(Icons.navigate_next),
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.SECOND.name,
                arguments: {
                  'cardNumber': cardNumberController.text,
                  'cvv': cvvController.text,
                },
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: cardNumberController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Card number',
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: cvvController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'CVV number',
              ),
            )
          ],
        ),
      ),
    );
  }
}