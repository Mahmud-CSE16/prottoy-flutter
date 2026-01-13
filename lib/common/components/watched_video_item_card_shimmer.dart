import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../images.dart';

class WatchedVideoItemCardShimmer extends StatefulWidget {
  @override
  _WatchedVideoItemCardShimmerState createState() => _WatchedVideoItemCardShimmerState();
}

class _WatchedVideoItemCardShimmerState extends State<WatchedVideoItemCardShimmer> {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Shimmer.fromColors(
      baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
      highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
      direction: ShimmerDirection.ltr,
      enabled: true,
      child: Container(
        width: 200.0,
        height: 170,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 200.0,
              height: 200.0*(9/16),
              decoration: BoxDecoration(
                color: themeProvider.themeColor().cardColor.withOpacity(.6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SvgPicture.asset(AppSvg.getPath("logo")),
            ),
            SizedBox(height: 5,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  height: 7.0,
                  color: themeProvider.themeColor().cardColor,
                ),
                SizedBox(height: 5,),
                Container(
                  width: 120.0,
                  height: 7.0,
                  color: themeProvider.themeColor().cardColor,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
