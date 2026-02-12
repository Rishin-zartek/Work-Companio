# MUA Manager - Offline-First Business Management App

A specialized, offline-first mobile application for freelance Makeup Artists (MUA) to manage their entire business lifecycle—from client inquiries to final payment.

## Features

### 📅 Dashboard
- **Calendar View**: Month-view calendar with color-coded booking indicators
  - 🔴 Red: Fully booked (2+ bookings)
  - 🟡 Yellow: 1 slot taken
  - 🟢 Green: Available
- **Today's Jobs**: Quick view of bookings for the current day
- **Upcoming Bookings**: Next 3 confirmed bookings
- **Quick Add**: FAB button to create new bookings

### 💼 Booking Management
- **Smart Booking Form**: Calculator-style form with real-time balance calculation
- **Conflict Detection**: Automatic 4-hour window conflict checking
- **Event Types**: Bridal, Party, Other
- **Financial Tracking**: Base quote, travel fee, advance, and balance due
- **Work Mode**: Tabbed interface for job execution
  - Info Tab: Time, location, client notes, Google Maps integration
  - Checklist Tab: Customizable kit checklist with reset functionality
  - Payment Tab: Payment summary and settlement tracking

### 👥 Client Management
- **Client Directory**: Searchable list of all clients
- **Client Profiles**: Detailed view with:
  - Contact information (Call & WhatsApp integration)
  - Skin profile and notes
  - Booking history
  - Photo gallery
- **Image Capture**: Built-in camera integration for look documentation

### 💰 Finance Tracking
- **Monthly Breakdown**: Navigate through months to view financial data
- **Revenue Calculation**: 
  - Advances received (recorded on booking date)
  - Balances collected (recorded on event date)
- **Visual Summary**: Total income with breakdown by category
- **Transaction Lists**: Detailed view of all advances and balances

## Tech Stack

- **Framework**: Flutter (Latest Stable)
- **Language**: Dart 3.11+
- **State Management**: flutter_riverpod (v2.6.1) with riverpod_annotation
- **Database**: Isar (v3.1.0) - NoSQL, local, highly performant
- **Routing**: go_router (v14.6.2) - Type-safe routing with bottom navigation
- **UI**: Material 3 with ColorScheme.fromSeed (Deep Purple theme)
- **Forms**: flutter_form_builder (v9.7.0)
- **Calendar**: table_calendar (v3.1.3)
- **Images**: image_picker (v1.2.1) + path_provider (v2.1.5)

## Architecture

### Database Schema

**Client Collection:**
- id (auto-increment)
- name (required)
- phone (optional)
- notes (allergies, skin type, etc.)
- photoPaths (list of local file paths)
- lastBookingDate (indexed)

**Booking Collection:**
- id (auto-increment)
- client (IsarLink to Client)
- eventDate (indexed - the work day)
- bookingDate (when booking was made)
- eventType (enum: bridal, party, other)
- isSareeDraping (boolean)
- lookPreference (string)
- location (string)
- notes (string)
- totalQuote (double)
- travelFee (double)
- advanceAmount (double)
- isBalancePaid (boolean)
- kitChecklist (list of items)
- checkedItems (list of checked items)

### Navigation Structure

```
Splash Screen
    ↓
Main Shell (Bottom Navigation)
    ├── Dashboard Tab
    │   ├── Add Booking Screen
    │   └── Booking Detail Screen
    ├── Clients Tab
    │   └── Client Profile Screen
    └── Finance Tab
```

## Getting Started

### Prerequisites

- Flutter SDK (3.41.0 or later)
- Dart SDK (3.11.0 or later)
- Android Studio / Xcode for platform-specific builds

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Rishin-zartek/Work-Companio.git
cd Work-Companio
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run code generation:
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

### Building APK

```bash
flutter clean
flutter pub get
flutter build apk --release
```

The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

## Key Features Implementation

### Conflict Detection
The app automatically checks for booking conflicts within a 4-hour window. When creating a new booking, if another booking exists within 4 hours, a warning dialog appears allowing the user to proceed or cancel.

### Financial Tracking Logic
- **Advance Payment**: Recorded on the booking date
- **Balance Payment**: Recorded on the event date when marked as settled
- **Monthly Revenue**: Sum of advances received + balances collected in that month

### Offline-First Design
All data is stored locally using Isar database. No internet connection required for core functionality. The app works completely offline.

### Calendar Markers
- Queries bookings for each day
- Red marker: 2+ bookings (fully booked)
- Yellow marker: 1 booking
- Green marker: 0 bookings (available)

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Isar database models
│   ├── client.dart
│   └── booking.dart
├── providers/                # Riverpod state management
│   ├── isar_provider.dart
│   ├── clients_provider.dart
│   └── bookings_provider.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── main_shell.dart
│   ├── dashboard_screen.dart
│   ├── add_booking_screen.dart
│   ├── booking_detail_screen.dart
│   ├── clients_screen.dart
│   ├── client_profile_screen.dart
│   └── finance_screen.dart
└── utils/                    # Utilities
    └── router.dart           # go_router configuration
```

## Currency

All amounts are in INR (₹)

## License

This project is private and proprietary.

## Author

Developed for Rishin-zartek

## Version

1.0.0+1