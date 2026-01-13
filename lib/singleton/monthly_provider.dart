//Current User
import 'package:flutter/material.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/models/user_result.dart';

class MonthlyProvider extends ChangeNotifier{
  UserMonthly userMonthly;

  void setUserMonthly(UserMonthly userMonthly){
    this.userMonthly = userMonthly;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  UserMonthly getUserMonthly(){
    return userMonthly??UserMonthly();
  }

  //singleton
  static final _currentUser = MonthlyProvider._internal();
  factory MonthlyProvider(){
    return _currentUser;
  }
  MonthlyProvider._internal();
}