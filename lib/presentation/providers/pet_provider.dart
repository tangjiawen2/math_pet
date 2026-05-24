import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/data/models/pet/pet.dart';
import 'package:math_pet/data/services/storage_service.dart';
import 'package:math_pet/presentation/providers/user_provider.dart';
import 'package:uuid/uuid.dart';

class PetNotifier extends StateNotifier<AsyncValue<List<Pet>>> {
  final Ref ref;

  PetNotifier(this.ref) : super(const AsyncValue.loading()) {
    loadPets();
  }

  Future<void> loadPets() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final box = StorageService.petBox;
      return box.values.toList();
    });
  }

  Future<Pet> createPet({
    required String name,
    required PetType type,
  }) async {
    final pet = Pet(
      id: const Uuid().v4(),
      name: name,
      type: type,
      state: PetState(),
      createdAt: DateTime.now(),
    );

    final box = StorageService.petBox;
    await box.put(pet.id, pet);

    state = AsyncValue.data([...?state.value, pet]);

    // Set as current pet if user has none
    final user = ref.read(userProvider).value;
    if (user?.currentPetId == null) {
      await ref.read(userProvider.notifier).setCurrentPet(pet.id);
    }

    return pet;
  }

  Future<void> updatePet(Pet pet) async {
    final box = StorageService.petBox;
    await box.put(pet.id, pet);

    final pets = state.value ?? [];
    final index = pets.indexWhere((p) => p.id == pet.id);
    if (index != -1) {
      pets[index] = pet;
      state = AsyncValue.data(List.from(pets));
    }
  }

  Future<void> feedPet(String petId, int hungerRestore) async {
    final pet = getCurrentPet();
    if (pet == null || pet.id != petId) return;

    final newHunger = (pet.state.hunger + hungerRestore).clamp(0.0, 100.0);
    final newState = pet.state.copyWith(hunger: newHunger);

    final updatedPet = pet.copyWith(
      state: newState,
      lastFedAt: DateTime.now(),
    );
    await updatePet(updatedPet);
  }

  Future<void> cleanPet(String petId, int cleanlinessRestore) async {
    final pet = getCurrentPet();
    if (pet == null || pet.id != petId) return;

    final newCleanliness =
        (pet.state.cleanliness + cleanlinessRestore).clamp(0.0, 100.0);
    final newState = pet.state.copyWith(cleanliness: newCleanliness);

    final updatedPet = pet.copyWith(
      state: newState,
      lastCleanedAt: DateTime.now(),
    );
    await updatePet(updatedPet);
  }

  Future<void> playWithPet(String petId, int happinessRestore) async {
    final pet = getCurrentPet();
    if (pet == null || pet.id != petId) return;

    final newHappiness =
        (pet.state.happiness + happinessRestore).clamp(0.0, 100.0);
    final newState = pet.state.copyWith(happiness: newHappiness);

    final updatedPet = pet.copyWith(
      state: newState,
      lastPlayedAt: DateTime.now(),
    );
    await updatePet(updatedPet);
  }

  Future<void> addExperience(int exp) async {
    final pet = getCurrentPet();
    if (pet == null) return;

    int newExp = pet.experience + exp;
    int newLevel = pet.level;

    while (newExp >= pet.experienceToNextLevel) {
      newExp -= pet.experienceToNextLevel;
      newLevel++;
    }

    final updatedPet = pet.copyWith(
      experience: newExp,
      level: newLevel,
    );
    await updatePet(updatedPet);
  }

  Pet? getCurrentPet() {
    final user = ref.read(userProvider).value;
    if (user?.currentPetId == null) return null;

    final pets = state.value ?? [];
    try {
      return pets.firstWhere((p) => p.id == user!.currentPetId);
    } catch (e) {
      return pets.isNotEmpty ? pets.first : null;
    }
  }

  void decayStats() {
    final pets = state.value ?? [];
    for (var pet in pets) {
      final now = DateTime.now();
      final lastUpdate = pet.lastFedAt ?? pet.createdAt;
      final hoursSinceUpdate = now.difference(lastUpdate).inHours;

      if (hoursSinceUpdate > 0) {
        final newHunger =
            (pet.state.hunger - hoursSinceUpdate * 2).clamp(0.0, 100.0);
        final newCleanliness =
            (pet.state.cleanliness - hoursSinceUpdate * 0.25).clamp(0.0, 100.0);
        final newHappiness =
            (pet.state.happiness - hoursSinceUpdate * 0.5).clamp(0.0, 100.0);

        double newHealth = pet.state.health;
        if (newHunger < 20 || newCleanliness < 20) {
          newHealth = (newHealth - hoursSinceUpdate * 0.5).clamp(0.0, 100.0);
        }

        final newState = PetState(
          hunger: newHunger,
          cleanliness: newCleanliness,
          happiness: newHappiness,
          health: newHealth,
        );

        updatePet(pet.copyWith(state: newState));
      }
    }
  }
}

final petProvider =
    StateNotifierProvider<PetNotifier, AsyncValue<List<Pet>>>((ref) {
  return PetNotifier(ref);
});

final currentPetProvider = Provider<Pet?>((ref) {
  return ref.read(petProvider.notifier).getCurrentPet();
});
