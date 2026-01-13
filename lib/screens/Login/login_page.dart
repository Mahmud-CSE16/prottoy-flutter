import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:package_info/package_info.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/dialogs/update_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Login/phone_dialog.dart';
import 'package:prottoy/screens/Login/registraion_page.dart';
import 'package:prottoy/screens/Login/reset_password_screen.dart';
import 'package:prottoy/screens/Login/splash_screen.dart';
import 'package:prottoy/screens/Main/main_page.dart';
import 'package:prottoy/services/common_services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import 'login_bloc/login_bloc.dart';



class LoginPage extends StatefulWidget {
  static const String routeName = 'login_screen';
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ThemeProvider themeProvider;

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isPasswordHide = true;
  bool isLogin = true;

  void blocListener(BuildContext context, LoginState state){
    print(state);
    if(state is LoginErrorState){
      showInSnackBar(context, state.errorMessage ,(){BlocProvider.of<LoginBloc>(context).add(AppStartEvent());},durationInSeconds: 80);
    }else if(state is AuthenticatedState){
      // route to home screen
      Navigator.pushReplacementNamed(context, MainPage.routeName);
    }else if( state is PhoneVerifyState){
        showPhoneVerificationDialog(context);
    }else if( state is RegistrationState){
      Navigator.pushReplacementNamed(context, RegistrationPage.routeName);
    }else if( state is GoogleSignInState){
      Navigator.pushNamedAndRemoveUntil(context, SplashScreen.routeName, (route) => false);
    }
  }


  @override
  void didChangeDependencies() async{
    super.didChangeDependencies();

    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    //String appName = packageInfo.appName;
    //String packageName = packageInfo.packageName;
    String version = packageInfo.version;
    //String buildNumber = packageInfo.buildNumber;

    CommonServices.getAppSettings().listen((apiResponse) {
      if(apiResponse.data != null && mounted){

        List<int> appVersions = version.split('.').map((value) => int.parse(value)).toList();
        List<int> controlVersions = apiResponse.data.android.version.split(".").map((value) => int.parse(value)).toList();

        //if (version.compareTo(apiResponse.data.android.version) >= 0) {
        if (controlVersions[0]>appVersions[0] || (controlVersions[0]==appVersions[0] && controlVersions[1]>appVersions[1]) || (controlVersions[0]==appVersions[0] && controlVersions[1]==appVersions[1] && controlVersions[2]>appVersions[2])) {
          UpdateDialog(context: context).showDialog();
        } else {
          BlocProvider.of<LoginBloc>(context, listen: false).add(AppStartEvent());
        }
      }
    });

    // FirebaseInstance().databaseRef.child("app_version").onValue.listen((event) {
    //
    //   if(event.snapshot.value!=null && mounted) {
    //     if (version.compareTo(event.snapshot.value) >= 0) {
    //       BlocProvider.of<LoginBloc>(context, listen: false).add(AppStartEvent());
    //     } else {
    //       UpdateDialog(context: context).showDialog();
    //     }
    //   }
    // },onError: (onError){
    //   print("onError: $onError");
    // });

  }


  //build
  @override
  Widget build(BuildContext context){

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      key: _scaffoldKey,
      body: BlocListener<LoginBloc,LoginState>(
        listener: blocListener,
        child: SingleChildScrollView(
          child: Container(
            height: SizeConfig.screenHeight,
            width: SizeConfig.screenWidth,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Center(
                  child: FittedBox(
                    child: SvgPicture.asset(
                      AppSvg.getPath("logo"),
                      width: 200,
                      height: 200,
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
                BlocBuilder<LoginBloc,LoginState>(
                  builder: (context,state){
                    if( state is NotAuthenticateState || state is LoginErrorState){

                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              if(!isLogin)CustomTextFormField(
                                  controller: nameController,
                                  themeProvider: themeProvider,
                                  validator: (value){
                                    if(value.isEmpty){
                                      return "Field can't be empty";
                                    }
                                    return null;
                                  },
                                  labelAndHintText: 'Name',
                                  keyboardType:TextInputType.name,
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(13.0),
                                    child: SvgPicture.asset(AppSvg.getPath("user")),
                                  ),
                                  onChanged: (value){}
                              ),
                              SizedBox(height: 10,),
                              CustomTextFormField(
                                  controller: emailController,
                                  themeProvider: themeProvider,
                                  validator: (value){
                                    if(value.isEmpty){
                                      return "Field can't be empty";
                                    }
                                    return null;
                                  },
                                  labelAndHintText: 'Email',
                                  keyboardType:TextInputType.name,
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(13.0),
                                    child: SvgPicture.asset(AppSvg.getPath("email")),
                                  ),
                                  onChanged: (value){}
                              ),
                              SizedBox(height: 10,),
                              CustomTextFormField(
                                  controller: passwordController,
                                  themeProvider: themeProvider,
                                  validator: (String value){
                                    if(value.isEmpty){
                                      return "Field can't be empty";
                                    }else if(value.length <6){
                                      return "Password at least 6 digits";
                                    }
                                    return null;
                                  },
                                  obscure: isPasswordHide,
                                  labelAndHintText: 'Password',
                                  keyboardType:TextInputType.name,
                                  suffixIcon: InkWell(
                                    onTap: (){
                                      setState(() {
                                        isPasswordHide = !isPasswordHide;
                                      });
                                    },
                                    child: Icon(isPasswordHide? Icons.visibility : Icons.visibility_off,size: 25,),
                                  ),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.all(13.0),
                                    child: SvgPicture.asset(AppSvg.getPath("password"),height: 17,),
                                  ),
                                  onChanged: (value){}
                              ),
                              SizedBox(height: 20,),
                              InkWell(
                                onTap: (){
                                  if(_formKey.currentState.validate()){
                                    FocusScope.of(context).unfocus();
                                    if(isLogin){
                                      BlocProvider.of<LoginBloc>(context).add(EmailLoginEvent(email: emailController.text, password: passwordController.text));
                                    }else{
                                      BlocProvider.of<LoginBloc>(context).add(EmailRegisterEvent(name: nameController.text,email: emailController.text, password: passwordController.text));
                                    }
                                  }
                                },
                                child: Container(
                                  width: double.infinity,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 9),
                                  decoration: BoxDecoration(
                                    gradient: AppGradient.getColorGradient("default"),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Text(isLogin? "Login":"Register",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: (){
                                      FocusScope.of(context).unfocus();
                                      Navigator.of(context).pushNamed(ResetPasswordScreen.routeName);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Text("Reset Password",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 15,fontWeight: FontWeight.w400),),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: (){
                                      setState(() {
                                        isLogin = !isLogin;
                                      });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Text(isLogin? "Create new account?" : "Already have an account?",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 15,fontWeight: FontWeight.w400),),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.0),
                              Text("Or",style: TextStyle(fontWeight: FontWeight.w300,fontSize: 12),),
                              SizedBox(height: 10.0),
                              InkWell(
                                onTap: (){
                                  FocusScope.of(context).unfocus();
                                  BlocProvider.of<LoginBloc>(context).add(GoogleSignInEvent());
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                  decoration: BoxDecoration(
                                    gradient: AppGradient.getColorGradient("default"),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(AppSvg.getPath("google"),height: 30,),
                                      SizedBox(width: 20,),
                                      Text("Google Sign In",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }else{
                      return Center(
                        child: Shimmer.fromColors(
                            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
                            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
                            direction: ShimmerDirection.ltr,
                            enabled: true,
                            child: Text("PROTTOY",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w500))
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
