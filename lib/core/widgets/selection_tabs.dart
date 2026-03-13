import 'package:flutter/material.dart';

class SelectionTabs extends StatelessWidget {
  const SelectionTabs({
    super.key,
    required this.tabs,
    required this.onTabSelected,
    required this.selectedIndex,
  });

  final List<String>  tabs;
  final ValueChanged<int> onTabSelected;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    if (tabs.isEmpty) {
      return const SizedBox.shrink();
    }

    return DefaultTabController(
      initialIndex: selectedIndex.clamp(0, tabs.length - 1),
      length: tabs.length,
      child: Container(
        color: Colors.black,
        height: 48,
        child: TabBar(
          isScrollable: true,
          labelColor: Colors.greenAccent[700],
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.greenAccent[700],
          indicatorWeight: 4,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          onTap: (index) {
            if (index != selectedIndex) {
              onTabSelected(index);
            }
          },
          tabs: tabs.map((text) => Tab(text: text)).toList(),
        ),
      ),
    );
  }
}