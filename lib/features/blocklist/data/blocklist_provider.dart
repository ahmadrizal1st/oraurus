import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/blocked_item.dart';
import '../../../core/services/storage_service.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  throw UnimplementedError(
    'Initialize storageServiceProvider in ProviderScope override',
  );
});

/// Counter that increments on every storage mutation (session log, badge, etc).
/// Providers that depend on storage data can watch this to re-evaluate.
final storageMutationProvider = StateProvider<int>((ref) => 0);

final blockListProvider =
    StateNotifierProvider<BlockListNotifier, List<BlockedItem>>((ref) {
      final storage = ref.watch(storageServiceProvider);
      return BlockListNotifier(storage);
    });

class BlockListNotifier extends StateNotifier<List<BlockedItem>> {
  final StorageService _storage;

  BlockListNotifier(this._storage) : super(_storage.getBlockedItems());

  Future<void> toggleItem(String id) async {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(isEnabled: !item.isEnabled) else item,
    ];
    await _storage.saveBlockedItems(state);
  }

  Future<void> addItem(BlockedItem newItem) async {
    state = [...state, newItem];
    await _storage.saveBlockedItems(state);
  }

  Future<void> removeItem(String id) async {
    state = state.where((item) => item.id != id).toList();
    await _storage.saveBlockedItems(state);
  }
}
