import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GameKids extends StatelessWidget{
  GameKids({super.key});

  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
          child: Center(
            child: Text("Kids",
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