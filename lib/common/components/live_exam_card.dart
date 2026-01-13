import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:shimmer/shimmer.dart';


class LiveExamCard extends StatelessWidget {
  const LiveExamCard({
    Key key,
    @required this.themeProvider,
    @required this.liveExam,
    this.onTap,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final LiveExam liveExam;
  final Function onTap;

  @override
  Widget build(BuildContext context) {

    DateFormat timeFormat = new DateFormat("hh:mm aa");
    DateFormat dateFormat = new DateFormat("dd MMMM");
    String dateStartAt = dateFormat.format(liveExam.startAt);
    String dateEndAt = dateFormat.format(liveExam.endAt);
    String startAt = timeFormat.format(liveExam.startAt);
    String endAt = timeFormat.format(liveExam.endAt);

    bool isLive = liveExam.startAt.difference(DateTime.now())<Duration.zero && liveExam.endAt.difference(DateTime.now())>Duration.zero;

    return InkWell(
      onTap: onTap?? (){
        Navigator.of(context).pushNamed(LiveExamPrePage.routeName, arguments: liveExam);
      },
      child: Container(
        // width: 270,
        // height: 140,
        margin: EdgeInsets.only(left: 15,right: 15,top: 5,bottom: 15,),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.only(left: 6),
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: AppGradientTransparent.getColorGradient("default")
                  ),
                  child: Text("${liveExam.level}",style: TextStyle(fontSize: 9,fontWeight:FontWeight.w600))
                ),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 3),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.9),
                        borderRadius: BorderRadius.circular(10),
                        gradient: AppGradient.getColorGradient('green')
                    ),
                    child: Text(liveExam.startAt.difference(DateTime.now())<Duration.zero ? "End at $endAt | $dateEndAt" : "Start at $startAt | $dateStartAt", style: TextStyle(color: Colors.black,fontSize: 9,fontWeight:FontWeight.w600))
                ),
              ],
            ),
            SizedBox(height: 7,),
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    margin: EdgeInsets.only(right: 5),
                    padding: EdgeInsets.all(11),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppGradient.getColorGradient("default"),
                      boxShadow: themeProvider.themeColor().wideShadow,
                    ),
                    child:  SvgPicture.asset(HomeFeatureIcon.getPath("testYourself"),color: Colors.white),
                  ),
                  SizedBox(width: 7,),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3.0),
                        child: Text(liveExam.title, maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w500),),
                      ),
                      Text(liveExam.subTitle, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11, fontWeight: FontWeight.w400),),
                      SizedBox(height: 7,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(AppSvg.getPath("test"),color: AppColor.examScreenColor,height: 17, width: 17,),
                              SizedBox(width: 5,),
                              Text("${liveExam.numberOfQuestions} Questions", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(AppSvg.getPath("clock"),color: AppColor.examScreenColor,height: 17, width: 17,),
                              SizedBox(width: 5,),
                              Text("${(liveExam.numberOfQuestions * liveExam.timeInMinutesForEachQuestion).round()} minutes", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
                            ],
                          ),
                          SizedBox(width: 10,),
                        ],
                      ),
                    ],
                  )),
                ],
              ),
            ),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 55,
                  alignment: Alignment.center,
                  child: Text(liveExam.isPremium?  "Premium" : "Free",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontWeight: FontWeight.w600,fontSize: 12),)
                ),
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
                        padding: EdgeInsets.only(left: 15,right: 15,top: 2,bottom: 4),
                        decoration: BoxDecoration(
                            //color: Colors.white.withOpacity(.9),
                            borderRadius: BorderRadius.circular(5),
                            gradient: AppGradient.getColorGradient("default")
                        ),
                        child: Text(liveExam.startAt.difference(DateTime.now())<Duration.zero? "Start Test":"Upcoming",style: TextStyle(color: Colors.black,fontSize: 12,fontWeight:FontWeight.w700))
                    )
                  ],
                ),
              ],
            )
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal:15.0),
            //   child: Row(
            //     mainAxisSize: MainAxisSize.max,
            //     children: [
            //       Row(
            //         mainAxisSize: MainAxisSize.min,
            //         children: [
            //           Icon(CupertinoIcons.calendar_circle,size: 17,),
            //           SizedBox(width: 5,),
            //            isLive? Text("Live", style: TextStyle(color: Colors.red, fontSize: 14, fontWeight: FontWeight.w700),) :Text("$date", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
            //         ],
            //       ),
            //       SizedBox(width: 10,),
            //       Row(
            //         mainAxisSize: MainAxisSize.min,
            //         children: [
            //           Icon(CupertinoIcons.timer_fill,size: 17,),
            //           SizedBox(width: 5,),
            //           Text("$startAt to $endAt", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
            //         ],
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}