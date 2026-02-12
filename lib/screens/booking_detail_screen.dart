import 'package:flutter/material.dart';

class BookingDetailScreen extends StatelessWidget {
  final String id;
  
  const BookingDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Details'),
      ),
      body: Center(
        child: Text('Booking Detail Screen - ID: $id'),
      ),
    );
  }
}
