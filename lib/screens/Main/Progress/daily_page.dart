import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/card_shimmer.dart';
import 'package:prottoy/common/components/challenge_exam_widget.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/donut_pie_chart.dart';
import 'package:prottoy/common/components/live_exam_result_widget.dart';
import 'package:prottoy/common/components/practice_exam_result_widget.dart';
import 'package:prottoy/common/components/time_spend_widget.dart';
import 'package:prottoy/common/components/watched_video_widget_card.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_daily.dart';
import 'package:prottoy/models/watched_video.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:prottoy/screens/Main/Recent/challenges_page.dart';
import 'package:prottoy/screens/Main/Recent/live_exam_results_page.dart';
import 'package:prottoy/screens/Main/Recent/practice_exam_results_page.dart';
import 'package:prottoy/screens/Main/Recent/recent_watched_videos_page.dart';
import 'package:prottoy/services/challenge_exam_services.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:prottoy/services/practice_exam_services.dart';
import 'package:provider/provider.dart';

class DailyPage extends StatefulWidget {
  static const String routeName = "daily_page";

  final UserDaily userDaily;
  DailyPage({@required this.userDaily});

  @override
  _DailyPageState createState() => _DailyPageState();
}

class _DailyPageState extends State<DailyPage> {

  ThemeProvider themeProvider;


  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    DateFormat dateFormat = new DateFormat("dd MMM, yyyy");
    String date = dateFormat.format(widget.userDaily.date);

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("$date", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if(widget.userDaily.correctAns!=null && widget.userDaily.correctAns!=0 && widget.userDaily.wrongAns!=null && widget.userDaily.wrongAns!=0 && widget.userDaily.totalQuestion!=null && widget.userDaily.totalQuestion!=0) Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 170,
                        width: 170,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: themeProvider.themeColor().cardColor,
                          boxShadow: themeProvider.themeColor().smallShadow,
                        ),
                        child: Stack(
                          children: [
                            DonutPieChart(themeProvider: themeProvider,correctAns: widget.userDaily.correctAns,wrongAns: widget.userDaily.wrongAns,totalQuestion: widget.userDaily.totalQuestion,),
                            Center(
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: themeProvider.themeColor().cardColor,
                                  boxShadow: [BoxShadow(color: AppColor.defaultColor.withOpacity(.5),blurRadius: 5,offset: Offset(0,3))],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 23,color: Color(0xFF37C282),),
                              SizedBox(width: 5,),
                              Text("Correct: ${widget.userDaily.correctAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFF37C282),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(CupertinoIcons.clear_circled_solid,size: 23,color: Color(0xFFF15858),),
                              SizedBox(width: 5,),
                              Text("Incorrect: ${widget.userDaily.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFFF15858),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(CupertinoIcons.exclamationmark_circle_fill,size: 23,color: Color(0xFF0B80A8),),
                              SizedBox(width: 5,),
                              Text("Skipped: ${widget.userDaily.totalQuestion-widget.userDaily.correctAns-widget.userDaily.wrongAns}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: Color(0xFF0B80A8),fontFamily: "NotoSans",fontSize: 14,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, RecentWatchedVideosPage.routeName);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Recent Watched",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                          RightArrowWidget(),
                        ],
                      ),
                    ),
                  ),
                  Builder(
                    builder: (context){

                      if (widget.userDaily.watchedVideos!=null) {

                        List<WatchedVideo> videos = widget.userDaily.watchedVideos.values.toList();
                        videos.sort((video1,video2){
                          return video2.watchedTime.compareTo(video1.watchedTime);
                        });

                        return Container(
                          height: 170,
                          child: ListView.separated(
                            separatorBuilder: (context,index)=>SizedBox(width: 10,),
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 3),
                            itemCount: videos.length,
                            itemBuilder: (context,index){
                              return WatchedVideoWidgetCard(themeProvider: themeProvider, watchedVideo: videos[index]);
                            },
                          ),
                        );
                      }

                      return SizedBox();

                    },
                  ),
                  SizedBox(height: 20,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, LiveExamResultsPage.routeName);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Live Exams Results",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              RightArrowWidget(),
                            ],
                          ),
                        ),
                        Builder(
                          builder: (context){
                            if(widget.userDaily.liveExams==null){
                              return SizedBox();
                            }else{
                              return ListView.builder(
                                padding: EdgeInsets.only(top: 0),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: widget.userDaily.liveExams.length,
                                itemBuilder: (context,index){
                                  return StreamBuilder(
                                    stream: LiveExamServices.getLiveExamResult(widget.userDaily.liveExams[index]),
                                    builder: (context,snapshot){
                                      APIResponse<LiveExamResult> apiResponse = snapshot.data;

                                      if(!snapshot.hasError && apiResponse != null) {
                                        LiveExamResult liveExamResult = apiResponse.data;

                                        if (liveExamResult != null) {
                                          return LiveExamResultWidget(themeProvider: themeProvider, liveExamResult: liveExamResult);

                                        }else{
                                          return SizedBox();
                                        }
                                      }else{
                                        return CardShimmer();
                                      }
                                    },
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, ChallengesPage.routeName);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Challenges",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              RightArrowWidget(),
                            ],
                          ),
                        ),
                        Builder(
                          builder: (context){
                            if(widget.userDaily.challengeExams==null){
                              return SizedBox();
                            }else{
                              return ListView.builder(
                                padding: EdgeInsets.only(top: 0),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: widget.userDaily.challengeExams.length,
                                itemBuilder: (context,index){
                                  return StreamBuilder(
                                    stream: ChallengeExamServices.getChallengeExamResult(widget.userDaily.challengeExams[index]),
                                    builder: (context,snapshot){
                                      APIResponse<ChallengeExam> apiResponse = snapshot.data;

                                      if(!snapshot.hasError && apiResponse != null) {
                                        ChallengeExam challengeExam = apiResponse.data;

                                        if (challengeExam != null) {
                                          return ChallengeExamWidget(challengeExam: challengeExam);

                                        }else{
                                          return SizedBox();
                                        }
                                      }else{
                                        return CardShimmer();
                                      }
                                    },
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, PracticeExamResultsPage.routeName);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Practice Exams",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              RightArrowWidget(
                                gradient: AppGradient.getColorGradient("default"),
                              ),
                            ],
                          ),
                        ),
                        Builder(
                          builder: (context){
                            if(widget.userDaily.practiceExams==null){
                              return SizedBox();
                            }else{
                              return ListView.builder(
                                padding: EdgeInsets.only(top: 0),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: widget.userDaily.practiceExams.length,
                                itemBuilder: (context,index){
                                  return StreamBuilder(
                                    stream: PracticeExamServices.getPracticeExamResult(widget.userDaily.practiceExams[index]),
                                    builder: (context,snapshot){
                                      APIResponse<PracticeExamResult> apiResponse = snapshot.data;

                                      if(!snapshot.hasError && apiResponse != null) {
                                        PracticeExamResult practiceExamResult = apiResponse.data;

                                        if (practiceExamResult != null) {
                                          return PracticeExamResultWidget(themeProvider: themeProvider, practiceExamResult: practiceExamResult);

                                        }else{
                                          return SizedBox();
                                        }
                                      }else{
                                        return CardShimmer();
                                      }
                                    },
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().cardColor,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: themeProvider.themeColor().smallShadow,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Time spent",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              Row(
                                children: [
                                  Icon(CupertinoIcons.timer_fill,color: themeProvider.themeColor().defaultColor,size: 23,),
                                  SizedBox(width: 5,),
                                  Text(widget.userDaily.timeSpent==null? "0":secondToString(widget.userDaily.timeSpent),style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 4,),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 7,vertical: 4),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.4),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            children: [
                              Expanded(child: Row(
                                children: [
                                  Icon(CupertinoIcons.time,color: themeProvider.themeColor().defaultColor,size: 18,),
                                  SizedBox(width: 3,),
                                  Text("Start at",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                                ],
                              )),
                              Expanded(child: Row(
                                children: [
                                  Icon(CupertinoIcons.time_solid,color: themeProvider.themeColor().defaultColor,size: 18,),
                                  SizedBox(width: 3,),
                                  Text("End at",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                                ],
                              )),
                              Expanded(child: Row(
                                children: [
                                  Icon(CupertinoIcons.timer,color: themeProvider.themeColor().defaultColor,size: 18,),
                                  SizedBox(width: 3,),
                                  Text("Time spend",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w500),),
                                ],
                              )),
                            ],
                          ),
                        ),
                        Builder(
                          builder: (context){
                            if(widget.userDaily.timeSpends==null){
                              return SizedBox();
                            }else{
                              return ListView.builder(
                                padding: EdgeInsets.only(top: 0),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: widget.userDaily.timeSpends.length,
                                itemBuilder: (context,index){
                                  return TimeSpendWidget(timeSpend: widget.userDaily.timeSpends[index],color: index%2==0? Colors.red:Colors.blue,);
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30,),
                  InkWell(
                    onTap: (){
                      Navigator.of(context).pushNamed(CourseSubjectsPage.routeName,arguments: "HSC");
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 15),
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
                                child: Image.asset(ScreenTopRightBG.getPath("default"),height: 45,)),
                          ),
                          Container(
                            height: 80,
                            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: AppGradient.getColorGradient("default"),
                                    boxShadow: themeProvider.themeColor().wideShadow,
                                  ),
                                  child:  SvgPicture.asset(HomeFeatureIcon.getPath("interactiveCourses"),color: Colors.white,height: 25,),
                                ),
                                SizedBox(width: 10,),
                                Row(
                                  children: [
                                    Text("Keep learning more topics\nto continue your progress",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                    SizedBox(width: 15,),
                                    RightArrowWidget(
                                      size: 30,
                                      gradient: AppGradient.getColorGradient("default"),),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 30,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
