import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/small_game_cards.dart';

class GameCards extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return _largeGameCards();
  }
  Widget _buildLargeGameCard(int index) {
return Column(
  children: [
    SmallGameCards(),
    SizedBox(height: 8),
    SmallGameCards(),
    SizedBox(height: 8),

    SmallGameCards(),
    SizedBox(height: 8),

  ],
) ;
  }
  Widget _largeGameCards() {
    // Horizontal scrollable cards
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: 10,
        itemBuilder: (context, index) {
          return _buildLargeGameCard(index);
        },
      ),
    );
  }

}