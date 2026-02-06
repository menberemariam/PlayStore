import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GameEditorChoice extends StatelessWidget{
  GameEditorChoice({super.key});

  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
          child: Center(
            child: Text("Editor's Choice",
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