import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppTopCharts extends StatelessWidget{
  AppTopCharts({super.key});
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
          child: Center(
            child: Text("Top Chart",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold
              ),),
          )
      ),
    );
  }
}