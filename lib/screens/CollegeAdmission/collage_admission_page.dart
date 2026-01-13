import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/ca_course_section.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/home_youtube_activity_widget.dart';
import 'package:prottoy/common/components/live_model_exams_widget.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/dialogs/select_offline_center_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/common/youtube_api/youtube_api.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/youtube_playlist_arguments.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_adimission_course_subjects_page.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_subject_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_playlist_page.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:provider/provider.dart';

class CollageAdmissionPage extends StatefulWidget {
  static const String routeName = "CollageAdmissionPage";
  @override
  _CollageAdmissionPageState createState() => _CollageAdmissionPageState();
}

class _CollageAdmissionPageState extends State<CollageAdmissionPage> {
  ThemeProvider themeProvider;

  Widget offlineCenterWidget;

  void selectOfflineCenter(){
    if(isCourseSubscribed(SubjectCourse(id: "subjectId",level: "CollegeAdmission", name: "College Admission"))){

      CollegeAdmissionCourseServices.getCollegeAdmissionOfflineCenter(CurrentUserProvider().getUser().uid).listen((userCenter) {
        if(userCenter.data != null){
          SubscriptionServices.getSubscriptionCourse("CollegeAdmission").listen((response) {
            if(response.data!=null && response.data.isOfflineActive){
              WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                offlineCenterWidget = InkWell(
                  onTap: (){
                    SelectOfflineCenterDialog(context: context).showDialog(course: response.data);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: themeProvider.themeColor().cardColor,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: themeProvider.themeColor().smallShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text("Your Offline Exam Center",style: TextStyle(fontWeight: FontWeight.w600),),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("${userCenter.data.offlineCenter??"Not Selected"}",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 18,fontWeight: FontWeight.w600),),
                            EditWidget(onTap: null,size: 25,)
                          ],
                        )
                      ],
                    ),
                  ),
                );

                setState(() {});
              });
            }
          });
        }
      });
    }
  }

  @override
  void initState() {
    selectOfflineCenter();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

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
                  child: Image.asset(ScreenTopRightBG.getPath("SSC"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("ssc"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Collage Admission", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if(offlineCenterWidget!=null)offlineCenterWidget,
                    CACourseSection(themeProvider: themeProvider),
                    SizedBox(height: 40,),
                    Text("Live Model Test",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    LiveModelExamsWidget(themeProvider: themeProvider,level: "CollegeAdmission",),
                    SizedBox(height: 40,),
                    Column(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "কলেজ ভর্তি পরীক্ষার প্রস্তুতি",playListId: "PLRodLxZ-JRYEhUu77eDMqYDGezwlb7Lby"));
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("কলেজ ভর্তি পরীক্ষার প্রস্তুতি",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                              RightArrowWidget(),
                            ],
                          ),
                        ),
                        SizedBox(height: 10,),
                        FutureBuilder(
                          future: YTAPIV3("AIzaSyCpY7S_LIOb1hJVqEvIC39quADmyL3ii68", maxResults: 5).getPlaylistItems("PLRodLxZ-JRYEhUu77eDMqYDGezwlb7Lby"),
                          builder: (context,snapshot){

                            List<YT_API> ytResult = snapshot.data;

                            if(ytResult != null && ytResult.isNotEmpty) {

                                return  Container(
                                  height: 200*(9/16)+45,
                                  child: ListView.separated(
                                    separatorBuilder: (context,index)=>SizedBox(width: 10,),
                                    scrollDirection: Axis.horizontal,
                                    itemCount: ytResult.length,
                                    itemBuilder: (context,index){
                                      return HomeYoutubeActivityWidget(youtubeActivity: YoutubeVideo(date: null,title: ytResult[index].title,description: ytResult[index].description,videoId: ytResult[index].videoId),);
                                    },
                                  ),
                                );

                            }

                            return SizedBox();
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 30,),
                    Column(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "নটরডেম কথন",playListId: "PLRodLxZ-JRYHpiU_HcagvfrPnL_2vupQ4"));
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("নটরডেম কথন",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                              RightArrowWidget(),
                            ],
                          ),
                        ),
                        SizedBox(height: 10,),
                        FutureBuilder(
                          future: YTAPIV3("AIzaSyCpY7S_LIOb1hJVqEvIC39quADmyL3ii68", maxResults: 5).getPlaylistItems("PLRodLxZ-JRYHpiU_HcagvfrPnL_2vupQ4"),
                          builder: (context,snapshot){

                            List<YT_API> ytResult = snapshot.data;

                            if(ytResult != null && ytResult.isNotEmpty) {

                              return  Container(
                                height: 200*(9/16)+45,
                                child: ListView.separated(
                                  separatorBuilder: (context,index)=>SizedBox(width: 10,),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: ytResult.length,
                                  itemBuilder: (context,index){
                                    return HomeYoutubeActivityWidget(youtubeActivity: YoutubeVideo(date: null,title: ytResult[index].title,description: ytResult[index].description,videoId: ytResult[index].videoId),);
                                  },
                                ),
                              );


                            }

                            return SizedBox();
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 35,),
                    Center(
                      child: InkWell(
                        onTap: (){
                          Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                        },
                        child: Container(
                          width: 220,
                          height: 42,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: AppGradient.getColorGradient("default")
                          ),
                          child: Center(child: Text("Purchase Now",style: TextStyle(color: Colors.white, fontSize: 17,fontWeight: FontWeight.w500),)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

