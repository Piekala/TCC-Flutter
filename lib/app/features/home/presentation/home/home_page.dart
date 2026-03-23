import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotd/app/features/equipment/presentation/equipment/equipment_page.dart';
import 'package:gotd/app/features/journeys/presentation/journeys/journeys_page.dart';
import 'package:gotd/app/features/missions/presentation/daily/daily_page.dart';
import 'package:gotd/app/features/player/presentation/player_sheet/player_sheet_page.dart';
import 'package:gotd/app/features/ranking/presentation/ranking/ranking_page.dart';

import 'home_controller.dart';

class HomePage extends GetView<HomeController> {
  HomePage({super.key});

  final List<Widget> _pages = [
    const JourneysPage(),
    const DailyPage(),
    const RankingPage(),
    const PlayerSheetPage(),
    const EquipmentPage(),
  ];

  final List<String> _titles = [
    'Jornadas',
    'Diárias',
    'Ranking',
    'Ficha',
    'Equipamento',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Obx(
          () => AppBar(
            title: Text(
              _titles[controller.currentIndex.value],
              style: theme.appBarTheme.titleTextStyle?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.6),
            surfaceTintColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: Obx(
          () => IndexedStack(
            key: ValueKey(controller.currentIndex.value),
            index: controller.currentIndex.value,
            children: _pages,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: colorScheme.surface.withValues(alpha: 0.85),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.4)
                    : Colors.grey.withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: controller.changePage,
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: colorScheme.primary,
              unselectedItemColor:
                  theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.map_outlined),
                  activeIcon: Icon(Icons.map),
                  label: 'Jornadas',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_today_outlined),
                  activeIcon: Icon(Icons.calendar_today),
                  label: 'Diárias',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.leaderboard_outlined),
                  activeIcon: Icon(Icons.leaderboard),
                  label: 'Ranking',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: 'Ficha',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.inventory_2_outlined),
                  label: 'Equipamento',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
