
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/user_daily.dart';
import 'package:prottoy/screens/Main/Progress/daily_page.dart';

import '../colors.dart';

class DailyWidget extends StatelessWidget {
  const DailyWidget({
    Key key,
    @required this.themeProvider,
    @required this.userDaily,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final UserDaily userDaily;

  @override
  Widget build(BuildContext context) {

    DateFormat dateFormat = new DateFormat("dd MMM, yyyy");
    String date = dateFormat.format(userDaily.date);

    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(DailyPage.routeName,arguments: userDaily);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 13),
        margin: EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: themeProvider.themeColor().smallShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("$date", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 15, fontWeight: FontWeight.w500)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     if(userDaily.watchedVideos !=null) Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.video_collection_rounded,size: 20,color: themeProvider.themeColor().defaultColor,),
                          SizedBox(width: 5,),
                          Text("Watched Video : ${ userDaily.watchedVideos !=null? userDaily.watchedVideos.length:"0"}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      if(userDaily.watchedVideos !=null) SizedBox(height: 5,),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvg.getPath("live"),height: 17,),
                          SizedBox(width: 5,),
                          Text("Live Exams : ${ userDaily.liveExams !=null? userDaily.liveExams.length:"0"}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvg.getPath("score"),height: 17,),
                          SizedBox(width: 5,),
                          Text("Challenges : ${ userDaily.challengeExams !=null? userDaily.challengeExams.length:"0"}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvg.getPath("pen-tool"),height: 17,),
                          SizedBox(width: 5,),
                          Text("Practice Exams : ${ userDaily.practiceExams !=null? userDaily.practiceExams.length:"0"}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        ],
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(CupertinoIcons.time_solid,color: themeProvider.themeColor().defaultColor,size: 17,),
                          SizedBox(width: 5,),
                          Text("Time Spent : ${ userDaily.timeSpent !=null? secondToString(userDaily.timeSpent):"0"}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                    width: 70,
                    height: 70,
                    padding: EdgeInsets.all(3),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppGradient.getColorGradient("default"),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FittedBox(child: Text("${userDaily.points.toStringAsFixed(2)}",style: TextStyle(color: Colors.white, fontSize: 17,fontWeight: FontWeight.w500),)),
                        FittedBox(child: Text("Points",style: TextStyle(color: Colors.white, fontSize: 10,fontWeight: FontWeight.w400),)),
                      ],
                    )
                ),
              ],
            ),
            if(userDaily.correctAns!=null && userDaily.wrongAns!=null && userDaily.totalQuestion!=null) Column(
              children: [
                Divider(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 20,color: Color(0xFF37C282),),
                        SizedBox(width: 5,),
                        Text("Correct: ${userDaily.correctAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.clear_circled_solid,size: 20,color: Color(0xFFF15858),),
                        SizedBox(width: 5,),
                        Text("Incorrect: ${ userDaily.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(CupertinoIcons.exclamationmark_circle_fill,size: 20,color: Color(0xFF0B80A8),),
                        SizedBox(width: 5,),
                        Text("Skipped: ${ userDaily.totalQuestion-userDaily.correctAns-userDaily.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}