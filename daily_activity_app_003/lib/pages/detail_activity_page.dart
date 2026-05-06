import 'package:flutter/material.dart';

import '../models/activity_model.dart';

class DetailActivityPage extends StatelessWidget {
  final Activity activity;

  const DetailActivityPage({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail")),

      body: Center(
        child: Text(activity.title, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
