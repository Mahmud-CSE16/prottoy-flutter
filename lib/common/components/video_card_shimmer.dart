import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

// ignore: must_be_immutable
class VideoCardShimmer extends StatelessWidget {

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
        height: MediaQuery.of(context).size.width*(9/16),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor.withOpacity(.6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: SvgPicture.asset(AppSvg.getPath("logo")),
      ),
    );
  }
}
