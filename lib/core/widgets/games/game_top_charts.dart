import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/small_game_cards.dart';

class GameTopCharts extends StatelessWidget{
  GameTopCharts({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SmallGameCards()
    );
  }
}
