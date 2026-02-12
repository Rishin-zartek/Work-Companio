import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';
import '../models/booking.dart';
import '../models/client.dart';
import 'isar_provider.dart';

part 'bookings_provider.g.dart';

@riverpod
class BookingsNotifier extends _$BookingsNotifier {
  @override
  Future<List<Booking>> build() async {
    final isar = await ref.watch(isarProvider.future);
    final bookings = await isar.bookings.where().findAll();
    
    for (var booking in bookings) {
      await booking.client.load();
    }
    
    return bookings;
  }

  Future<void> addBooking(Booking booking, Client client) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.clients.put(client);
      booking.client.value = client;
      await isar.bookings.put(booking);
      await booking.client.save();
      
      client.lastBookingDate = booking.eventDate;
      await isar.clients.put(client);
    });
    ref.invalidateSelf();
  }

  Future<void> updateBooking(Booking booking) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.bookings.put(booking);
      
      if (booking.client.value != null) {
        booking.client.value!.lastBookingDate = booking.eventDate;
        await isar.clients.put(booking.client.value!);
      }
    });
    ref.invalidateSelf();
  }

  Future<void> deleteBooking(int id) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.bookings.delete(id);
    });
    ref.invalidateSelf();
  }

  Future<Booking?> getBooking(int id) async {
    final isar = await ref.read(isarProvider.future);
    final booking = await isar.bookings.get(id);
    if (booking != null) {
      await booking.client.load();
    }
    return booking;
  }

  Future<List<Booking>> getBookingsForDate(DateTime date) async {
    final isar = await ref.read(isarProvider.future);
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);
    
    final bookings = await isar.bookings
        .filter()
        .eventDateBetween(startOfDay, endOfDay)
        .findAll();
    
    for (var booking in bookings) {
      await booking.client.load();
    }
    
    return bookings;
  }

  Future<List<Booking>> getBookingsForMonth(int year, int month) async {
    final isar = await ref.read(isarProvider.future);
    final startOfMonth = DateTime(year, month, 1);
    final endOfMonth = DateTime(year, month + 1, 0, 23, 59, 59);
    
    final bookings = await isar.bookings
        .filter()
        .eventDateBetween(startOfMonth, endOfMonth)
        .findAll();
    
    for (var booking in bookings) {
      await booking.client.load();
    }
    
    return bookings;
  }

  Future<List<Booking>> checkConflicts(DateTime eventDate) async {
    final isar = await ref.read(isarProvider.future);
    final fourHoursBefore = eventDate.subtract(const Duration(hours: 4));
    final fourHoursAfter = eventDate.add(const Duration(hours: 4));
    
    final bookings = await isar.bookings
        .filter()
        .eventDateBetween(fourHoursBefore, fourHoursAfter)
        .findAll();
    
    for (var booking in bookings) {
      await booking.client.load();
    }
    
    return bookings;
  }

  Future<List<Booking>> getTodayBookings() async {
    final now = DateTime.now();
    return getBookingsForDate(now);
  }

  Future<List<Booking>> getUpcomingBookings({int limit = 3}) async {
    final isar = await ref.read(isarProvider.future);
    final now = DateTime.now();
    
    final bookings = await isar.bookings
        .filter()
        .eventDateGreaterThan(now)
        .sortByEventDate()
        .limit(limit)
        .findAll();
    
    for (var booking in bookings) {
      await booking.client.load();
    }
    
    return bookings;
  }

  Future<List<Booking>> getClientBookings(int clientId) async {
    final isar = await ref.read(isarProvider.future);
    final bookings = await isar.bookings.where().findAll();
    
    final clientBookings = <Booking>[];
    for (var booking in bookings) {
      await booking.client.load();
      if (booking.client.value?.id == clientId) {
        clientBookings.add(booking);
      }
    }
    
    return clientBookings;
  }
}
