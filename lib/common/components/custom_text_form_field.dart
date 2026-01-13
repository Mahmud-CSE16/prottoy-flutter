import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';

// ignore: must_be_immutable
class CustomTextFormField extends StatelessWidget {

  CustomTextFormField({@required this.themeProvider,this.controller ,this.enabled=true, this.obscure=false ,@required this.labelAndHintText,this.keyboardType = TextInputType.text,@required this.prefixIcon, this.suffixIcon ,@required this.onChanged,@required this.validator});

  ThemeProvider themeProvider;
  TextEditingController controller;
  bool enabled;
  bool obscure;
  String labelAndHintText;
  TextInputType keyboardType;
  var prefixIcon;
  var suffixIcon;
  Function onChanged;
  Function validator;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      enabled: enabled,
      autofocus: false,
      obscureText: obscure,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLines: 1,
      validator: validator,
      style: TextStyle(fontWeight: FontWeight.w500,fontSize: 14),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(top: 7,bottom: 7,left: 10,right: 5),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide:  BorderSide(
            color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide:  BorderSide(
            color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide:  BorderSide(
            color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide:  BorderSide(
            color: Colors.red,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        //fillColor: Colors.black,
        //focusColor: Colors.black,
        labelText: labelAndHintText,
        isDense: true,
        errorStyle: TextStyle(fontSize: 8,color: Colors.red),
        hintText: labelAndHintText,
        hintStyle: TextStyle(color: themeProvider.themeColor().defaultColor.withOpacity(0.5),fontSize: 12, fontWeight: FontWeight.w600),
        labelStyle: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 12,fontWeight: FontWeight.w600),
      ),
      cursorColor: themeProvider.themeColor().defaultColor.withOpacity(0.7),
      textInputAction: TextInputAction.next,
      //onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
      onChanged: onChanged,
    );
  }
}