import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';

import '../commons.dart';

class RulesItemWidget extends StatelessWidget {
  const RulesItemWidget({
    Key key,
    @required this.text,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical:3.0),
            child: SvgPicture.asset(AppSvg.getPath("rules-arrow"),color: AppColor.examScreenColor,height: 20, width: 20,),
          ),
          SizedBox(width: 10,),
          Expanded(child: Text(text, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w400),)),
        ],
      ),
    );
  }
}