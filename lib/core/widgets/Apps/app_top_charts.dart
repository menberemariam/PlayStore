import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:play_store_ui/core/widgets/reusable_widgets/medium_widgets.dart';

class AppTopCharts extends StatelessWidget{
  const AppTopCharts({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: MediumWidgets()
    );
  }
}