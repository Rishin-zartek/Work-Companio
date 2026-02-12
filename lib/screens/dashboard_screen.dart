import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';
import '../providers/bookings_provider.dart';
import '../models/booking.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    final bookingsAsync = ref.watch(bookingsNotifierProvider);
    final now = DateTime.now();
    final greeting = _getGreeting();

    return Scaffold(
      appBar: AppBar(
        title: Text('$greeting, Artist'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: bookingsAsync.when(
        data: (bookings) {
          final todayBookings = bookings.where((b) => _isSameDay(b.eventDate, now)).toList();
          final upcomingBookings = bookings
              .where((b) => b.eventDate.isAfter(now) && !_isSameDay(b.eventDate, now))
              .toList()
            ..sort((a, b) => a.eventDate.compareTo(b.eventDate));
          final upcoming3 = upcomingBookings.take(3).toList();

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCalendar(bookings),
                const Divider(),
                _buildTodaySection(todayBookings),
                const Divider(),
                _buildUpcomingSection(upcoming3),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/dashboard/add-booking'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCalendar(List<Booking> bookings) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        selectedDayPredicate: (day) => _isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            _selectedDay = selectedDay;
            _focusedDay = focusedDay;
          });
        },
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
          markerDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            shape: BoxShape.circle,
          ),
        ),
        calendarBuilders: CalendarBuilders(
          markerBuilder: (context, date, events) {
            final dayBookings = bookings.where((b) => _isSameDay(b.eventDate, date)).length;
            if (dayBookings == 0) return null;

            Color markerColor;
            if (dayBookings >= 2) {
              markerColor = Colors.red;
            } else if (dayBookings == 1) {
              markerColor = Colors.yellow[700]!;
            } else {
              markerColor = Colors.green;
            }

            return Positioned(
              bottom: 1,
              child: Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: markerColor,
                  shape: BoxShape.circle,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTodaySection(List<Booking> todayBookings) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Today's Jobs",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (todayBookings.isEmpty)
            const Text('No bookings for today')
          else
            ...todayBookings.map((booking) => _buildBookingCard(booking)),
        ],
      ),
    );
  }

  Widget _buildUpcomingSection(List<Booking> upcomingBookings) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Upcoming',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (upcomingBookings.isEmpty)
            const Text('No upcoming bookings')
          else
            ...upcomingBookings.map((booking) => _buildBookingCard(booking)),
        ],
      ),
    );
  }

  Widget _buildBookingCard(Booking booking) {
    final timeFormat = DateFormat('hh:mm a');
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(_getEventIcon(booking.eventType)),
        ),
        title: Text(booking.client.value?.name ?? 'Unknown Client'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${timeFormat.format(booking.eventDate)} • ${booking.location ?? "No location"}'),
            Text(
              dateFormat.format(booking.eventDate),
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        trailing: Chip(
          label: Text(
            booking.eventType.name.toUpperCase(),
            style: const TextStyle(fontSize: 10),
          ),
        ),
        onTap: () => context.push('/dashboard/booking/${booking.id}'),
      ),
    );
  }

  bool _isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  IconData _getEventIcon(EventType type) {
    switch (type) {
      case EventType.bridal:
        return Icons.favorite;
      case EventType.party:
        return Icons.celebration;
      case EventType.other:
        return Icons.event;
    }
  }
}
