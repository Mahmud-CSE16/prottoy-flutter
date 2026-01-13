import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/video.dart';
import 'package:provider/provider.dart';

import '../images.dart';

class VideoItemErrorCard extends StatefulWidget {
  final Video video;
  VideoItemErrorCard({this.video});
  @override
  _VideoItemErrorCardState createState() => _VideoItemErrorCardState();
}

class _VideoItemErrorCardState extends State<VideoItemErrorCard> {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);


    if(widget.video!=null){
      return Container(
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          boxShadow: themeProvider.themeColor().smallShadow,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 200,
              height: 200 * (9 / 16),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10)),
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: themeProvider.themeColor().cardColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: themeProvider.themeColor().smallShadow
                    ),
                    child: SvgPicture.asset(AppSvg.getPath("logo")),
                  ),
                  Center(
                      child: Container(
                          height: 38,
                          width: 38,
                          padding: EdgeInsets.all(9),
                          decoration: BoxDecoration(
                              color: themeProvider
                                  .themeColor()
                                  .cardColor,
                              shape: BoxShape.circle
                          ),
                          child: FittedBox(child: SvgPicture.asset(AppSvg.getPath("lock")),)
                      )
                  )
                ],
              ),
            ),
            SizedBox(width: 5,),
            Expanded(child: Text("${SubjectCourse.getSubject(widget.video.subjectId).name}${widget.video.name!=null?" | Chapter-${widget.video.chapter}":""} | ${widget.video.name}", style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w500),)),
          ],
        ),
      );
    }else{
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 200.0,
            height: 200.0*(9/16),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: themeProvider.themeColor().cardColor,
                borderRadius: BorderRadius.circular(10),
                boxShadow: themeProvider.themeColor().smallShadow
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
      );
    }
  }
}
