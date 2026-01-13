part of "login_bloc.dart";

abstract class LoginState extends Equatable {

  @override
  List<Object> get props => [];
}

class IgnoredState extends LoginState{}
class LoginInitialState extends LoginState{}
class LoginLoadingState extends LoginState{}
class NewUserState extends LoginState{}
//class FacebookSignInState extends LoginState{}
class GoogleSignInState extends LoginState{}
class PhoneVerifyState extends LoginState{}
//class PhoneVerifiedState extends LoginState{}
class AuthenticatedState extends LoginState{}
class NotAuthenticateState extends LoginState{}
class RegistrationState extends LoginState{}

class LoginErrorState extends LoginState{
  final String errorMessage;
  LoginErrorState({this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

