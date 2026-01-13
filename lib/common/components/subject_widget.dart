import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/providers.dart';

class SubjectWidget extends StatelessWidget {
  const SubjectWidget({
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
        width: 100,
        height: 100,
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: themeProvider.themeColor().cardColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: themeProvider.themeColor().smallShadow,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath,width: 60,fit: BoxFit.fitWidth,),
            FittedBox(child: Text(name,maxLines: 1,overflow: TextOverflow.fade,softWrap: true,style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13, fontWeight: FontWeight.w500),)),
          ],
        ),
      ),
    );
  }
}
