import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/custom_text_form_field.dart';
import 'package:prottoy/common/components/default_button.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/services/firebase_auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class ResetPasswordScreen extends StatefulWidget {
  static const String routeName = "/ResetPasswordScreen";

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  ThemeProvider themeProvider;

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 110,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("editProfile"),height: 110, fit: BoxFit.fitHeight,),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(AppSvg.getPath("logo"),height: 80,),
            SizedBox(height: 20,),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20,),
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

                    const SizedBox(height: 35,),
                    isLoading? SpinKitCircle(color: themeProvider.themeColor().defaultColor,): SizedBox(
                      height: 37,
                      child: DefaultButton(
                        onPressed: () async{
                          if(_formKey.currentState.validate()){

                            FocusScope.of(context).unfocus();

                            await FirebaseAuthServices.auth.sendPasswordResetEmail(email: emailController.text);

                            DefaultDialogs(context: context).showDialog(text: "Password Reset link sent. Please check your email.",onSubmitText: "Okay",onSubmit: (){
                              Navigator.of(context).pop();
                            });
                            //showInSnackBar(context, "Password Reset link sent. Please check your email.", null,durationInSeconds: 4);

                          }
                        },
                        buttonText: "Reset Password"
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        )
      ),
    );
  }
}
