import 'package:isar/isar.dart';

part 'client.g.dart';

@collection
class Client {
  Id id = Isar.autoIncrement;
  
  late String name;
  
  String? phone;
  
  String? notes;
  
  List<String>? photoPaths;
  
  @Index()
  DateTime? lastBookingDate;
}
