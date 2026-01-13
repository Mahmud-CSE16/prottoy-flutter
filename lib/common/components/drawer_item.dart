import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/providers/providers.dart';

class DrawerItem extends StatelessWidget {

  DrawerItem({@required this.themeProvider, @required  this.title, @required  this.iconPath, @required this.onTap});

  final ThemeProvider themeProvider;
  final String title;
  final String iconPath;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 2),
        padding: EdgeInsets.symmetric(horizontal:20,vertical: 7),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
                width: 20,height: 20,
                child: SvgPicture.asset(iconPath,)
            ),
            SizedBox(width: 10,),
            Text(title, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16,),),
          ],
        ),
      ),
    );
  }
}
