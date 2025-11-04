  import 'package:flutter/material.dart';

String codeCalc(List<TextEditingController> textEditingControllerList){
    String code = '';
    for(var controller in textEditingControllerList){
      code += controller.text;
    }
    return code ; 
  }