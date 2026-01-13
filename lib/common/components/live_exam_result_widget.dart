import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/live_exam_participant.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/screens/LeaderBoard/live_exam_leaderboard_page.dart';
import 'package:prottoy/services/live_exam_services.dart';

import '../colors.dart';
import '../images.dart';

class LiveExamResultWidget extends StatelessWidget {
  const LiveExamResultWidget({
    Key key,
    @required this.themeProvider,
    @required this.liveExamResult,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final LiveExamResult liveExamResult;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.pushNamed(context, LiveExamLeaderBoardPage.routeName,arguments: liveExamResult);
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
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppSvg.getPath("liveExam"),height: 35,fit: BoxFit.fitHeight,),
                SizedBox(width: 7,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(liveExamResult.title,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                      Text(liveExamResult.subTitle,style: TextStyle(fontSize: 12),),
                      //Text(liveExamResult.level,style: TextStyle(fontSize: 12),),
                    ],
                  ),
                ),
                Container(
                    width: 44,
                    height: 44,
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
                        FittedBox(child: Text("${liveExamResult.gotNumber.toStringAsFixed(2)}",style: TextStyle(color: Colors.white, fontSize: 13,fontWeight: FontWeight.w500),)),
                        FittedBox(child: Text("Out of ${liveExamResult.totalNumber}",style: TextStyle(color: Colors.white, fontSize: 7,fontWeight: FontWeight.w400),)),
                      ],
                    )
                ),
                SizedBox(width: 3,),

                StreamBuilder(
                  stream: LiveExamServices.getLiveExamUserRank(liveExamResult.id),
                  builder: (context,snapshot){
                    APIResponse<LiveExamParticipant> apiResponse = snapshot.data;

                    if(!snapshot.hasError && apiResponse != null) {
                      LiveExamParticipant liveExamParticipant = apiResponse.data;

                      if (liveExamParticipant != null) {

                        return Container(
                            width: 44,
                            height: 44,
                            padding: EdgeInsets.all(3),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppGradient.getColorGradient("exam"),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                FittedBox(child: Text(liveExamParticipant.rank == 0? "None":liveExamParticipant.rank.toString(),style: TextStyle(color: Colors.white, fontSize: 17,fontWeight: FontWeight.w600),)),
                                Text("Rank",style: TextStyle(color: Colors.white, fontSize: 8,fontWeight: FontWeight.w400),),
                              ],
                            )
                        );

                      }else{
                        return SizedBox();
                      }
                    }else{
                      return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                    }
                  },
                ),
              ],
            ),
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
                    Text("Correct: ${liveExamResult.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFF37C282),fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.clear_circled_solid,size: 20,color: Color(0xFFF15858),),
                    SizedBox(width: 5,),
                    Text("Incorrect: ${ liveExamResult.totalAnswered-liveExamResult.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFFF15858),fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.exclamationmark_circle_fill,size: 20,color: Color(0xFF0B80A8),),
                    SizedBox(width: 5,),
                    Text("Skipped: ${ liveExamResult.totalQuestion-liveExamResult.totalAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color:  Color(0xFF0B80A8),fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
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