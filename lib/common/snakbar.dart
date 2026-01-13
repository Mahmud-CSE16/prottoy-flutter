//snack bar
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/main.dart';

showInSnackBar(BuildContext context, String value, Function onRetry,{int durationInSeconds= 2}){
  ScaffoldMessenger.of(context??MyApp.navKey.currentContext).showSnackBar(SnackBar(
    duration: Duration(seconds: durationInSeconds),
    margin: EdgeInsets.symmetric(horizontal: 10.0,vertical: 10.0),
    padding: onRetry==null? EdgeInsets.all(12.0) :EdgeInsets.only(left: 12),
    behavior: SnackBarBehavior.floating,
    content: Text(value,style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.w500),),
    backgroundColor: AppColor.defaultColor,
    action: onRetry==null? null : SnackBarAction(label: 'Retry',textColor: Colors.white60,onPressed: onRetry,),
  ));
}