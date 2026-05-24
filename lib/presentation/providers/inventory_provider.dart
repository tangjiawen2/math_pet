import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/data/models/inventory/item.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:math_pet/presentation/providers/pet_provider.dart';

class InventoryNotifier extends StateNotifier<List<InventoryItem>> {
  final Ref ref;

  InventoryNotifier(this.ref) : super([]) {
    loadInventory();
  }

  Future<void> loadInventory() async {
    final box = StorageService.inventoryBox;
    state = box.values.toList();
  }

  Future<bool> buyItem(String itemId) async {
    final item = ItemData.getById(itemId);
    if (item == null) return false;

    final user = ref.read(userProvider).value;
    if (user == null || user.coins < item.buyPrice) return false;

    // Deduct coins
    await ref.read(userProvider.notifier).deductCoins(item.buyPrice);

    // Add to inventory
    final existingIndex = state.indexWhere((i) => i.itemId == itemId);
    if (existingIndex != -1) {
      state[existingIndex].quantity++;
      await StorageService.inventoryBox.put(
        state[existingIndex].itemId,
        state[existingIndex],
      );
    } else {
      final inventoryItem = InventoryItem(itemId: itemId);
      await StorageService.inventoryBox.put(itemId, inventoryItem);
      state = [...state, inventoryItem];
    }

    return true;
  }

  Future<bool> useItem(String itemId) async {
    final item = ItemData.getById(itemId);
    if (item == null) return false;

    final existingIndex = state.indexWhere((i) => i.itemId == itemId);
    if (existingIndex == -1 || state[existingIndex].quantity <= 0) return false;

    // Apply item effects
    final pet = ref.read(petProvider.notifier).getCurrentPet();
    if (pet == null) return false;

    if (item.effects.containsKey('hunger')) {
      await ref.read(petProvider.notifier).feedPet(
            pet.id,
            item.effects['hunger'] as int,
          );
    }
    if (item.effects.containsKey('cleanliness')) {
      await ref.read(petProvider.notifier).cleanPet(
            pet.id,
            item.effects['cleanliness'] as int,
          );
    }
    if (item.effects.containsKey('happiness')) {
      await ref.read(petProvider.notifier).playWithPet(
            pet.id,
            item.effects['happiness'] as int,
          );
    }
    if (item.effects.containsKey('health')) {
      // Update pet health directly
      final currentPet = ref.read(petProvider.notifier).getCurrentPet();
      if (currentPet != null) {
        final newHealth = (currentPet.state.health +
                item.effects['health'] as double)
            .clamp(0.0, 100.0);
        await ref.read(petProvider.notifier).updatePet(
              currentPet.copyWith(
                state: currentPet.state.copyWith(health: newHealth),
              ),
            );
      }
    }

    // Decrease quantity
    state[existingIndex].quantity--;
    if (state[existingIndex].quantity <= 0) {
      await StorageService.inventoryBox.delete(itemId);
      state = state.where((i) => i.itemId != itemId).toList();
    } else {
      await StorageService.inventoryBox.put(
        state[existingIndex].itemId,
        state[existingIndex],
      );
    }

    return true;
  }

  int getItemQuantity(String itemId) {
    final item = state.where((i) => i.itemId == itemId).firstOrNull;
    return item?.quantity ?? 0;
  }
}

final inventoryProvider =
    StateNotifierProvider<InventoryNotifier, List<InventoryItem>>((ref) {
  return InventoryNotifier(ref);
});

final itemListProvider = Provider<List<Item>>((ref) {
  return ItemData.allItems;
});
