
import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/theme_provider.dart';

class StaticWidget extends StatelessWidget {
  const StaticWidget({
    Key key,
    @required this.themeProvider,
    @required this.calculatedText,
    @required this.staticName,
    @required this.iconData,
    @required this.color,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final Color color;
  final IconData iconData;
  final calculatedText;
  final staticName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: themeProvider.themeColor().cardColor,
        boxShadow: themeProvider.themeColor().smallShadow,
      ),
      child: Column(
        children: [
          Icon(iconData,color: color,size: 25,),
          SizedBox(height: 3,),
          FittedBox(child: Text("$calculatedText",style: TextStyle(color: color,fontSize: 20,fontWeight: FontWeight.w400),)),
          SizedBox(height: 3,),
          Text(staticName,style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
        ],
      ),
    );
  }
}
