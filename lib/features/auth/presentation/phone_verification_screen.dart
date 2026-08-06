import 'package:flutter/material.dart';

class PhoneVerificationScreen extends StatelessWidget {
  final String? redirectPath;

  const PhoneVerificationScreen({
    super.key,
    this.redirectPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Phone'),
      ),
      body: const Center(
        child: Text(
          'Phone verification UI will go here',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}
