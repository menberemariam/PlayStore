import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppCategories extends StatelessWidget{
  AppCategories({super.key});
  Widget build(BuildContext context){
    return Scaffold(
      body: Container(
          child: Center(
            child: Text("Categories",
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