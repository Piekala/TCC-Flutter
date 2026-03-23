import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/core/controllers/auth_controller.dart';
import 'package:gotd/app/data/models/item_model.dart';
import 'package:gotd/app/data/models/player_stats_model.dart';
import 'package:gotd/app/data/services/firestore_service.dart';
import 'package:gotd/app/data/services/player_service.dart';
import 'package:gotd/app/global/widgets/popups/item_details_popup.dart';

class EquipmentController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();
  final FirestoreService _firestore = Get.find<FirestoreService>();
  final PlayerService _playerService = Get.find<PlayerService>();

  String get userId => _authController.currentUser.value?.uid ?? '';

  final isLoading = true.obs;
  final searchQuery = ''.obs;
  final selectedSlotFilter = ''.obs;
  final backpackItems = <ItemModel>[].obs;
  final filteredBackpackItems = <ItemModel>[].obs;
  final playerStats = Rxn<PlayerStatsModel>();
  final equippedItemsMap = <String, ItemModel>{}.obs;

  final searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId.isEmpty) {
      isLoading(false);
      return;
    }

    playerStats.bindStream(_firestore.streamPlayerStats(userId));
    fetchBackpackItems();

    ever(playerStats, _updateEquippedMap);
    everAll(
      [backpackItems, searchQuery, selectedSlotFilter],
      (_) => _filterBackpack(),
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchBackpackItems() async {
    if (userId.isEmpty) {
      isLoading(false);
      backpackItems.clear();
      filteredBackpackItems.clear();
      return;
    }

    isLoading(true);
    final allItems = await _playerService.getPlayerItems(userId);
    _updateBackpack(allItems, playerStats.value?.equippedItems);
    isLoading(false);
  }

  Future<void> _updateEquippedMap(PlayerStatsModel? stats) async {
    if (stats == null || userId.isEmpty) {
      return;
    }

    isLoading(true);
    final allItems = await _playerService.getPlayerItems(userId);
    final nextEquippedItems = <String, ItemModel>{};

    for (final entry in stats.equippedItems.entries) {
      try {
        nextEquippedItems[entry.key] =
            allItems.firstWhere((candidate) => candidate.id == entry.value);
      } catch (_) {
        final directItem = await _playerService.getItemById(userId, entry.value);
        if (directItem != null) {
          nextEquippedItems[entry.key] = directItem;
        }
      }
    }

    equippedItemsMap.value = nextEquippedItems;
    _updateBackpack(allItems, stats.equippedItems);
    isLoading(false);
  }

  void _updateBackpack(List<ItemModel> allItems, Map<String, String>? equipped) {
    if (equipped == null) {
      backpackItems.value = allItems;
      return;
    }

    final equippedIds = equipped.values.toSet();
    backpackItems.value =
        allItems.where((item) => !equippedIds.contains(item.id)).toList();
  }

  void _filterBackpack() {
    var items = List<ItemModel>.from(backpackItems);

    if (selectedSlotFilter.value.isNotEmpty) {
      items = items.where((item) => item.slot == selectedSlotFilter.value).toList();
    }

    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      items = items.where((item) {
        return item.nome.toLowerCase().contains(query) ||
            item.descricao.toLowerCase().contains(query);
      }).toList();
    }

    filteredBackpackItems.value = items;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void updateSlotFilter(String? slot) {
    selectedSlotFilter.value =
        selectedSlotFilter.value == slot ? '' : (slot ?? '');
  }

  Future<void> equipItem(ItemModel item) async {
    if (userId.isEmpty) {
      return;
    }

    Get.back();
    await _playerService.equipItem(userId, item, playerStats.value);
  }

  Future<void> unequipItem(String slot) async {
    if (userId.isEmpty) {
      return;
    }

    Get.back();
    await _playerService.unequipItem(userId, slot, playerStats.value);
  }

  void showItemDetails(ItemModel item, {bool isEquipped = false}) {
    Get.dialog(
      ItemDetailsPopup(
        item: item,
        isEquipped: isEquipped,
        onEquip: item.slot == null ? null : () => equipItem(item),
        onUnequip: item.slot == null ? null : () => unequipItem(item.slot!),
      ),
    );
  }
}
