import 'package:flutter/material.dart';

class DemoContent extends StatelessWidget {
  const DemoContent({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Expanded: $title',
        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
      ),
    );
  }
}
