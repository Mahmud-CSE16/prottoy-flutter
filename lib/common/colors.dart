import 'package:flutter/material.dart';

class AppColor{
  static Color defaultColor = Color(0xFF075E54);
  static Color defaultColorLight = Color(0xFF7DD1C5);
  static Color examScreenColor =  Color(0xFF1985DD);
  static Color blue =  Color(0xFF1985DD);
  static Color red = Color(0xFFFA0B00);
  static Color redLight  =  Color(0xFFEF8975);
  static Color green = Color(0xFF119543);
  static Color greenLight = Color(0xFF4DD37E);

  static Color getColor(String name) {
    switch (name) {
      case "default" :{
        return Color(0xFF075E54);
      }
      case "Question Bank" : {
        return  Color(0xFFCA5450);
      }
      case "physics" :
      case "Physics-I" :
      case "Physics-II" : {
        return  Color(0xFFe36f6f);

      }
      case "chemistry" :
      case "Chemistry-I" :
      case "Chemistry-II" : {
        return Color(0xFF0F5893);
      }
      case "math" :
      case "Math-I" :
      case "Math-II" : {
        return Color(0xFF1A399F);
      }
      case "biology" :
      case "Biology-I" :
      case "Biology-II" : {
        return Color(0xFF0D9F9F);
      }
      case "english" :
      case "English" : {
        return Color(0xFF6868E3);
      }
      case "ict" :
      case "ICT" : {
        return Color(0xFFED8F03);
      }
      case "gk" :
      case "GK" :{
        return Color(0xFF6868E3);
      }
      default:{
        return Color(0xFF075E54);
      }
    }
  }


  static Color getColorLight(String name) {
    switch (name) {
      case "default" :{
        return Color(0xFF075E54);
      }
      case "Question Bank" : {
        return  Color(0xFFe36f6f);
      }
      case "Physics" :
      case "Physics-I" :
      case "Physics-II" : {
        return Color(0xFFe36f6f);

      }
      case "Chemistry" :
      case "Chemistry-I" :
      case "Chemistry-II" : {
        return Color(0xFF8AD5C9);
      }
      case "Math" :
      case "Math-I" :
      case "Math-II" : {
        return Color(0xFF47B6DB);
      }
      case "Biology" :
      case "Biology-I" :
      case "Biology-II" : {
        return Color(0xFF88DDDD);
      }
      case "english" :
      case "English" : {
        return Color(0xFFD7D7FC);
      }
      case "ict" :
      case "ICT" : {
        return Color(0xFFFDB65E);
      }
      case "gk" :
      case "GK" :{
        return Color(0xFFD7D7FC);
      }
      default:{
        return Color(0xFF075E54);
      }
    }
  }

}




