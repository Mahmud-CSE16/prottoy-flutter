import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class VideoErrorCard extends StatelessWidget {

  ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.width*(9/16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: themeProvider.themeColor().cardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: SvgPicture.asset(AppSvg.getPath("logo")),
    );
  }
}
