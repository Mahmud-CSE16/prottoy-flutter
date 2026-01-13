//Current User
import 'package:flutter/material.dart';
import 'package:prottoy/models/balance.dart';


class BalanceProvider extends ChangeNotifier{
  Balance _balance;

  void setBalance(Balance balance){
    _balance = balance;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  Balance getBalance(){
    return _balance??Balance(amount: 0);
  }

  //singleton
  static final _currentBalance = BalanceProvider._internal();
  factory BalanceProvider(){
    return _currentBalance;
  }
  BalanceProvider._internal();
}