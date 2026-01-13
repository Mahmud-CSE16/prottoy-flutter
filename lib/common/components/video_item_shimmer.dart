import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../images.dart';

class VideoItemShimmer extends StatefulWidget {
  @override
  _VideoItemShimmerState createState() => _VideoItemShimmerState();
}

class _VideoItemShimmerState extends State<VideoItemShimmer> {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Shimmer.fromColors(
      baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
      highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
      direction: ShimmerDirection.ltr,
      enabled: true,
      child: Row(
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
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 3.0),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: double.infinity,
                  height: 8.0,
                  color: themeProvider.themeColor().cardColor,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.0),
                ),
                Container(
                  width: double.infinity,
                  height: 8.0,
                  color: themeProvider.themeColor().cardColor,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.0),
                ),
                Container(
                  width: double.infinity,
                  height: 8.0,
                  color: themeProvider.themeColor().cardColor,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.0),
                ),
                Container(
                  width: 50.0,
                  height: 8.0,
                  color: themeProvider.themeColor().cardColor,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
