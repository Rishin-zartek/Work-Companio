import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/bookings_provider.dart';
import '../models/booking.dart';

class FinanceScreen extends ConsumerStatefulWidget {
  const FinanceScreen({super.key});

  @override
  ConsumerState<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends ConsumerState<FinanceScreen> {
  DateTime _selectedMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          _buildMonthSelector(),
          Expanded(
            child: FutureBuilder<List<Booking>>(
              future: ref.read(bookingsNotifierProvider.notifier).getBookingsForMonth(
                    _selectedMonth.year,
                    _selectedMonth.month,
                  ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final bookings = snapshot.data ?? [];
                return _buildFinanceContent(bookings);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    final monthFormat = DateFormat('MMMM yyyy');

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  _selectedMonth = DateTime(
                    _selectedMonth.year,
                    _selectedMonth.month - 1,
                  );
                });
              },
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              monthFormat.format(_selectedMonth),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  _selectedMonth = DateTime(
                    _selectedMonth.year,
                    _selectedMonth.month + 1,
                  );
                });
              },
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinanceContent(List<Booking> bookings) {
    final advancesReceived = bookings.where((b) {
      return b.bookingDate.year == _selectedMonth.year &&
          b.bookingDate.month == _selectedMonth.month &&
          b.advanceAmount > 0;
    }).toList();

    final balancesCollected = bookings.where((b) {
      return b.eventDate.year == _selectedMonth.year &&
          b.eventDate.month == _selectedMonth.month &&
          b.isBalancePaid;
    }).toList();

    final totalAdvances = advancesReceived.fold<double>(
      0,
      (sum, booking) => sum + booking.advanceAmount,
    );

    final totalBalances = balancesCollected.fold<double>(
      0,
      (sum, booking) => sum + booking.balanceDue,
    );

    final totalIncome = totalAdvances + totalBalances;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSummaryCard(totalIncome, totalAdvances, totalBalances),
          const Divider(),
          _buildAdvancesSection(advancesReceived),
          const Divider(),
          _buildBalancesSection(balancesCollected),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(double totalIncome, double totalAdvances, double totalBalances) {
    return Card(
      margin: const EdgeInsets.all(16),
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Total Income',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '₹${totalIncome.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem('Advances', totalAdvances, Colors.blue),
                _buildSummaryItem('Balances', totalBalances, Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, double amount, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '₹${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancesSection(List<Booking> advancesReceived) {
    final dateFormat = DateFormat('MMM dd');

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Advances Received',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (advancesReceived.isEmpty)
            const Text('No advances received this month')
          else
            ...advancesReceived.map((booking) => Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: const Icon(Icons.payment, color: Colors.blue),
                    ),
                    title: Text(booking.client.value?.name ?? 'Unknown'),
                    subtitle: Text('Booked on ${dateFormat.format(booking.bookingDate)}'),
                    trailing: Text(
                      '₹${booking.advanceAmount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                )),
        ],
      ),
    );
  }

  Widget _buildBalancesSection(List<Booking> balancesCollected) {
    final dateFormat = DateFormat('MMM dd');

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Balances Collected',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (balancesCollected.isEmpty)
            const Text('No balances collected this month')
          else
            ...balancesCollected.map((booking) => Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange[100],
                      child: const Icon(Icons.check_circle, color: Colors.orange),
                    ),
                    title: Text(booking.client.value?.name ?? 'Unknown'),
                    subtitle: Text('Event on ${dateFormat.format(booking.eventDate)}'),
                    trailing: Text(
                      '₹${booking.balanceDue.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}
