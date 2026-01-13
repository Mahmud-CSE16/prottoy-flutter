import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    Key key,
    @required this.themeProvider,
    @required this.text,
    @required this.iconPath,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String text;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Row(
        children: [
          SvgPicture.asset(iconPath,width: 23,fit: BoxFit.fitWidth,),
          SizedBox(width: 13,),
          FittedBox(child: Text(text,style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 15, fontWeight: FontWeight.w400),)),
        ],
      ),
    );
  }
}
