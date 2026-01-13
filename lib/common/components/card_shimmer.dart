import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../images.dart';

// ignore: must_be_immutable
class CardShimmer extends StatelessWidget {

  ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of<ThemeProvider>(context);
    return Shimmer.fromColors(
      baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
      highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
      enabled: true,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 100,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: themeProvider.themeColor().cardColor.withOpacity(.6),
        ),
        child: SvgPicture.asset(AppSvg.getPath("logo")),
      ),
    );
  }
}
