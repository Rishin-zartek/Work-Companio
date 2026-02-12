import 'package:flutter/material.dart';

class ClientProfileScreen extends StatelessWidget {
  final String id;
  
  const ClientProfileScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Client Profile'),
      ),
      body: Center(
        child: Text('Client Profile Screen - ID: $id'),
      ),
    );
  }
}
