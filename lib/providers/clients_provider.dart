import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';
import '../models/client.dart';
import 'isar_provider.dart';

part 'clients_provider.g.dart';

@riverpod
class ClientsNotifier extends _$ClientsNotifier {
  @override
  Future<List<Client>> build() async {
    final isar = await ref.watch(isarProvider.future);
    return isar.clients.where().findAll();
  }

  Future<void> addClient(Client client) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.clients.put(client);
    });
    ref.invalidateSelf();
  }

  Future<void> updateClient(Client client) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.clients.put(client);
    });
    ref.invalidateSelf();
  }

  Future<void> deleteClient(int id) async {
    final isar = await ref.read(isarProvider.future);
    await isar.writeTxn(() async {
      await isar.clients.delete(id);
    });
    ref.invalidateSelf();
  }

  Future<Client?> getClient(int id) async {
    final isar = await ref.read(isarProvider.future);
    return isar.clients.get(id);
  }

  Future<List<Client>> searchClients(String query) async {
    final isar = await ref.read(isarProvider.future);
    return isar.clients
        .filter()
        .nameContains(query, caseSensitive: false)
        .or()
        .phoneContains(query, caseSensitive: false)
        .findAll();
  }
}
