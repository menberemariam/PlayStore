import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../core/widgets/Apps/app_categories.dart';
import '../../core/widgets/Apps/app_for_you.dart';
import '../../core/widgets/Apps/app_kids.dart';
import '../../core/widgets/Apps/app_top_charts.dart';
import '../../core/widgets/games/game_categories.dart';
import '../../core/widgets/games/game_for_you.dart';
import '../../core/widgets/constants_widgets/top_bar.dart';
import '../../core/widgets/games/game_premium.dart';
import '../../core/widgets/games/game_top_charts.dart';
import '../../core/widgets/selection_tabs.dart';
import '../../core/widgets/constants_widgets/bottom_bar.dart';
import '../../core/widgets/games/game_editor_choice.dart';
import '../../core/widgets/games/game_kids.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      appBar: const TopBar(),
      body: Column(
        children: [
          Obx(() {
            final currentTabs = _getCurrentTabs(controller);
            final currentTabIndex = _getCurrentTabIndex(controller);

            // Create a unique key for SelectionTabs based on bottom tab
            final selectionTabsKey = ValueKey<int>(controller.bottomIndex.value);

            return SelectionTabs(
              key: selectionTabsKey, // Force rebuild when bottom tab changes
              tabs: currentTabs,
              selectedIndex: currentTabIndex,
              onTabSelected: (i) {
                if (controller.bottomIndex.value == 0) {
                  controller.changeGamesSubTab(i);
                } else if (controller.bottomIndex.value == 1) {
                  controller.changeAppsSubTab(i);
                }
              },
            );
          }),

          // Main content area with pull-to-refresh
          Expanded(
            child: Obx(() => _buildContent(controller)),
          ),
        ],
      ),
      bottomNavigationBar: Obx(
            () => BottomBar(
          currentIndex: controller.bottomIndex.value,
          onTap: controller.changeBottomIndex,
        ),
      ),
    );
  }

  List<String> _getCurrentTabs(HomeController c) {
    switch (c.bottomIndex.value) {
      case 0:
        return c.gamesTabs;
      case 1:
        return c.appsTabs;
      case 2:
      default:
        return c.searchTabs;
    }
  }

  int _getCurrentTabIndex(HomeController c) {
    switch (c.bottomIndex.value) {
      case 0:
        return c.gamesTabIndex.value;
      case 1:
        return c.appsTabIndex.value;
      case 2:
      default:
        return 0;
    }
  }

  Widget _buildContent(HomeController c) {
    if (c.bottomIndex.value == 2) {
      return const Center(
        child: Text(
          'Search screen\n(with search bar and suggestions)',
          style: TextStyle(fontSize: 24, color: Colors.white70),
          textAlign: TextAlign.center,
        ),
      );
    }

    final isGames = c.bottomIndex.value == 0;
    final tabIndex = isGames ? c.gamesTabIndex.value : c.appsTabIndex.value;
    final tabsList = isGames ? c.gamesTabs : c.appsTabs;

    if (tabIndex < 0 || tabIndex >= tabsList.length) {
      return const Center(child: Text("Invalid tab index"));
    }

    // Decide if pull-to-refresh should be enabled for this sub-tab
    final enableRefresh = tabIndex <= 5;

    final content = isGames
        ? _buildGamesContent(tabIndex)
        : _buildAppsContent(tabIndex);

    return enableRefresh
        ? RefreshIndicator(
      onRefresh: () async {
        if (isGames) {
          await c.refreshGamesCurrentSubTab();
        } else {
          await c.refreshAppsCurrentSubTab();
        }
      },
      child: content,
    )
        : content;
  }

  Widget _buildGamesContent(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return const GameForYou();
      case 1:
        return GameTopCharts();
      case 2:
        return GameKids();
      case 3:
        return GameCategories();
      case 4:
        return GameEditorChoice();
      case 5:
        return GamePremium();
      default:
        return const Center(child: Text("Coming soon"));
    }
  }

  Widget _buildAppsContent(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return AppForYou();
      case 1:
        return AppTopCharts();
      case 2:
        return AppKids();
      case 3:
        return AppCategories();
      default:
        return const Center(child: Text("Coming soon"));
    }
  }
}