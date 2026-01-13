part of "login_bloc.dart";

abstract class LoginEvent extends Equatable {
  LoginEvent();
  
  @override
  List<Object> get props => [];
}

class NoEvent extends LoginEvent{}
class AppStartEvent extends LoginEvent{}
class IgnoreLoginEvent extends LoginEvent{}
//class FacebookSignInEvent extends LoginEvent{}
class GoogleSignInEvent extends LoginEvent{}
class EmailLoginEvent extends LoginEvent{
  final String email;
  final String password;
  EmailLoginEvent({@required this.email, @required this.password});
}
class EmailRegisterEvent extends LoginEvent{
  final String name;
  final String email;
  final String password;
  EmailRegisterEvent({@required this.name, @required this.email, @required this.password});
}
class PhoneVerifyEvent extends LoginEvent{}
class CodeSentEvent extends LoginEvent{}



