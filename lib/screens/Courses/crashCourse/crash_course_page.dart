import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/card_shimmer.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/subscription_dialog.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:prottoy/screens/Courses/crashCourse/crash_course_registration_dialog.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/course_content.dart';
import 'package:prottoy/models/course_register_user.dart';
import 'package:prottoy/models/live_class.dart';
import 'package:prottoy/models/live_exam.dart';
import 'package:prottoy/models/crash_course.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/Courses/crashCourse/pdf_viewer_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_level_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_subject_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_player_page.dart';
import 'package:prottoy/services/live_class_services.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:prottoy/services/crash_course_services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CrashCoursePage extends StatefulWidget {
  static const String routeName = "CrashCoursePage";

  final CrashCourse course;

  const CrashCoursePage({Key key, this.course}) : super(key: key);

  @override
  _CrashCoursePageState createState() => _CrashCoursePageState();
}

class _CrashCoursePageState extends State<CrashCoursePage> {
  ThemeProvider themeProvider;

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
                  child: Image.asset(ScreenTopRightBG.getPath(widget.course.type),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient(widget.course.type),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("${widget.course.title}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 50,
                  right: 15,
                  child: InkWell(
                    onTap: () async{
                      const url = 'https://www.facebook.com/groups/255209352252874';
                      if (await canLaunch(url)) {
                        await launch(url);
                      }
                    },
                    child: Container(
                        padding: EdgeInsets.only(left: 15,right: 15,top: 4,bottom: 6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            gradient: AppGradient.getColorGradient("${widget.course.type}")
                        ),
                        child: Text("Join Study Group",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13,fontWeight:FontWeight.w700))
                    )
                  ),
                )
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if(widget.course.surveyLink != null && widget.course.surveyLink.isNotEmpty) InkWell(
                    onTap: () async{
                      String url = this.widget.course.surveyLink;
                      if (await canLaunch(url)) {
                        await launch(url);
                      } else {
                        //throw 'Could not launch $url';
                      }
                    },
                    child: Container(
                      constraints: BoxConstraints(minHeight: 60),
                      margin: EdgeInsets.only(top: 5,bottom: 25,left: 15,right: 15),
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
                                child: Image.asset(ScreenTopRightBG.getPath(this.widget.course.type),height: 45,)),
                          ),
                          Container(
                            constraints: BoxConstraints(minHeight: 60),
                            padding: EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 5),
                            alignment: Alignment.center,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(flex:3, child: Center(child: Text("${this.widget.course.surveyButtonText}",style: TextStyle(color: themeProvider.isLightTheme? AppColor.green: AppColor.greenLight,fontSize: 13,fontWeight: FontWeight.w500),))),
                                SizedBox(width: 15,),
                                Expanded(
                                  flex: 1,
                                  child: RightArrowWidget(
                                    size: 30,
                                    gradient: AppGradient.getColorGradient(this.widget.course.type),),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  widget.course.isComingSoon ?  Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                            SizedBox(height: 10,),
                            Text("Coming soon",style: TextStyle(fontSize: 16),),
                            if(widget.course.dateTime != null) Text("Will be start on ${DateFormat("dd MMMM yyyy").format(widget.course.dateTime)}",style: TextStyle(fontSize: 16),),
                            SizedBox(height: 150,),
                          ],
                        ),
                      )
                  ) : StreamBuilder(
                    stream: CrashCourseServices.getCourseContents(widget.course.id),
                    builder: (context,snapshot){

                      APIResponse<List<CourseContent>> apiResponse = snapshot.data;

                      if(!snapshot.hasError && apiResponse != null) {
                        List<CourseContent> courseContents = apiResponse.data;

                        if(courseContents!=null && courseContents.isNotEmpty){

                          //check is registered
                          return StreamBuilder(
                            stream: CrashCourseServices.getRegisteredUser(widget.course.id),
                            builder: (context,AsyncSnapshot<APIResponse<CourseRegisterUser>> snapshot){

                              APIResponse<CourseRegisterUser> apiResponse = snapshot.data;

                              if(apiResponse != null) {

                                CourseRegisterUser courseRegisterUser = apiResponse.data;

                                bool isRegistered = courseRegisterUser !=null;

                                List<Widget> widgets = [];

                                for(int i=0; i<courseContents.length;i++){
                                  CourseContent courseContent = courseContents[i];

                                  widgets.add(
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          if(i==0 || courseContents[i].type!=courseContents[i-1].type)Container(
                                              margin: EdgeInsets.only(top: 10,left: 10),
                                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                                              child: Text("${courseContent.type}",style: TextStyle(fontSize: 14,fontWeight:FontWeight.w600))
                                          ),

                                          if(courseContent.type=="Live Exam") StreamBuilder(
                                            stream: LiveExamServices.getLiveExam(courseContent.liveExamId),
                                            builder: (context,snapshot){

                                              APIResponse<LiveExam> apiResponse = snapshot.data;

                                              if(!snapshot.hasError && apiResponse != null) {
                                                LiveExam liveExam = apiResponse.data;

                                                if(liveExam!=null){
                                                  return LiveExamCard(
                                                    themeProvider: themeProvider, liveExam: liveExam,
                                                    onTap: (){
                                                      if(isRegistered){

                                                        if(courseRegisterUser.isPaid || !courseContent.isPremium ){
                                                          liveExam.isPremium = false;
                                                          Navigator.of(context).pushNamed(LiveExamPrePage.routeName, arguments: liveExam);
                                                        }else{
                                                          SubscriptionDialog(context: context).showCrashCourseSubscriptionDialog(widget.course, courseRegisterUser);
                                                        }
                                                      }else{
                                                        showModal(context: context, builder: (context){
                                                          return CrashCourseRegistrationDialog(widget.course);
                                                        });
                                                      }
                                                    },
                                                  );
                                                }else{
                                                  return SizedBox();
                                                }

                                              }else{
                                                return Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                                  child: CardShimmer(),
                                                );
                                              }
                                            },
                                          ),

                                          if(courseContent.type=="Live Class")StreamBuilder(
                                            stream: LiveClassServices.getLiveClass(courseContent.liveClassId),
                                            builder: (context,snapshot){

                                              APIResponse<LiveClass> apiResponse = snapshot.data;

                                              if(!snapshot.hasError && apiResponse != null) {
                                                LiveClass liveClass = apiResponse.data;

                                                if(liveClass!=null){
                                                  return Container(
                                                      margin: EdgeInsets.only(left: 15,right: 15,top: 5,bottom: 15,),
                                                      child: LiveClassCard(
                                                        themeProvider: themeProvider, liveClass: liveClass,
                                                        onTap: (){
                                                          if(isRegistered){

                                                            if(courseRegisterUser.isPaid || !courseContent.isPremium ){

                                                              if(liveClass.isFinished && liveClass.videoId!=null && liveClass.videoId.isNotEmpty) {
                                                                Navigator.of(context).pushNamed(YoutubePlayerPage.routeName,arguments: YoutubeVideo(serialNumber: 1,date: liveClass.startAt,title: liveClass.title,description: liveClass.shortDescription,videoId: liveClass.videoId));
                                                              }else{

                                                                if(liveClass.classLink!=null && liveClass.classLink.trim().isNotEmpty){
                                                                  DefaultDialogs(context: context).showDialog(
                                                                      text: "Do you want to join\n${liveClass.title} class?",
                                                                      onSubmitText: "Join Now",
                                                                      onSubmit: () async {
                                                                        LiveClassServices.addStudentToLiveClass(liveClass.id);

                                                                        String url = liveClass.classLink;
                                                                        if (await canLaunch(url)) {
                                                                          await launch(url);
                                                                        } else {
                                                                          showInSnackBar(context, "The class is not live yet. Join at the mentioned time", null);
                                                                        }
                                                                      }
                                                                  );
                                                                }else{
                                                                  DefaultDialogs(context: context).showDialog(text: "The class is not live yet. Join at the mentioned time",onSubmitText: "Okay",onSubmit: (){
                                                                    Navigator.pop(context);
                                                                  });
                                                                  //showInSnackBar(context, "The class is not live yet. Join at the mentioned time", null);
                                                                }
                                                              }
                                                            }else{
                                                              SubscriptionDialog(context: context).showCrashCourseSubscriptionDialog(widget.course, courseRegisterUser);
                                                            }


                                                          }else{
                                                            // do register
                                                            showModal(context: context, builder: (context){
                                                              return CrashCourseRegistrationDialog(widget.course);
                                                            });
                                                          }
                                                        },
                                                      )
                                                  );
                                                }else{
                                                  return SizedBox();
                                                }

                                              }else{
                                                return Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                                  child: CardShimmer(),
                                                );
                                              }
                                            },
                                          ),


                                          if(courseContent.type=="Cheatsheet") InkWell(
                                            onTap: (){
                                              if(isRegistered){

                                                if(courseRegisterUser.isPaid || !courseContent.isPremium ){
                                                  if(courseContent.cheatSheetPdfLink!=null&&courseContent.cheatSheetPdfLink.trim().isNotEmpty){
                                                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>PDFViewerPage(pdfLink: courseContent.cheatSheetPdfLink, title: courseContent.cheatSheetTitle)));
                                                  }else{
                                                    DefaultDialogs(context: context).showDialog(text: "The suggestion will go live on ${DateFormat("dd MMMM, yyyy").format(courseContent.dateTime)}",onSubmitText: "Okay",onSubmit: (){
                                                      Navigator.pop(context);
                                                    });
                                                  }
                                                }else{
                                                  SubscriptionDialog(context: context).showCrashCourseSubscriptionDialog(widget.course, courseRegisterUser);
                                                }
                                              }else{
                                                showModal(context: context, builder: (context){
                                                  return CrashCourseRegistrationDialog(widget.course);
                                                });
                                              }
                                            },
                                            child: Container(
                                              constraints: BoxConstraints(minHeight: 50),
                                              width: double.infinity,
                                              margin: EdgeInsets.only(left: 15,right: 5,top: 5,bottom: 15,),
                                              padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: themeProvider.themeColor().cardColor,
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: themeProvider.themeColor().smallShadow,
                                              ),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(child: SizedBox()),
                                                      Container(
                                                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),
                                                          decoration: BoxDecoration(
                                                              color: Colors.white.withOpacity(.9),
                                                              borderRadius: BorderRadius.circular(10),
                                                              gradient: AppGradient.getColorGradient('green')
                                                          ),
                                                          child: Text("${courseContent.dateTime != null? DateFormat("dd MMMM, yyyy").format(courseContent.dateTime):""}", style: TextStyle(color: Colors.black,fontSize: 10,fontWeight:FontWeight.w700))),
                                                    ],
                                                  ),
                                                  SizedBox(height:7,),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(15),
                                                        margin: EdgeInsets.only(bottom: 5,right: 5),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          gradient: AppGradient.getColorGradient("default"),
                                                          boxShadow: themeProvider.themeColor().wideShadow,
                                                        ),
                                                        child:  SvgPicture.asset(DrawerSvg.getPath("myRoutine"),color: Colors.white,height: 30,),
                                                      ),
                                                      SizedBox(width: 5,),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text("${courseContent.cheatSheetTitle}", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w600),),
                                                            SizedBox(height: 5,),
                                                            Text("${courseContent.cheatSheetSubTitle}", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 12),),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Container(
                                                          width: 55,
                                                          alignment: Alignment.center,
                                                          child: Text(courseContent.isPremium?  "Premium" : "Free",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontWeight: FontWeight.w600,fontSize: 12),)
                                                      ),
                                                      Container(
                                                          padding: EdgeInsets.only(left: 15,right: 15,top: 2,bottom: 5),
                                                          decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(5),
                                                              gradient: AppGradient.getColorGradient("default")
                                                          ),
                                                          child: Text("${courseContent.cheatSheetPdfLink!=null && courseContent.cheatSheetPdfLink.isNotEmpty? "PDF View":"Upcoming"}",style: TextStyle(color: Colors.black,fontSize: 12,fontWeight:FontWeight.w700))
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),

                                        ],
                                      )
                                  );
                                }



                                return Column(
                                  children: widgets,
                                );


                              }else{
                                return SizedBox();
                              }
                            },
                          );

                        }else{
                          return Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                                ],
                              )
                          );
                        }

                      }else{
                        return SpinKitCircle(color: AppColor.green,);
                      }
                    },
                  ),
                  SizedBox(height: 40,),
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
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(child: Text("Learn from the best instructors with our recorded classes",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),)),
                                      SizedBox(width: 15,),
                                      RightArrowWidget(
                                        size: 30,
                                        gradient: AppGradient.getColorGradient("default"),),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  InkWell(
                    onTap: (){

                      if(["HSC","Varsity","Engineering","Medical"].contains("${widget.course.type}")) {
                        Navigator.of(context).pushNamed(QuestionBankSubjectPage.routeName,arguments: "${widget.course.type}");
                      }else{
                        Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName);
                      }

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
                                child: Image.asset(ScreenTopRightBG.getPath("questionBank"),height: 45,)),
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
                                    gradient: AppGradient.getColorGradient("questionBank"),
                                    boxShadow: themeProvider.themeColor().wideShadow,
                                  ),
                                  child:  SvgPicture.asset(HomeFeatureIcon.getPath("questionBank"),color: Colors.white,height: 25,),
                                ),
                                SizedBox(width: 10,),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(child: Text("Practice previous year question papers in our Online Qs. Bank",style: TextStyle(color: AppColor.red,fontSize: 13,fontWeight: FontWeight.w500),)),
                                      SizedBox(width: 15,),
                                      RightArrowWidget(
                                        size: 30,
                                        gradient: AppGradient.getColorGradient("questionBank"),),
                                    ],
                                  ),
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
            )
          )
        ],
      ),
    );
  }
}