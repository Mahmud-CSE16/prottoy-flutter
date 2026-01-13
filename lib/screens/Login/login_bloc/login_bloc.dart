import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/services/services.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState());

  @override
  Stream<LoginState> mapEventToState(LoginEvent event,) async* {

    print(event);
    yield IgnoredState();

    if(event is NoEvent){
      yield IgnoredState();
    }else if(event is AppStartEvent){

      auth.User authUser = FirebaseInstance().auth.currentUser;
      if(authUser == null){
        yield NotAuthenticateState();
      }else{
        AuthUser().currentUser = authUser;
        // Get Profile
        yield* userLoginToDB();
      }

    }else if(event is GoogleSignInEvent){
      if(await isInternetConnected()){
        APIResponse<bool> _firebaseResponseIsNewUser = await FirebaseAuthServices.loginWithGoogleIsNew();
        if(!_firebaseResponseIsNewUser.error){
          // if new user then
          if(_firebaseResponseIsNewUser.data){
            yield PhoneVerifyState();
          }else{
            yield* userLoginToDB();
          }
        }else{
          yield LoginErrorState(errorMessage: _firebaseResponseIsNewUser.errorMessage);
        }
      }else{
        yield LoginErrorState(errorMessage: "No Internet Connected");
      }
    }else if(event is EmailLoginEvent){

      APIResponse<bool> _response = await FirebaseAuthServices.loginWithEmailAndPassword(event.email, event.password);
      if(_response.data!=null && _response.data){
        yield* userLoginToDB();
      }else{
        yield LoginErrorState(errorMessage: _response.errorMessage??"An Error Occurred");
      }
    }else if(event is EmailRegisterEvent){

      APIResponse<bool> _response = await FirebaseAuthServices.createAccountWithEmailAndPassword(event.name,event.email, event.password);
      if(_response.data!=null && _response.data){
        yield* userLoginToDB();
      }else{
        yield LoginErrorState(errorMessage: _response.errorMessage??"An Error Occurred");
      }
    }
  }


  Stream<LoginState> userLoginToDB(){
    // Get Profile and Token
    return UserServices.getUser(AuthUser().currentUser.uid).map((APIResponse<AppUser> _apiResponse){
      if(_apiResponse.data !=null){

        CurrentUserProvider().setUser(_apiResponse.data);

        return AuthenticatedState();
      }else if(_apiResponse.errorMessage != null &&_apiResponse.errorMessage == "Unexpected Error!!"){
        return LoginErrorState(errorMessage: _apiResponse.errorMessage);
      }else{

        if(AuthUser().googleSignInAccount != null || AuthUser().currentUser.email !=null && AuthUser().currentUser.email.isNotEmpty) {
          print("phone: ${AuthUser().currentUser.phoneNumber}");
          if (AuthUser().currentUser.phoneNumber == null || AuthUser().currentUser.phoneNumber.isEmpty) {
            return PhoneVerifyState();
          } else {
            return RegistrationState();
          }
        }else{
          GoogleSignIn().isSignedIn().then((value){if(value)GoogleSignIn().disconnect();});
          FirebaseInstance().auth.signOut();
          return GoogleSignInState();
        }
      }
    });
  }
}
