import 'package:firebase_auth/firebase_auth.dart' as firebaseAuth;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Login/login_page.dart';
import 'package:prottoy/singleton/firebase_instance.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Login/registraion_page.dart';
import 'package:provider/provider.dart';

showPhoneVerificationDialog(BuildContext context){
  showDialog(
    context: context,
    barrierDismissible: false,
    useSafeArea: true,
    builder: (BuildContext context) {
      return PhoneVerification(context);
    },
  );
}

class PhoneVerification extends StatefulWidget {
  PhoneVerification(this.context);
  final BuildContext context;
  @override
  _PhoneVerificationState createState() => _PhoneVerificationState();
}

class _PhoneVerificationState extends State<PhoneVerification> {
  final _formKay = GlobalKey<FormState>();
  TextEditingController _phoneController = TextEditingController(text: "+880");
  TextEditingController _smsCodeController = TextEditingController();

  String verificationId, status;
  bool codeSent = false;

  ThemeProvider themeProvider;

  bool isVerifyClicked = false;
  bool isVerifyCode = false;
  var node;


  @override
  void setState(fn) {
    if(mounted) {
      super.setState(fn);
    }
  }
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    node = FocusScope.of(context);

    return Center(
      child: WillPopScope(
        onWillPop: (){return null;},
        child: Material(
          color: Colors.transparent,
          child: Container(
              margin: EdgeInsets.all(20.0),
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: themeProvider.themeColor().cardColor,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: themeProvider.themeColor().smallShadow
              ),
              child: Form(
                key: _formKay,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    status != null? Text(status,style: TextStyle(fontSize: 13),):SizedBox(),

                    SizedBox(height: 10.0,),

                    CustomTextFormField(themeProvider: themeProvider, enabled: !codeSent,controller: _phoneController,validator: (String value){
                      if(value!=null && value.isNotEmpty && value.length>=11){
                        return null;
                      }else{
                        return "Please enter correct phone number.";
                      }
                    },labelAndHintText: 'Phone no:',keyboardType:TextInputType.phone,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("phone")),
                      ),
                      onChanged: (value){
                      // setState(() {
                      //   this.phoneNo = value;
                      // });
                    },),
                    SizedBox(height: 10.0),

                    codeSent ?Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        SizedBox(height: 7.0,),
                        CustomTextFormField(themeProvider: themeProvider, controller: _smsCodeController,validator: (value){
                          if(value!=null && value.isNotEmpty && value.length==6){
                            return null;
                          }else{
                            return "Please enter correct OTP code.";
                          }
                        },labelAndHintText: 'OTP code',keyboardType:TextInputType.phone,prefixIcon: Icon(Icons.code,size: 20,color: themeProvider.themeColor().defaultColor,),onChanged: (value){
                          // setState(() {
                          //   this.smsCode = value;
                          // });
                        },),
                      ],
                    ) : SizedBox(),
                    SizedBox(height: 10.0),
                    !codeSent ? isVerifyClicked? SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 40,):DefaultCircleButton(
                      buttonText: 'Verify',
                      //linearGradient: AppGradientTransparent.getColorGradient("default"),
                      onPressed: () {
                        if(_formKay.currentState.validate()){
                          setState(() {
                            status = "Loading....";
                            isVerifyClicked = true;
                            node.unfocus();
                          });
                          verifyPhone(_phoneController.text.trim());
                        }
                      }
                    ):isVerifyCode? SpinKitCircle(color: themeProvider.themeColor().defaultColor,size: 40,):DefaultCircleButton(
                        buttonText: 'Next',
                        //linearGradient: AppGradientTransparent.getColorGradient("default"),
                        onPressed: () {

                          if(_formKay.currentState.validate()){
                            isVerifyCode = true;
                            verifyCode(_smsCodeController.text.trim(), verificationId);
                          }
                        }
                    ),
                    SizedBox(height: 10.0),
                    Text("Or",style: TextStyle(fontWeight: FontWeight.w300,fontSize: 12),),
                    SizedBox(height: 10.0),
                    DefaultCircleButton(
                        buttonText: 'Try with another account',
                        linearGradient: AppGradientTransparent.getColorGradient("default"),
                        onPressed: () async{
                          if(await GoogleSignIn().isSignedIn()) GoogleSignIn().disconnect();
                          //GoogleSignIn().signOut();
                          FirebaseInstance().auth.signOut();
                          Navigator.pushNamedAndRemoveUntil(context, LoginPage.routeName, (route) => false);
                        }
                    )

                  ],
                ),
              )
          ),
        ),
      ),
    );
  }


  phoneAuth(firebaseAuth.AuthCredential authCredential) async{

    try{
      await AuthUser().currentUser.linkWithCredential(authCredential).then((
          firebaseAuth.UserCredential value) async {
        if (value.user != null) {
          AuthUser().currentUser = value.user;
          setState(() {
            status = 'Authentication successful';
          });

          Navigator.of(context).popUntil((route) => route.isFirst);
          Navigator.pushReplacementNamed(widget.context, RegistrationPage.routeName);

        } else {
          setState(() {
            status = 'Invalid authentication. Try again!';

            reset();
          });
        }
      }).catchError((onError){
        setState(() {
          print("error: ${onError.message}");
          status = onError.message;

          reset();
        });
      });
    } on PlatformException catch (error){
      setState(() {
        print("error: ${error.code} ${error.message}");
        status = error.message;

        reset();
      });
    } catch (error) {
      setState(() {
        print("error: ${error.message}");
        status = error.message;

        reset();
      });
    }
  }

  verifyCode(smsCode,verificationId) async{
    firebaseAuth.AuthCredential authCreds = firebaseAuth.PhoneAuthProvider.credential(verificationId: verificationId, smsCode: smsCode);

      phoneAuth(authCreds);
  }

  Future<void> verifyPhone(phoneNo) async {

    final firebaseAuth.PhoneVerificationCompleted verified = (firebaseAuth.AuthCredential authResult) {
      phoneAuth(authResult);
    };

    final firebaseAuth.PhoneVerificationFailed verificationFailed =
        (authException) {
      
        setState(() {
          isVerifyClicked = false;
          print("Error message: " + authException.message);
          if (authException.message.contains('not authorized'))
            status = 'Not authorized, please try later';
          else if (authException.message.contains('Network'))
            status = 'Please check your internet connection and try again';
          else
            status = authException.message;
        });

    };

    final firebaseAuth.PhoneCodeSent smsSent = (String verId, [int forceResend]) {
      this.verificationId = verId;
      setState(() {
        this.codeSent = true;
        status = "Enter the code sent to " + phoneNo;
      });
    };

    final firebaseAuth.PhoneCodeAutoRetrievalTimeout autoTimeout = (String verId) {
      this.verificationId = verId;
    };

    await FirebaseInstance().auth.verifyPhoneNumber(
        phoneNumber: phoneNo,
        timeout: const Duration(seconds: 120),
        verificationCompleted: verified,
        verificationFailed: verificationFailed,
        codeSent: smsSent,
        codeAutoRetrievalTimeout: autoTimeout);
  }


  /// rest
  void reset() {
    //reset
    codeSent=false;
    isVerifyCode = false;
    isVerifyClicked = false;
    _smsCodeController.text="";
  }
}


