import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});
  static final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);
  static final List<Widget> _pages = [
    const Center(child: Text("GAmes Page")),
    const Center(child: Text("Apps Page")),
    const Center(child: Text("Search Page")),
  ];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (context, value, child) {
          return _pages[value]; // Show page based on current index
        },
      ),
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (context, value, child) {
          return BottomNavigationBar(
            currentIndex: value,
            onTap: (index) {
              _currentIndex.value = index; // Update index
            },
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.gas_meter_sharp), label: "Games"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.apps_sharp), label: "Apps"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.search), label: "Search"),
            ],
          );
        },
      ),

    );
  }
}