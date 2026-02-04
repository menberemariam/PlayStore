// selection_tabs.dart
import 'package:flutter/material.dart';

class SelectionTabs extends StatelessWidget {
  const SelectionTabs({super.key});

  static const List<String> _tabs = [
    'For you',
    'Top charts',
    'Kids',
    'Categories',
    "Editor's Choice",
    'Premium',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      height: 48,
      child: TabBar(
        isScrollable: true,
        labelColor: Colors.greenAccent[700],
        unselectedLabelColor: Colors.white70,
        indicatorColor: Colors.greenAccent[700],
        indicatorWeight: 4,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold),
        tabs: _tabs.map((text) => Tab(text: text)).toList(),
      ),
    );
  }
}