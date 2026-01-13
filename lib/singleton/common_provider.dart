//Current User
import 'package:flutter/material.dart';
import 'package:prottoy/models/app_settings.dart';

class CommonProvider extends ChangeNotifier{
  AppSettings appSettings;
  String selectedLevel = "HSC";

  void setSelectedLevel(String selectedLevel){
    this.selectedLevel = selectedLevel;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  void setAppSettings(AppSettings appSettings){
    this.appSettings = appSettings;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  AppSettings getAppSettings(){
    return appSettings??AppSettings();
  }

  //singleton
  static final _currentProvider = CommonProvider._internal();
  factory CommonProvider(){
    return _currentProvider;
  }
  CommonProvider._internal();
}