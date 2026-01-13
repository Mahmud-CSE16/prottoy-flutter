import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';

// ignore: must_be_immutable
class CustomDropDownFromField extends StatelessWidget {

  CustomDropDownFromField({@required this.themeProvider,@required this.items,this.prefixIcon,this.labelAndHintText,@required this.selectedValue,@required this.onChanged,this.validator});

  ThemeProvider themeProvider;
  var items;
  var prefixIcon;
  Function validator;
  String labelAndHintText;
  Function onChanged;
  var selectedValue;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      isExpanded: true,
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        iconSize: 0.0,
        style: TextStyle(fontWeight: FontWeight.w500,color:themeProvider.themeColor().textColor),
        items: items,
        onChanged: onChanged,
        value: selectedValue,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(left: 10,right: 5,top: 5,bottom: 5),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          focusedBorder:OutlineInputBorder(
            borderSide: BorderSide(
              color: themeProvider.themeColor().defaultColor.withOpacity(0.7),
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
          isDense: true,
          errorStyle: TextStyle(fontSize: 10,color: Colors.red),
          prefixIcon: prefixIcon,
          labelText: labelAndHintText,
          labelStyle: TextStyle(color:themeProvider.themeColor().defaultColor.withOpacity(0.7),fontWeight: FontWeight.w400,fontSize: 10),
          hintText: labelAndHintText,
          hintStyle: TextStyle(color:themeProvider.themeColor().defaultColor.withOpacity(0.7),fontWeight: FontWeight.w400,fontSize: 10),
        )
    );
  }
}
