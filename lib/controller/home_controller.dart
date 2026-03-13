import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
  final bottomIndex = 0.obs;

  final gamesTabIndex = 0.obs;
  final appsTabIndex = 0.obs;

  final gamesTabs = <String>[
    'For you',
    'Top charts',
    'Kids',
    'Categories',
    'Editor\'s Choice',
    'Premium',
  ].obs;

  final appsTabs = <String>[
    'For you',
    'Top charts',
    'Kids',
    'Categories',
  ].obs;

  final searchTabs = <String>[].obs;

  // Refresh logic
  final _lastGamesRefresh = Rx<DateTime?>(null);
  final _lastAppsRefresh = Rx<DateTime?>(null);

  static const _refreshCooldown = Duration(seconds: 40);

  @override
  void onInit() {
    super.onInit();
    // Initial load when app starts
    refreshGamesCurrentSubTab();
  }

  void changeBottomIndex(int index) {
    final oldIndex = bottomIndex.value;

    if (index == oldIndex) {
      if (index == 0) {
        refreshGamesCurrentSubTab();
      } else if (index == 1) {
        refreshAppsCurrentSubTab();
      }
      return;
    }

    //when user switch the bottom index from one into another
    bottomIndex.value = index;

    // Reset to first sub-tab when switching between Games and Apps
    if (index == 0) {
      gamesTabIndex.value = 0;
      refreshGamesCurrentSubTab();
    } else if (index == 1) {
      appsTabIndex.value = 0;
      refreshAppsCurrentSubTab();
    }
  }

  // Refresh current sub-tab for games with cooldown
  Future<void> refreshGamesCurrentSubTab({bool force = false}) async {
    final now = DateTime.now();
    final last = _lastGamesRefresh.value;

    if (!force && last != null && now.difference(last) < _refreshCooldown) {
      print("Games refresh skipped (cooldown)");
      return;
    }

    _lastGamesRefresh.value = now;

    print("Refreshing Games Tab: ${gamesTabs[gamesTabIndex.value]}");

    // Simulate API call delay
    await Future.delayed(Duration(milliseconds: 500));

    // Update UI by forcing rebuild
    update();
  }

  // Refresh current sub-tab for apps with cooldown
  Future<void> refreshAppsCurrentSubTab({bool force = false}) async {
    final now = DateTime.now();
    final last = _lastAppsRefresh.value;

    if (!force && last != null && now.difference(last) < _refreshCooldown) {
      print("Apps refresh skipped (cooldown)");
      return;
    }

    _lastAppsRefresh.value = now;

    print("Refreshing Apps Tab: ${appsTabs[appsTabIndex.value]}");

    await Future.delayed(Duration(milliseconds: 500));

    update();
  }

  // Change games sub-tab with refresh
  void changeGamesSubTab(int index) {
    if (gamesTabIndex.value == index) {
      refreshGamesCurrentSubTab();
    } else {
      gamesTabIndex.value = index;
      refreshGamesCurrentSubTab();
    }
  }

  // Change apps sub-tab with refresh
  void changeAppsSubTab(int index) {
    if (appsTabIndex.value == index) {
      refreshAppsCurrentSubTab();
    } else {
      appsTabIndex.value = index;
      refreshAppsCurrentSubTab();
    }
  }
}