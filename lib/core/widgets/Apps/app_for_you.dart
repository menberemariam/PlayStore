import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/most_large_games.dart';

class AppForYou extends StatelessWidget{
  AppForYou({super.key});
  Widget build(BuildContext context){
    return Scaffold(
      body:
            MostLargeGames()
    );
  }
}