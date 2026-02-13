import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/client.dart';
import '../models/booking.dart';

part 'isar_provider.g.dart';

@riverpod
Future<Isar> isar(IsarRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  
  final isar = await Isar.open(
    [ClientSchema, BookingSchema],
    directory: dir.path,
  );
  
  ref.onDispose(() => isar.close());
  
  return isar;
}
