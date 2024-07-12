import 'package:flutter/material.dart';

Color fromHex(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}

String toHex(Color color) {
  return color.value.toRadixString(16).substring(2);
}

String colorName(Color color){
  if(color == Colors.red){
    return 'Red';
  }else if(color == Colors.blue){
    return 'Blue';
  }else if(color == Colors.green){
    return 'Green';
  }else if(color == Colors.yellow){
    return 'Yellow';
  }else if(color == Colors.purple){
    return 'Purple';
  }else if(color == Colors.orange){
    return 'Orange';
  }else if(color == Colors.pink){
    return 'Pink';
  }else if(color == Colors.brown){
    return 'Brown';
  }else if(color == Colors.grey){
    return 'Grey';
  }else if(color == Colors.black){
    return 'Black';
  }else if(color == Colors.white){
    return 'White';
  }else{
    return 'Custom';
  }
}