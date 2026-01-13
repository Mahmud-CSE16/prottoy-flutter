import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/result_empty_widget.dart';
import 'package:prottoy/common/components/unpaid_user_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:prottoy/screens/LeaderBoard/premium_leaderboard_page.dart';
import 'package:prottoy/screens/Main/Recent/live_exam_results_page.dart';
import 'package:prottoy/services/leaderboard_services.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class LiveExamListPage extends StatefulWidget {

  static const String routeName = "LiveExamListPage";

  const LiveExamListPage({
    Key key,
    this.level
  }) : super(key: key);

  final String level;

  @override
  State<LiveExamListPage> createState() => _LiveExamListPageState();
}

class _LiveExamListPageState extends State<LiveExamListPage> {

  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 110,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("exam"),height: 110, fit: BoxFit.fitHeight,),
                  ),
                  Positioned(
                    top: 35,
                    left: 15,
                    child: Container(
                      height: 75,
                      child: FittedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LeftArrowWidget(
                              gradient: AppGradient.getColorGradient("exam"),
                              onTap: (){
                                Navigator.of(context).pop();
                              },
                            ),
                            SizedBox(height: 15,),
                            Text("Live Exams", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(PremiumLeaderBoardPage.routeName);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child:  ClipRRect(
                                  borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
                                  child: Image.asset(ScreenTopRightBG.getPath("leaderboard"),height: 70,)),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 20,
                              child:  SvgPicture.asset(AppSvg.getPath("leaderboard"),height: 75,),
                            ),
                            Container(
                              height: 110,
                              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12,vertical: 3),
                                          decoration: BoxDecoration(
                                            // color: Colors.white.withOpacity(.8),
                                              borderRadius: BorderRadius.circular(10),
                                              gradient: AppGradient.getColorGradient('default')
                                          ),
                                          child: Text("Monthly Premium Leaderboard", style: TextStyle(color: Colors.black,fontSize: 10,fontWeight:FontWeight.w700))),
                                    ],
                                  ),

                                  SizedBox(height: 10,),

                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: AppGradient.getColorGradient("default"),
                                          boxShadow: themeProvider.themeColor().wideShadow,
                                        ),
                                        child:  SvgPicture.asset(AppSvg.getPath("trophy"),color: Colors.white,height: 20,),
                                      ),
                                      SizedBox(width: 10,),
                                      if(isPremiumUser() && !isInTrail()) Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            StreamBuilder(
                                                stream: MonthlyServices.getUserMonthly(DateTime.now(),monthlyPath: "PremiumMonthly"),
                                                builder: (context, snapshot) {
                                                  APIResponse<UserMonthly> apiResponse = snapshot.data;

                                                  if (!snapshot.hasError && apiResponse != null) {
                                                    UserMonthly userRank = apiResponse.data;

                                                    if (userRank != null) {
                                                      return Row(
                                                        crossAxisAlignment: CrossAxisAlignment.center,
                                                        children: [
                                                          Text("${userRank.points.toStringAsFixed(2)} pts",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                                          if(userRank.rank!=0)Row(
                                                            children: [
                                                              Container(
                                                                margin: EdgeInsets.symmetric(horizontal: 10),
                                                                width: 1.5,
                                                                height: 14,
                                                                color: themeProvider.themeColor().defaultColor,
                                                              ),
                                                              Text("Rank: ${userRank.rank}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                                                            ],
                                                          ),
                                                        ],
                                                      );
                                                    }else{
                                                      return ResultEmptyWidget(themeProvider: themeProvider);
                                                    }
                                                  }

                                                  return SizedBox();
                                                }
                                            ),
                                            SizedBox(height: 5,),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Text("Continue learning with Prottoy\nto unlock cool prizes",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 11,fontWeight: FontWeight.w500),),
                                                SizedBox(width: 10,),
                                                RightArrowWidget(size: 27,),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      if(!isPremiumUser() || isInTrail()) UnpaidUserWidget(themeProvider: themeProvider,),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Divider(height: 25,color: themeProvider.themeColor().defaultColor,thickness: .5,),
                    Container(
                      constraints: BoxConstraints(minHeight: 400),
                      child: StreamBuilder(
                        stream: LiveExamServices.getLiveExams(),
                        builder: (context,snapshot){

                          if(snapshot.data!=null && !snapshot.data.error){
                            List<LiveExam> liveExams = snapshot.data.data;

                            if(liveExams != null && liveExams.isNotEmpty) {
                              liveExams = liveExams.reversed.toList();

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: liveExams.map((liveExam) =>LiveExamCard(
                                  themeProvider: themeProvider,
                                  liveExam: liveExam,
                                  onTap: () {
                                    Navigator.of(context).pushNamed(
                                        LiveExamPrePage.routeName,
                                        arguments: liveExam);
                                  },
                                )).toList(),
                              );
                            }

                          }

                          //error
                          return Container(
                            padding: EdgeInsets.symmetric(vertical: 25),
                            margin: EdgeInsets.symmetric(vertical: 5,),
                            // decoration: BoxDecoration(
                            //   borderRadius: BorderRadius.circular(10),
                            //   gradient: AppGradientTransparent.getColorGradient("exam"),
                            //   boxShadow: themeProvider.themeColor().wideShadow,
                            // ),
                            child: Column(
                              children: [
                                SvgPicture.asset(AppSvg.getPath("no-live-exam"),height: 60,),
                                SizedBox(height: 5,),
                                Text("No live exam going on now"),
                              ],
                            ),
                          );
                        }
                      ),
                    ),

                    SizedBox(height: 30,),
                    InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, LiveExamResultsPage.routeName);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColor.examScreenColor)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Live Exam Results",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 19,fontWeight: FontWeight.w500),),
                            RightArrowWidget(
                              size: 30,
                              gradient: AppGradient.getColorGradient("exam"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}