import 'package:flutter/material.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          'الشاشة دي هتتبني في المرحلة 1',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}