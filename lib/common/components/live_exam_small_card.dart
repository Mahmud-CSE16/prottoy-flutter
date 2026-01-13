import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:shimmer/shimmer.dart';


class LiveExamSmallCard extends StatelessWidget {
  const LiveExamSmallCard({
    Key key,
    @required this.themeProvider,
    @required this.liveExam,
    @required this.onTap,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final LiveExam liveExam;
  final Function onTap;

  @override
  Widget build(BuildContext context) {

    DateFormat timeFormat = new DateFormat("hh:mm aa");
    DateFormat dateFormat = new DateFormat("dd MMM");
    String dateStartAt = dateFormat.format(liveExam.startAt);
    String dateEndAt = dateFormat.format(liveExam.endAt);
    String startAt = timeFormat.format(liveExam.startAt);
    String endAt = timeFormat.format(liveExam.endAt);

    bool isLive = liveExam.startAt.difference(DateTime.now())<Duration.zero && liveExam.endAt.difference(DateTime.now())>Duration.zero;

    return InkWell(
      onTap: onTap,
      child: Container(
        width: 230,
        height: 120,
        margin: EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 5,),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: themeProvider.themeColor().cardColor,
          //gradient: AppGradientTransparent.getColorGradient("exam"),
          boxShadow: themeProvider.themeColor().smallShadow,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: SizedBox()),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                    decoration: BoxDecoration(
                      // color: Colors.white.withOpacity(.8),
                        borderRadius: BorderRadius.circular(10),
                        gradient: AppGradient.getColorGradient('green')
                    ),
                    child: Text(dateStartAt == dateEndAt? "$dateStartAt | $startAt to $endAt" : "$dateStartAt, $startAt to $dateEndAt, $endAt", style: TextStyle(color: Colors.black,fontSize: 8,fontWeight:FontWeight.w700))),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 3,vertical: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 5,),
                      Text(liveExam.title, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 12, fontWeight: FontWeight.w500),),
                      Text(liveExam.subTitle, maxLines: 2, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 9, fontWeight: FontWeight.w300),),
                    ],
                  )),
                ],
              ),
            ),
            Expanded(child: SizedBox(height: 5,)),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${liveExam.level} | ${liveExam.isPremium?  "Premium" : "Free"}",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontWeight: FontWeight.w600,fontSize: 10),),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    //"Join ➤"
                    if(isLive) Shimmer.fromColors(
                        baseColor: AppColor.red,
                        highlightColor: themeProvider.themeColor().defaultColor,
                        child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Text("Live",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w600, fontSize: 11),)
                        )
                    ),
                    if(isLive) SizedBox(width: 7,),
                    Container(
                        padding: EdgeInsets.only(left: 8,right: 8,top: 2,bottom: 3),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: AppGradient.getColorGradient("default")
                        ),
                        child: Text(liveExam.startAt.difference(DateTime.now())<Duration.zero? "Start Now":"Upcoming",style: TextStyle(color: Colors.black,fontSize: 8,fontWeight:FontWeight.w700))
                    )
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}