import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

import '../commons.dart';

class HomeFeatureContainer extends StatelessWidget {
  HomeFeatureContainer({
    Key key,
    @required this.title,
    @required this.iconName,
    @required this.gradient,
    @required this.shadowColor,
    @required this.onTap,
  }) : super(key: key);

  final String title;
  final LinearGradient gradient;
  final String iconName;
  final Color shadowColor;
  final Function onTap;

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width/4,
            height: 60,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: gradient,
                boxShadow: [BoxShadow(color: shadowColor ,offset: Offset(2,5),blurRadius: 7)]
            ),
            child: Center(child: SvgPicture.asset(HomeFeatureIcon.getPath(iconName),color: Colors.white,width: 35,fit: BoxFit.fitWidth,)),
          ),
          SizedBox(height: 10,),
          Text(title, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11))
        ],
      ),
    );
  }
}
