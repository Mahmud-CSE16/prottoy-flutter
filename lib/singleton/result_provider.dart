//Current User
import 'package:flutter/material.dart';
import 'package:prottoy/models/user_result.dart';

class ResultProvider extends ChangeNotifier{
  UserResult result;

  void setResult(UserResult result){
    this.result = result;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  UserResult getResult(){
    return result;
  }

  //singleton
  static final _currentUser = ResultProvider._internal();
  factory ResultProvider(){
    return _currentUser;
  }
  ResultProvider._internal();
}