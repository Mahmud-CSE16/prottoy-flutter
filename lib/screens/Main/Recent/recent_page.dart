import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/challenge_exam_widget.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/live_exam_result_widget.dart';
import 'package:prottoy/common/components/live_exam_widget.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/screens/Exam/live_exam_list_page.dart';
import 'package:prottoy/common/components/practice_exam_result_widget.dart';
import 'package:prottoy/common/components/watched_video_widget_card.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/challenge_exam.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/models/watched_video.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:prottoy/screens/Main/Home/home_drawer.dart';
import 'package:prottoy/screens/Main/Recent/challenges_page.dart';
import 'package:prottoy/screens/Main/Recent/practice_exam_results_page.dart';
import 'package:prottoy/screens/Main/Recent/recent_watched_videos_page.dart';
import 'package:prottoy/services/challenge_exam_services.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:prottoy/services/practice_exam_services.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

import 'live_exam_results_page.dart';

class RecentPage extends StatefulWidget {
  @override
  _RecentPageState createState() => _RecentPageState();
}

class _RecentPageState extends State<RecentPage> with  AutomaticKeepAliveClientMixin{

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: HomeDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("progress"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 70,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                              onTap:() => _scaffoldKey.currentState.openDrawer(),
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color:  themeProvider.themeColor().defaultColor,
                                    gradient: AppGradient.getColorGradient("default")
                                ),
                                child: SvgPicture.asset(AppSvg.getPath("drawerIcon"),color: Colors.white,width: 17,height: 15,),
                              )
                          ),
                          SizedBox(height: 15,),
                          Text("Recent Activity", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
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
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20,),
                  Container(margin: EdgeInsets.symmetric(horizontal: 15),child: LiveExamWidget(themeProvider: themeProvider)),
                  SizedBox(height: 20,),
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
                  StreamBuilder(
                      stream: UserResultServices.getUserResult(),
                      builder: (context, snapshot) {
                        APIResponse<UserResult> apiResponse = snapshot.data;

                        if (!snapshot.hasError && apiResponse != null) {
                          UserResult userResult = apiResponse.data;

                          if (userResult != null && userResult.watchedVideos!=null) {

                            List<WatchedVideo> videos = userResult.watchedVideos.values.toList();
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
                        }

                        return SizedBox();
                      }
                  ),
                  SizedBox(height: 10,),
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
                        Container(
                          child: StreamBuilder(
                            stream: ChallengeExamServices.getNotAcceptedChallenges(),
                            builder: (context,snapshot){

                              APIResponse<List<ChallengeExam>> apiResponse = snapshot.data;

                              if(!snapshot.hasError && apiResponse != null) {
                                List<ChallengeExam> challenges = apiResponse.data;

                                if(challenges!=null){

                                  return ListView.builder(
                                    padding: EdgeInsets.only(top: 0),
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: challenges.length,
                                    itemBuilder: (context,index){
                                      return ChallengeExamWidget(challengeExam: challenges[index]);
                                    },
                                  );

                                }else{
                                  return SizedBox();
                                }

                              }else{
                                return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                              }
                            },
                          ),
                        )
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
                            Navigator.pushNamed(context, LiveExamResultsPage.routeName);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Live Exam Results",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 19,fontWeight: FontWeight.w500),),
                              RightArrowWidget(
                                gradient: AppGradient.getColorGradient("exam"),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5,),
                        StreamBuilder(
                          stream: LiveExamServices.getLiveExamResults(3),
                          builder: (context,snapshot){

                            APIResponse<List<LiveExamResult>> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              List<LiveExamResult> liveExamResults = apiResponse.data;

                              if(liveExamResults!=null){

                                return ListView.builder(
                                  padding: EdgeInsets.only(top: 5),
                                  itemCount: liveExamResults.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context,index){

                                    LiveExamResult liveExamResult = liveExamResults[index];
                                    return LiveExamResultWidget(themeProvider: themeProvider, liveExamResult: liveExamResult);
                                  },
                                );

                              }else{
                                return SizedBox();
                              }

                            }else{
                              return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                            }
                          },
                        )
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
                        SizedBox(height: 5,),
                        StreamBuilder(
                          stream: PracticeExamServices.getPracticeExamResults(2),
                          builder: (context,snapshot){

                            APIResponse<List<PracticeExamResult>> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              List<PracticeExamResult> practiceExamResults = apiResponse.data;

                              if(practiceExamResults!=null){

                                return ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: practiceExamResults.length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context,index){

                                    PracticeExamResult practiceExamResult = practiceExamResults[index];
                                    return PracticeExamResultWidget(themeProvider: themeProvider, practiceExamResult: practiceExamResult,);
                                  },
                                );

                              }else{
                                return SizedBox();
                              }

                            }else{
                              return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                            }
                          },
                        )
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
                  SizedBox(height: 80,)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