class AppGradient{
  static LinearGradient getColorGradient(String name){

    switch(name){
      case "default" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF75CBBF),
              Color(0xFF075E54),
            ]);
      }
      case "red":{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFEF8975),
              Color(0xFFFA0B00),
            ]);
      }
      case "green":{
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFBEE8CE),
              Color(0xFF4DD37E),
              Color(0xFF51AA73),
            ]);
      }
      case "blue":{
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF91C3F8),
              Color(0xFF64AFFF),
              Color(0xFF1974D6),
            ]);
      }
      case "exam" :
      case "Exam" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFAED6F7),
              Color(0xFF459ECE),
              Color(0xFF1985DD),
            ]);
      }
      case "questionBank" :
      case "Question Bank" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEF8975),
              Color(0xFFC11A3B),
            ]);
      }
      case "PH01":
      case "PH02":
      case "Physics" :
      case "Physics-I" :
      case "Physics-II" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFfac7a7),
              Color(0xFFe36f6f),
            ]);
      }
      case "CH01":
      case "CH02":
      case "Chemistry" :
      case "Chemistry-I" :
      case "Chemistry-II" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF8AD5C9),
              Color(0xFF0F5893),
            ]);
      }
      case "MT01" :
      case "MT02" :
      case "Math" :
      case "Higher Math" :
      case "General Math" :
      case "Math-I" :
      case "Math-II" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF47B6DB),
              Color(0xFF1A399F),
            ]);
      }
      case "BIO01" :
      case "BIO02" :
      case "Biology" :
      case "Biology-I" :
      case "Biology-II" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF88DDDD),
              Color(0xFF0D9F9F),
            ]);
      }
      case "english" :
      case "English" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFD7D7FC),
              Color(0xFF6868E3),
            ]);
      }
      case "ict" :
      case "ICT" : {
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFffd9ab),
              Color(0xFFe39b32),
            ]);
      }
      case "gk" :
      case "GK" :{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFD7D7FC),
              Color(0xFF6868E3),
            ]);
      }
      case "ssc" :
      case "SSC" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF70D6EA),
              Color(0xFF0999BB),
            ]);
      }
      case "hsc" :
      case "HSC" :{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF75CBBF),
              Color(0xFF075E54),
            ]);
      }
      case "varsity" :
      case "Varsity" :{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF47B6DB),
              Color(0xFF1A399F),
            ]);
      }
      case "engineering" :
      case "Engineering" :{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFEF8975),
              Color(0xFFC11A3B),
            ]);
      }
      case "medical" :
      case "Medical" :{
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF4DD37E),
              Color(0xFF119543),
            ]);
      }
      default: {
        //default
        return const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF75CBBF),
              Color(0xFF075E54),
            ]);
      }
    }

  }
}


class AppGradientTransparent{
  static LinearGradient getColorGradient(String name){

    switch(name){
      case "default" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF75CBBF).withOpacity(.6),
              Color(0xFF075E54).withOpacity(.6),
            ]);
      }
      case "red":{
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFEF8975).withOpacity(.6),
              Color(0xFFC11A3B).withOpacity(.6),
              Color(0xFFFA0B00).withOpacity(.6),
            ]);
      }
      case "green":{
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFBEE8CE).withOpacity(.6),
              Color(0xFF51AA73).withOpacity(.6),
              Color(0xFF51AA73).withOpacity(.6),
            ]);
      }
      case "exam" :
      case "Exam" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFAED6F7).withOpacity(.6),
              Color(0xFF459ECE).withOpacity(.6),
              Color(0xFF1985DD).withOpacity(.6),
            ]);
      }
      case "questionBank" :
      case "Question Bank" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEF8975).withOpacity(.6),
              Color(0xFFC11A3B).withOpacity(.6),
            ]);
      }
      case "Physics" :
      case "Physics-I" :
      case "Physics-II" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFfac7a7).withOpacity(.6),
              Color(0xFFe36f6f).withOpacity(.6),
            ]);
      }
      case "Chemistry" :
      case "Chemistry-I" :
      case "Chemistry-II" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF8AD5C9).withOpacity(.6),
              Color(0xFF0F5893).withOpacity(.6),
            ]);
      }
      case "Math" :
      case "Higher Math" :
      case "General Math" :
      case "Math-I" :
      case "Math-II" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF47B6DB).withOpacity(.6),
              Color(0xFF1A399F).withOpacity(.6),
            ]);
      }
      case "Biology" :
      case "Biology-I" :
      case "Biology-II" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF88DDDD).withOpacity(.6),
              Color(0xFF0D9F9F).withOpacity(.6),
            ]);
      }
      case "english" :
      case "English" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFD7D7FC).withOpacity(.6),
              Color(0xFF6868E3).withOpacity(.6),
            ]);
      }
      case "ict" :
      case "ICT" : {
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFffd9ab).withOpacity(.6),
              Color(0xFFe39b32).withOpacity(.6),
            ]);
      }
      case "gk" :
      case "GK" :{
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFFD7D7FC).withOpacity(.6),
              Color(0xFF6868E3).withOpacity(.6),
            ]);
      }
      default: {
        //default
        return LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:  [
              Color(0xFF75CBBF).withOpacity(.6),
              Color(0xFF075E54).withOpacity(.6),
            ]);
      }
    }

  }
}