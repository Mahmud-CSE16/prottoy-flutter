// we use provider to manage the app state

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:prottoy/common/colors.dart';

class ThemeProvider with ChangeNotifier {
  bool isLightTheme;

  //singleton
  static final _currentBalance = ThemeProvider._internal();
  factory ThemeProvider(){
    return _currentBalance;
  }
  ThemeProvider._internal();

  void setTheme(isLightTheme){
    this.isLightTheme = isLightTheme;
  }

  // the code below is to manage the status bar color when the theme changes
  void getCurrentStatusNavigationBarColor() {
    if (isLightTheme) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ));
    } else {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ));
    }

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // use to toggle the theme
  toggleThemeData() async {
    try{
      final settings = await Hive.openBox('settings');
      settings.put('isLightTheme', !isLightTheme);
    }catch(e){
      print(e.message);
    }
    isLightTheme = !isLightTheme;
    getCurrentStatusNavigationBarColor();
    notifyListeners();
  }

  // Global theme data we are always check if the light theme is enabled #isLightTheme
  ThemeData themeData() {
    return ThemeData(
      fontFamily: "NotoSans",
      visualDensity: VisualDensity.adaptivePlatformDensity,
      primarySwatch: isLightTheme ? Colors.grey : Colors.grey,
      primaryColor: isLightTheme ? Colors.white : Colors.black /*Color(0xFF26242e)*/,
      brightness: isLightTheme ? Brightness.light : Brightness.dark,
      backgroundColor: isLightTheme ? Colors.white /*Color(0xFFE9E8F9)*/ : Colors.black /*Color(0xFF26242e)*/,
      scaffoldBackgroundColor: isLightTheme ? Colors.white /*Color(0xFFE9E8F9)*/ : Colors.black /*Color(0xFF26242e)*/,
      hintColor: isLightTheme? AppColor.defaultColor : AppColor.defaultColorLight,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      pageTransitionsTheme: PageTransitionsTheme(builders: {TargetPlatform.android:FadeUpwardsPageTransitionsBuilder(),TargetPlatform.iOS:FadeUpwardsPageTransitionsBuilder()})
    );
  }

  // Theme mode to display unique properties not cover in theme data
  ThemeColor themeColor() {
    return ThemeColor(
      gradient: [
        if (isLightTheme) ...[Color(0xDDFF0080), Color(0xDDFF8C00)],
        if (!isLightTheme) ...[Color(0xFF8983F7), Color(0xFFA3DAFB)]
      ],
      defaultColor:  isLightTheme ? AppColor.defaultColor:AppColor.defaultColorLight,
      textColor: isLightTheme ? Colors.black /*Color(0xFF0D1418)*/ : Color(0xFFFFFFFF),
      cardColor: isLightTheme ? Colors.white: Colors.black /*Color(0xFF19181f)*/,
      backgroundColor: isLightTheme ? Colors.white /*Color(0xFFE9E8F9)*/ : Colors.black /*Color(0xFF26242e)*/,
      shadowColor: isLightTheme ? Color(0xFF8EC0B9).withOpacity(.23) : Color(0xFF8EC0B9).withOpacity(.23),
      smallShadow: [
        if (isLightTheme)
          BoxShadow(
              color: Color(0xFF8EC0B9).withOpacity(.30),
              blurRadius: 6,
              offset: Offset(1, 2)),
        if (!isLightTheme)
          BoxShadow(
              color: Color(0xFF8EC0B9).withOpacity(.30),
              blurRadius: 6,
              offset: Offset(1, 2))
      ],
      wideShadow: [
        if (isLightTheme)
          BoxShadow(
              color: Color(0xFF8EC0B9).withOpacity(.20),
              spreadRadius: 2,
              blurRadius: 15,
              offset: Offset(3, 5)),
        if (!isLightTheme)
          BoxShadow(
              color: Color(0xFF8EC0B9).withOpacity(.20),
              spreadRadius: 2,
              blurRadius: 15,
              offset: Offset(3, 5))
      ],
    );
  }

  BottomNavTheme bottomNavTheme(){
    return BottomNavTheme(color: isLightTheme ? Colors.white:Colors.black);
  }
}

// A class to manage specify colors and styles in the app not supported by theme data
class ThemeColor {
  List<Color> gradient;
  Color backgroundColor;
  Color textColor;
  Color defaultColor;
  Color cardColor;
  Color shadowColor;
  List<BoxShadow> smallShadow;
  List<BoxShadow> wideShadow;

  ThemeColor({
    this.gradient,
    this.backgroundColor,
    this.defaultColor,
    this.textColor,
    this.shadowColor,
    this.cardColor,
    this.smallShadow,
    this.wideShadow,
  });
}

class BottomNavTheme {
  Color color;

  BottomNavTheme({this.color});
}

// Provider finished
