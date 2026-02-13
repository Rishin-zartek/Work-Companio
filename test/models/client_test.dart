import 'package:flutter_test/flutter_test.dart';
import 'package:mua_manager/models/client.dart';

void main() {
  group('Client Model Tests', () {
    test('Client can be created with required fields', () {
      final client = Client()
        ..name = 'Jane Doe'
        ..phone = '9876543210';

      expect(client.name, 'Jane Doe');
      expect(client.phone, '9876543210');
    });

    test('Client optional fields default to null', () {
      final client = Client()..name = 'John Doe';

      expect(client.phone, null);
      expect(client.notes, null);
      expect(client.photoPaths, null);
      expect(client.lastBookingDate, null);
    });

    test('Client can store notes', () {
      final client = Client()
        ..name = 'Jane Doe'
        ..notes = 'Allergic to latex';

      expect(client.notes, 'Allergic to latex');
    });

    test('Client can store multiple photo paths', () {
      final client = Client()
        ..name = 'Jane Doe'
        ..photoPaths = ['/path/to/photo1.jpg', '/path/to/photo2.jpg'];

      expect(client.photoPaths, hasLength(2));
      expect(client.photoPaths, contains('/path/to/photo1.jpg'));
      expect(client.photoPaths, contains('/path/to/photo2.jpg'));
    });

    test('Client can store last booking date', () {
      final bookingDate = DateTime(2024, 3, 15);
      final client = Client()
        ..name = 'Jane Doe'
        ..lastBookingDate = bookingDate;

      expect(client.lastBookingDate, bookingDate);
    });

    test('Client photo paths can be empty list', () {
      final client = Client()
        ..name = 'Jane Doe'
        ..photoPaths = [];

      expect(client.photoPaths, isEmpty);
    });
  });
}
