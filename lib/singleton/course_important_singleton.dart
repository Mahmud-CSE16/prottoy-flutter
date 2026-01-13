//Current User
import 'package:flutter/material.dart';


class CourseIsImportantProvider extends ChangeNotifier{
  bool isImportant;

  CourseIsImportantProvider({@required this.isImportant});

  void toggleImportant(){
    isImportant = !isImportant;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  // //singleton
  // static final _currentBalance = CourseIsImportantProvider._internal();
  // factory CourseIsImportantProvider(){
  //   return _currentBalance;
  // }
  // CourseIsImportantProvider._internal();
}