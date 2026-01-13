import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';

class LevelWidget extends StatelessWidget {
  const LevelWidget({
    Key key,
    @required this.themeProvider,
    @required this.iconPath,
    @required this.name,
    @required this.onTab,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String iconPath;
  final String name;
  final Function onTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Container(
        width: 145,
        height: 145,
        padding: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: themeProvider.themeColor().smallShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath,width: 100,fit: BoxFit.fitWidth,),
            Text(name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w400),),
          ],
        ),
      ),
    );
  }
}
