//Current User
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:firebase_auth/firebase_auth.dart' as firebaseAuth;
import 'package:prottoy/models/user.dart';
class CurrentUserProvider extends ChangeNotifier{
  AppUser _user;

  void setUser(AppUser user){
    _user = user;

    print(_user.name);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  AppUser getUser(){

    return _user;
  }

  //singleton
  static final _currentUser = CurrentUserProvider._internal();
  factory CurrentUserProvider(){
    return _currentUser;
  }
  CurrentUserProvider._internal();
}

//auth user
class AuthUser{
  firebaseAuth.User currentUser;
  GoogleSignInAccount googleSignInAccount;


  //singleton
  static final _user = AuthUser._internal();
  factory AuthUser(){
    return _user;
  }
  AuthUser._internal();
}
