import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GamePremium extends StatelessWidget{
  GamePremium({super.key});

  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
          child: Center(
            child: Text("No Premium Yet",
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