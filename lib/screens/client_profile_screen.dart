import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/client.dart';
import '../providers/clients_provider.dart';
import '../providers/bookings_provider.dart';
import 'package:intl/intl.dart';

class ClientProfileScreen extends ConsumerStatefulWidget {
  final String id;

  const ClientProfileScreen({super.key, required this.id});

  @override
  ConsumerState<ClientProfileScreen> createState() => _ClientProfileScreenState();
}

class _ClientProfileScreenState extends ConsumerState<ClientProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Client?>(
      future: ref.read(clientsNotifierProvider.notifier).getClient(int.parse(widget.id)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final client = snapshot.data;
        if (client == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Client Not Found')),
            body: const Center(child: Text('Client not found')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(client.name),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(client),
                const Divider(),
                _buildSkinProfile(client),
                const Divider(),
                _buildBookingHistory(client),
                const Divider(),
                _buildGallery(client),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _takePhoto(client),
            child: const Icon(Icons.camera_alt),
          ),
        );
      },
    );
  }

  Widget _buildHeader(Client client) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(
                client.name.isNotEmpty ? client.name[0].toUpperCase() : '?',
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              client.name,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (client.phone != null) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => _makeCall(client.phone!),
                    icon: const Icon(Icons.phone),
                    tooltip: 'Call',
                  ),
                  IconButton(
                    onPressed: () => _openWhatsApp(client.phone!),
                    icon: const Icon(Icons.message),
                    tooltip: 'WhatsApp',
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSkinProfile(Client client) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skin Profile',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                client.notes ?? 'No notes available',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingHistory(Client client) {
    return FutureBuilder(
      future: ref.read(bookingsNotifierProvider.notifier).getClientBookings(client.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final bookings = snapshot.data ?? [];
        final dateFormat = DateFormat('MMM dd, yyyy');

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Booking History',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              if (bookings.isEmpty)
                const Text('No bookings yet')
              else
                ...bookings.map((booking) => Card(
                      child: ListTile(
                        leading: Icon(_getEventIcon(booking.eventType)),
                        title: Text(booking.eventType.name.toUpperCase()),
                        subtitle: Text(dateFormat.format(booking.eventDate)),
                        trailing: Text('₹${booking.totalQuote.toStringAsFixed(0)}'),
                      ),
                    )),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGallery(Client client) {
    final photos = client.photoPaths ?? [];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gallery',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (photos.isEmpty)
            const Text('No photos yet')
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: photos.length,
              itemBuilder: (context, index) {
                final photoPath = photos[index];
                return GestureDetector(
                  onTap: () => _viewPhoto(photoPath),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(photoPath),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  IconData _getEventIcon(eventType) {
    switch (eventType.toString()) {
      case 'EventType.bridal':
        return Icons.favorite;
      case 'EventType.party':
        return Icons.celebration;
      default:
        return Icons.event;
    }
  }

  Future<void> _takePhoto(Client client) async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      final photoPaths = List<String>.from(client.photoPaths ?? []);
      photoPaths.add(photo.path);
      client.photoPaths = photoPaths;

      await ref.read(clientsNotifierProvider.notifier).updateClient(client);
      setState(() {});

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Photo added to gallery')),
        );
      }
    }
  }

  void _viewPhoto(String photoPath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Image.file(File(photoPath)),
      ),
    );
  }

  Future<void> _makeCall(String phone) async {
    final url = Uri.parse('tel:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _openWhatsApp(String phone) async {
    final url = Uri.parse('https://wa.me/$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
