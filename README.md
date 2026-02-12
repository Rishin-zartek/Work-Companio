# Work-Companio
This is the **Master Blueprint**. 

---

# System Prompt: The "MUA Manager" (Offline-First Flutter App)

## 1. Project Overview

**Name:** MUA Manager (Offline)
**Goal:** A specialized, offline-first mobile application for a freelance Makeup Artist (MUA) to manage their entire business lifecycle—from client inquiries to final payment.
**Core Value:** Eliminates mental load by handling scheduling conflicts, packing checklists, and "cash-basis" financial tracking without requiring an internet connection.
**Platform:** Android & iOS (Mobile Only).
**Constraint:** No Authentication (Login) required. Direct access to data.

## 2. Tech Stack & Architecture (Strict Enforcement)

* **Framework:** Flutter (Latest Stable).
* **Language:** Dart 3.0+ (Use Records, Patterns, and exhaustive switching).
* **State Management:** `flutter_riverpod` (v2+) with `riverpod_annotation`.
* **Database:** `isar` (NoSQL, local, highly performant).
* **Routing:** `go_router` (Type-safe routing).
* **UI Library:** Material 3 (Use `ColorScheme.fromSeed` with a violet/teal seed).
* **Forms:** `flutter_form_builder` (for easy validation).
* **Calendars:** `table_calendar` package.
* **Images:** `image_picker` + `path_provider` (Store file paths in DB, not bytes).

---

## 3. App Structure & Navigation Flow

### Navigation Hierarchy

The app uses a **Bottom Navigation Bar** shell for the top-level screens, ensuring quick access to core features.

1. **Splash Screen** (Auto-redirects to Dashboard)
2. **Main Shell (Bottom Nav):**
* **Tab A: Dashboard (Home)** -> Tapping a date opens *Booking Detail*.
* **Tab B: Clients** -> Tapping a client opens *Client Profile*.
* **Tab C: Finance** -> Monthly breakdown.


3. **Sub-Screens (Pushed on top):**
* **Add/Edit Booking** (The "Calculator" Screen).
* **Booking Detail** (The "Work Mode" with Checklist & Map).
* **Client Profile** (History & Gallery).
* **Add Client** (Simple Form).



---

## 4. Detailed Screen Specifications

### Screen 1: Splash Screen

* **Description:** A minimal branding screen to load the local database.
* **Elements:**
* Center: App Logo or Icon (Use a placeholder Icon like `Icons.brush`).
* Bottom: "Loading your studio..." text or a CircularProgressIndicator.


* **Functionality:**
* On `initState`: Initialize `Isar` database.
* Wait 2 seconds (or until DB is ready).
* Navigate (`context.go`) to `/dashboard`.



### Screen 2: Dashboard (Home Tab)

* **Description:** The command center. Shows availability and immediate tasks.
* **Elements:**
* **Top Bar:** "Good Morning, [Artist]" title.
* **Calendar Widget:** A month-view calendar.
* *Visuals:* Dates with bookings have colored markers (Red = Fully Booked, Yellow = 1 Slot Taken, Green = Open).


* **"Today's Jobs" Section:** A list of cards for bookings happening *today*.
* *Card Details:* Time, Client Name, Location, Status.


* **"Upcoming" Section:** A list of the next 3 confirmed bookings.
* **Floating Action Button (FAB):** "+" Icon.


* **Functionality:**
* **Calendar Tap:** Filters the list below to show bookings for the selected date.
* **Card Tap:** Navigates to *Booking Detail Screen*.
* **FAB Tap:** Navigates to *Add Booking Screen*.



### Screen 3: Add/Edit Booking (The "Calculator" Form)

* **Description:** A data-entry screen designed to stop financial errors.
* **Elements:**
* **Client Field:** Dropdown/Type-ahead to select an existing client OR "Create New" button.
* **Date & Time Picker:** Selects `EventDate` and Start Time.
* **Event Details:**
* `EventType` (Segmented Button: Bridal | Party | Other).
* `SareeDraping` (Switch/Checkbox).
* `LookPreference` (Text Field: e.g., "Natural").
* `Location` (Text Field).


