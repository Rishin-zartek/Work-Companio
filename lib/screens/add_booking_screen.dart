import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../models/booking.dart';
import '../models/client.dart';
import '../providers/bookings_provider.dart';
import '../providers/clients_provider.dart';

class AddBookingScreen extends ConsumerStatefulWidget {
  const AddBookingScreen({super.key});

  @override
  ConsumerState<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends ConsumerState<AddBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _lookPreferenceController = TextEditingController();
  final _notesController = TextEditingController();
  final _quoteController = TextEditingController(text: '0');
  final _travelFeeController = TextEditingController(text: '0');
  final _advanceController = TextEditingController(text: '0');
  
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  EventType _eventType = EventType.bridal;
  bool _isSareeDraping = false;
  
  double get _totalQuote => double.tryParse(_quoteController.text) ?? 0;
  double get _travelFee => double.tryParse(_travelFeeController.text) ?? 0;
  double get _advance => double.tryParse(_advanceController.text) ?? 0;
  double get _balanceDue => (_totalQuote + _travelFee) - _advance;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _lookPreferenceController.dispose();
    _notesController.dispose();
    _quoteController.dispose();
    _travelFeeController.dispose();
    _advanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Booking'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildClientSection(),
            const SizedBox(height: 16),
            _buildDateTimeSection(),
            const SizedBox(height: 16),
            _buildEventDetailsSection(),
            const SizedBox(height: 16),
            _buildMoneySection(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveBooking,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: const Text('Save Booking'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClientSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Client Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Client Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter client name';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Date & Time',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Event Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(_selectedDate)),
              onTap: _selectDate,
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Start Time'),
              subtitle: Text(_selectedTime.format(context)),
              onTap: _selectTime,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventDetailsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Event Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            SegmentedButton<EventType>(
              segments: const [
                ButtonSegment(value: EventType.bridal, label: Text('Bridal')),
                ButtonSegment(value: EventType.party, label: Text('Party')),
                ButtonSegment(value: EventType.other, label: Text('Other')),
              ],
              selected: {_eventType},
              onSelectionChanged: (Set<EventType> newSelection) {
                setState(() {
                  _eventType = newSelection.first;
                });
              },
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Saree Draping'),
              value: _isSareeDraping,
              onChanged: (value) {
                setState(() {
                  _isSareeDraping = value;
                });
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _lookPreferenceController,
              decoration: const InputDecoration(
                labelText: 'Look Preference',
                border: OutlineInputBorder(),
                hintText: 'e.g., Natural, Glamorous',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Additional Notes',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoneySection() {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Financial Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _quoteController,
              decoration: const InputDecoration(
                labelText: 'Base Quote (₹)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.currency_rupee),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _travelFeeController,
              decoration: const InputDecoration(
                labelText: 'Travel Fee (₹)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _advanceController,
              decoration: const InputDecoration(
                labelText: 'Advance Paid (₹)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.payment),
              ),
              keyboardType: TextInputType.number,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'BALANCE DUE:',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    '₹${_balanceDue.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _saveBooking() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final eventDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final conflicts = await ref.read(bookingsNotifierProvider.notifier).checkConflicts(eventDateTime);
    
    if (conflicts.isNotEmpty && mounted) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Double Booking Warning!'),
          content: Text(
            'There ${conflicts.length == 1 ? "is" : "are"} ${conflicts.length} booking(s) within 4 hours of this time. Proceed?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Proceed'),
            ),
          ],
        ),
      );

      if (proceed != true) return;
    }

    final client = Client()
      ..name = _nameController.text
      ..phone = _phoneController.text.isEmpty ? null : _phoneController.text;

    final booking = Booking()
      ..eventDate = eventDateTime
      ..bookingDate = DateTime.now()
      ..eventType = _eventType
      ..isSareeDraping = _isSareeDraping
      ..lookPreference = _lookPreferenceController.text.isEmpty ? null : _lookPreferenceController.text
      ..location = _locationController.text.isEmpty ? null : _locationController.text
      ..notes = _notesController.text.isEmpty ? null : _notesController.text
      ..totalQuote = _totalQuote
      ..travelFee = _travelFee
      ..advanceAmount = _advance
      ..isBalancePaid = false
      ..kitChecklist = [
        'Foundation',
        'Brushes',
        'Lights',
        'Lipsticks',
        'Eye Shadow Palette',
        'Mascara',
        'Eyeliner',
        'Blush',
        'Setting Spray',
      ]
      ..checkedItems = [];

    await ref.read(bookingsNotifierProvider.notifier).addBooking(booking, client);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking saved successfully!')),
      );
      context.pop();
    }
  }
}
