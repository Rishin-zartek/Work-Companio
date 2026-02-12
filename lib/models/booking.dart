import 'package:isar/isar.dart';
import 'client.dart';

part 'booking.g.dart';

enum EventType { bridal, party, other }

@collection
class Booking {
  Id id = Isar.autoIncrement;
  
  final client = IsarLink<Client>();
  
  @Index()
  late DateTime eventDate;
  
  late DateTime bookingDate;
  
  @enumerated
  late EventType eventType;
  
  bool isSareeDraping = false;
  
  String? lookPreference;
  
  String? location;
  
  String? notes;
  
  double totalQuote = 0.0;
  
  double travelFee = 0.0;
  
  double advanceAmount = 0.0;
  
  bool isBalancePaid = false;
  
  List<String>? specialItems;
  
  List<String>? kitChecklist;
  
  List<String>? checkedItems;
  
  double get balanceDue => (totalQuote + travelFee) - advanceAmount;
  
  double get remainingBalance => isBalancePaid ? 0.0 : balanceDue;
}
