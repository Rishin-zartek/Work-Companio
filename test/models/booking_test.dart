import 'package:flutter_test/flutter_test.dart';
import 'package:mua_manager/models/booking.dart';
import 'package:mua_manager/models/client.dart';

void main() {
  group('Booking Model Tests', () {
    late Booking booking;

    setUp(() {
      booking = Booking()
        ..eventDate = DateTime(2024, 3, 15, 10, 0)
        ..bookingDate = DateTime(2024, 1, 10)
        ..eventType = EventType.bridal
        ..totalQuote = 10000.0
        ..travelFee = 500.0
        ..advanceAmount = 2000.0
        ..isBalancePaid = false;
    });

    test('balanceDue calculates correctly', () {
      expect(booking.balanceDue, 8500.0);
    });

    test('balanceDue with zero advance', () {
      booking.advanceAmount = 0.0;
      expect(booking.balanceDue, 10500.0);
    });

    test('balanceDue with full payment as advance', () {
      booking.advanceAmount = 10500.0;
      expect(booking.balanceDue, 0.0);
    });

    test('balanceDue with no travel fee', () {
      booking.travelFee = 0.0;
      expect(booking.balanceDue, 8000.0);
    });

    test('remainingBalance when not paid', () {
      expect(booking.remainingBalance, 8500.0);
    });

    test('remainingBalance when paid', () {
      booking.isBalancePaid = true;
      expect(booking.remainingBalance, 0.0);
    });

    test('remainingBalance updates when isBalancePaid changes', () {
      expect(booking.remainingBalance, 8500.0);
      booking.isBalancePaid = true;
      expect(booking.remainingBalance, 0.0);
      booking.isBalancePaid = false;
      expect(booking.remainingBalance, 8500.0);
    });

    test('balanceDue handles negative values (overpayment)', () {
      booking.advanceAmount = 15000.0;
      expect(booking.balanceDue, -4500.0);
    });

    test('default values are set correctly', () {
      final newBooking = Booking();
      expect(newBooking.isSareeDraping, false);
      expect(newBooking.totalQuote, 0.0);
      expect(newBooking.travelFee, 0.0);
      expect(newBooking.advanceAmount, 0.0);
      expect(newBooking.isBalancePaid, false);
    });

    test('EventType enum has all expected values', () {
      expect(EventType.values.length, 3);
      expect(EventType.values, contains(EventType.bridal));
      expect(EventType.values, contains(EventType.party));
      expect(EventType.values, contains(EventType.other));
    });
  });
}