* **The "Money" Section (Critical):**
* Input: `Base Quote` (e.g., 10000).
* Input: `Travel Fee` (e.g., 500).
* Input: `Advance Paid` (e.g., 2000).
* **Visual Output:** A large, read-only Text Widget: **"BALANCE DUE: 8,500"**. (Calculates: `(Quote + Travel) - Advance`).




* **Functionality:**
* **Conflict Check:** On "Save", query DB. If another booking exists within 4 hours of this time, show an Alert Dialog: *"Double Booking Warning! Proceed?"*.
* **Save:** Writes to `Booking` collection. If `Advance Paid` > 0, it records the booking date as the transaction date for that income.



### Screen 4: Booking Detail (The "Work Mode")

* **Description:** The screen the artist uses *during* the job.
* **Elements (Tabbed View):**
* **Tab 1: Info:**
* Big Text: Time & Location.
* Action: "Open in Maps" button (launches Google Maps with location text).
* Client Notes: Displays allergies/skin type.


* **Tab 2: Kit Checklist:**
* List of standard items (Foundation, Brushes, Lights).
* List of `SpecialItems` (e.g., "Extensions").
* Action: Checkboxes that toggle state. "Reset" button to clear checks.


* **Tab 3: Payment:**
* Display: "Total Balance Due: [Amount]".
* Action: Large "Mark as Settled" button.




* **Functionality:**
* **Mark as Settled:** Updates `isBalancePaid` to `true`. This triggers the remaining revenue to be recognized for *this* month.



### Screen 5: Clients (Tab B)

* **Description:** A digital Rolodex of all past and present clients.
* **Elements:**
* **Search Bar:** Filters list by name or phone number.
* **Client List:** Tiles showing Name, Phone, and Last Booking Date.


* **Functionality:**
* **Tap Tile:** Opens *Client Profile Screen*.



### Screen 6: Client Profile (Sub-Screen)

* **Description:** Historical record and gallery for a specific person.
* **Elements:**
* **Header:** Name, Phone (Click to Call), WhatsApp Button.
* **"The Skin Profile":** Read-only box showing Allergies/Notes.
* **Gallery Grid:** Grid of photos (Trial looks, Final looks).
* **FAB (Camera):** Icon to take a photo.


* **Functionality:**
* **Take Photo:** Opens native camera -> Saves image to App Documents Directory -> Saves path to Client's `photoPaths` list in DB.



### Screen 7: Finance (Tab C)

* **Description:** Cash flow tracker based on *actual cash received*.
* **Elements:**
* **Month Selector:** Dropdown (e.g., "February 2024").
* **Summary Card:**
* **Total Income:** Big Green Number.


* **Breakdown List:**
* **"Advances Received":** List of bookings made *in this month* where an advance was paid.
* **"Balances Collected":** List of events *held in this month* where the final balance was settled.




* **Functionality:**
* **Logic:**
* If Booking made in Jan (paid 5k) for a March Wedding -> Jan Finance shows +5k.
* If Wedding happens in March (paid remaining 10k) -> March Finance shows +10k.





---

## 5. Database Schema (Isar)

*Use this exact schema to ensure the logic above works.*

```dart
@collection
class Client {
  Id id = Isar.autoIncrement;
  late String name;
  String? phone;
  String? notes; // Allergies, etc.
  List<String>? photoPaths; // Local file paths
}

@collection
class Booking {
  Id id = Isar.autoIncrement;
  final client = IsarLink<Client>();
  
  late DateTime eventDate; // The work day
  late DateTime bookingDate; // When the booking was made
  
  @enumerated
  late EventType eventType; // Bridal, Party, etc.
  
  bool isSareeDraping = false;
  String? lookPreference;
  String? location;
  
  // Financials
  double totalQuote = 0.0;
  double travelFee = 0.0;
  double advanceAmount = 0.0;
  
  bool isBalancePaid = false; // Settlement status
  
  // Inventory
  List<String>? specialItems; // "Extensions", "Lenses"
}

enum EventType { bridal, party, other }

```


