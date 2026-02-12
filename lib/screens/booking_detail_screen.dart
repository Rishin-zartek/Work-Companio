import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/booking.dart';
import '../providers/bookings_provider.dart';

class BookingDetailScreen extends ConsumerStatefulWidget {
  final String id;

  const BookingDetailScreen({super.key, required this.id});

  @override
  ConsumerState<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends ConsumerState<BookingDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Booking?>(
      future: ref.read(bookingsNotifierProvider.notifier).getBooking(int.parse(widget.id)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final booking = snapshot.data;
        if (booking == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Booking Not Found')),
            body: const Center(child: Text('Booking not found')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Booking Details'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            bottom: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(icon: Icon(Icons.info), text: 'Info'),
                Tab(icon: Icon(Icons.checklist), text: 'Checklist'),
                Tab(icon: Icon(Icons.payment), text: 'Payment'),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _buildInfoTab(booking),
              _buildChecklistTab(booking),
              _buildPaymentTab(booking),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoTab(Booking booking) {
    final timeFormat = DateFormat('hh:mm a');
    final dateFormat = DateFormat('EEEE, MMM dd, yyyy');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 32, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              timeFormat.format(booking.eventDate),
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(dateFormat.format(booking.eventDate)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 32, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking.location ?? 'No location specified',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (booking.location != null) ...[
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _openInMaps(booking.location!),
                      icon: const Icon(Icons.map),
                      label: const Text('Open in Maps'),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Client Information',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(booking.client.value?.name ?? 'Unknown'),
                    subtitle: Text(booking.client.value?.phone ?? 'No phone'),
                  ),
                  if (booking.client.value?.notes != null) ...[
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.note),
                      title: const Text('Client Notes'),
                      subtitle: Text(booking.client.value!.notes!),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Event Details',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow('Event Type', booking.eventType.name.toUpperCase()),
                  _buildDetailRow('Saree Draping', booking.isSareeDraping ? 'Yes' : 'No'),
                  if (booking.lookPreference != null)
                    _buildDetailRow('Look Preference', booking.lookPreference!),
                  if (booking.notes != null) _buildDetailRow('Notes', booking.notes!),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistTab(Booking booking) {
    final checklist = booking.kitChecklist ?? [];
    final checkedItems = booking.checkedItems ?? [];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Kit Checklist',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              TextButton.icon(
                onPressed: () => _resetChecklist(booking),
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: checklist.length,
            itemBuilder: (context, index) {
              final item = checklist[index];
              final isChecked = checkedItems.contains(item);

              return CheckboxListTile(
                title: Text(item),
                value: isChecked,
                onChanged: (value) => _toggleChecklistItem(booking, item, value ?? false),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentTab(Booking booking) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Summary',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _buildPaymentRow('Base Quote', booking.totalQuote),
                  _buildPaymentRow('Travel Fee', booking.travelFee),
                  const Divider(),
                  _buildPaymentRow('Total', booking.totalQuote + booking.travelFee, isBold: true),
                  const Divider(),
                  _buildPaymentRow('Advance Paid', booking.advanceAmount, isGreen: true),
                  const Divider(),
                  _buildPaymentRow('Balance Due', booking.balanceDue, isBold: true, isRed: !booking.isBalancePaid),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          if (!booking.isBalancePaid)
            ElevatedButton(
              onPressed: () => _markAsSettled(booking),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(20),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
              child: const Text(
                'Mark as Settled',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          else
            Card(
              color: Colors.green[100],
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 32),
                    SizedBox(width: 16),
                    Text(
                      'Payment Settled',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String label, double amount, {bool isBold = false, bool isGreen = false, bool isRed = false}) {
    Color? textColor;
    if (isGreen) textColor = Colors.green;
    if (isRed) textColor = Colors.red;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 16,
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 16,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openInMaps(String location) async {
    final query = Uri.encodeComponent(location);
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open maps')),
        );
      }
    }
  }

  Future<void> _toggleChecklistItem(Booking booking, String item, bool isChecked) async {
    final checkedItems = List<String>.from(booking.checkedItems ?? []);

    if (isChecked) {
      if (!checkedItems.contains(item)) {
        checkedItems.add(item);
      }
    } else {
      checkedItems.remove(item);
    }

    booking.checkedItems = checkedItems;
    await ref.read(bookingsNotifierProvider.notifier).updateBooking(booking);
    setState(() {});
  }

  Future<void> _resetChecklist(Booking booking) async {
    booking.checkedItems = [];
    await ref.read(bookingsNotifierProvider.notifier).updateBooking(booking);
    setState(() {});
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Checklist reset')),
      );
    }
  }

  Future<void> _markAsSettled(Booking booking) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Payment'),
        content: Text('Mark ₹${booking.balanceDue.toStringAsFixed(2)} as settled?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      booking.isBalancePaid = true;
      await ref.read(bookingsNotifierProvider.notifier).updateBooking(booking);
      setState(() {});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment marked as settled!')),
        );
      }
    }
  }
}
