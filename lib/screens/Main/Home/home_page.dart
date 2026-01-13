import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive/hive.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/ca_course_section.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/home_youtube_activity_widget.dart';
import 'package:prottoy/common/components/hsc_course_section.dart';
import 'package:prottoy/common/components/live_exam_widget.dart';
import 'package:prottoy/common/components/result_empty_widget.dart';
import 'package:prottoy/common/components/subscription_plan_card.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/select_level_dialog.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/youtube_playlist_arguments.dart';
import 'package:prottoy/models/carousel_image.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/models/crash_course.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/models/push_notificaton.dart';
import 'package:prottoy/screens/CollegeAdmission/collage_admission_page.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
import 'package:prottoy/screens/Courses/course_chapter_page.dart';
import 'package:prottoy/screens/Courses/crashCourse/crash_course_page.dart';
import 'package:prottoy/screens/Courses/math_solve_chapter_page.dart';
import 'package:prottoy/screens/Subscription/payment/app_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/services/crash_course_services.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';
import 'package:prottoy/screens/LeaderBoard/leaderboard_page.dart';
import 'package:prottoy/screens/Main/Home/home_drawer.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/Notification/notifications_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_level_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_activities_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_playlist_page.dart';
import 'package:prottoy/services/common_services.dart';
import 'package:prottoy/services/leaderboard_services.dart';
import 'package:prottoy/services/notification_services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:prottoy/services/youtube_activity_services.dart';
import 'package:provider/provider.dart';
import 'package:share/share.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with  AutomaticKeepAliveClientMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  
  ThemeProvider themeProvider;
  CurrentUserProvider currentUserProvider;
  SubscriptionProvider subscriptionProvider;
  CommonProvider commonProvider;

  @override
  void initState() {
    super.initState();
    setLevel();
  }

  void setLevel(){
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final settings = await Hive.openBox('settings');
      String selectedLevel = settings.get('selectedLevel');
      if(selectedLevel!=null && getActiveLevels().where((level) => level == selectedLevel).isNotEmpty){
        commonProvider.setSelectedLevel(selectedLevel);
      }else{
        SelectLevelDialog(context: context).showDialog(title: "Select Level");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    themeProvider = Provider.of<ThemeProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    commonProvider = Provider.of<CommonProvider>(context);
    
    return Scaffold(
      key: _scaffoldKey,
      drawer: HomeDrawer(),
      body: Column(
        children: [
          Container(
            height: 155,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("Home"),height: 170, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  right: 15,
                  child: Container(
                    width: 80,
                    height: 68,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Center(child: ClipOval(child: CachedNetworkImage(imageUrl: currentUserProvider.getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),))),
                        Positioned(
                          bottom: 0,
                          child: Container(
                            height: 30,
                            width: 80,
                            child: Stack(
                              children: [
                                SvgPicture.asset(AppSvg.getPath("profileBadgeBg"),height: 30,width: 80,),
                                Center(
                                  child: StreamBuilder(
                                      stream: UserResultServices.getUserResult(),
                                      builder: (context, snapshot) {
                                        APIResponse<UserResult> apiResponse = snapshot.data;

                                        if (!snapshot.hasError && apiResponse != null) {
                                          UserResult userResult = apiResponse.data;

                                          if (userResult != null) {
                                            return Padding(
                                              padding: const EdgeInsets.only(bottom:6.0),
                                              child: Text(getCurrentBadge(userResult.points).name,style: TextStyle(color: Colors.white, fontSize: 12,fontWeight: FontWeight.w500),),
                                            );
                                          }
                                        }

                                        return SizedBox();
                                      }
                                  )
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    )),
                ),
                Positioned(
                  top: 35,
                  right: 93,
                  child: InkWell(
                    onTap: (){
                      Navigator.of(context).pushNamed(NotificationsPage.routeName);
                    },
                    child: Stack(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 3.0,right: 7.0),
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().cardColor.withOpacity(.5),
                            shape: BoxShape.circle
                          ),
                          child: ShaderMask(
                            shaderCallback: (bounds)=> AppGradient.getColorGradient("default").createShader(bounds),
                            child: Icon(Icons.notifications,color: Colors.white,size: 27,)
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: StreamBuilder(
                            stream:NotificationServices.getNotificationSeenAt(),
                            builder: (context, snapshot){

                              if(snapshot.data == null){
                                return SizedBox();
                              }

                              DateTime lastSeen = snapshot.data;

                              if(lastSeen==null){
                                //return SizedBox();
                                return Container(
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: AppGradient.getColorGradient("default")
                                  ),
                                  child: Text("5+",style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w600),),
                                );
                              }

                              return StreamBuilder(
                                stream:  NotificationServices.getUnseenNotifications(lastSeen, 5),
                                builder: (context,snapshot){

                                  APIResponse<List<PushNotification>> apiResponse = snapshot.data;

                                  if(!snapshot.hasError && apiResponse != null) {
                                    List<PushNotification> notifications = apiResponse.data;

                                    if (notifications != null && notifications.length !=0) {
                                      return Container(
                                        padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: AppGradient.getColorGradient("default")
                                        ),
                                        child: Text("${notifications.length>9? 9:notifications.length}+",style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.w600),),
                                      );
                                    }
                                  }

                                  return SizedBox();
                                },
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                Positioned(
                  bottom: 0,
                  right: 15,
                  child: StreamBuilder(
                      stream: UserResultServices.getUserResult(),
                      builder: (context, snapshot) {
                        APIResponse<UserResult> apiResponse = snapshot.data;

                        if (!snapshot.hasError && apiResponse != null) {
                          UserResult userResult = apiResponse.data;

                          if (userResult != null) {
                            return Container(
                              height: 50,
                              width: 135,
                              child: Stack(
                                children: [
                                  Positioned(
                                    top: 12,
                                    left: 25,
                                    child: Center(
                                      child: Container(
                                        height: 27,
                                        width: 110,
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.only(left: 20,right: 5),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(7),
                                            gradient: LinearGradient(
                                                colors: [
                                                  AppColor.defaultColor,
                                                  AppColor.defaultColor.withOpacity(.7),
                                                ]
                                            )
                                        ),
                                        child: FittedBox(child: Text("${userResult.points.toStringAsFixed(1)} pts",style: TextStyle(color: Colors.white,fontSize: 13),),),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(right: 7.0),
                                    child: Image.asset(BadgeIcon.getPath(getCurrentBadge(userResult.points).name),height: 50, fit: BoxFit.fitHeight,),
                                  ),
                                ],
                              ),
                            );
                          }
                        }

                        return SizedBox();
                      }
                  ),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 110,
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
                                gradient: AppGradient.getColorGradient("default"),
                              ),
                              child: SvgPicture.asset(AppSvg.getPath("drawerIcon"),color: Colors.white,width: 17,height: 15,),
                            )
                          ),
                          SizedBox(height: 25,),
                          Text(getTimeGreeting(), style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14),),
                          SizedBox(height: 10,),
                          Text( currentUserProvider.getUser().name,softWrap: true,maxLines: 1,overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500),)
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
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        StreamBuilder(
                          stream: SubscriptionServices.getSubscriptionPlan(),
                          builder: (context,snapshot){

                            APIResponse apiResponse = snapshot.data;

                            if(snapshot.data != null && apiResponse != null) {
                              SubscriptionPlan subscriptionPlan = apiResponse.data;

                              if(subscriptionPlan!=null){
                                if(isInTrail()){

                                  //Trail Subsctiption
                                  return InkWell(
                                    onTap: (){
                                      //SubscriptionDialog(context: context).showTrialSubscriptionDialog(subscriptionPlan);
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => AppSubscriptionPaymentPage(subscriptionPlan: subscriptionPlan,offer: Offer(courseId: "app",courseName: "App",months: subscriptionPlan.appTrial.subscriptionMonth,price: subscriptionPlan.appTrial.discountPrice),)));

                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 7,vertical: 10),
                                      decoration: BoxDecoration(
                                        color: themeProvider.themeColor().cardColor.withOpacity(.7),
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: themeProvider.themeColor().smallShadow
                                      ),
                                      child: Column(
                                        children: [
                                          RichText(
                                            textAlign:  TextAlign.center,
                                            text: TextSpan(
                                                style: TextStyle(fontSize: 12,color: themeProvider.themeColor().textColor,fontFamily: "NotoSans"),
                                                children: [
                                                  TextSpan(
                                                      text: " You are within "
                                                  ),
                                                  TextSpan(
                                                    text: "${subscriptionPlan.appTrial.days}-days free",style: TextStyle(color: AppColor.red,fontSize: 14, fontWeight: FontWeight.w500),
                                                  ),
                                                  TextSpan(
                                                      text: " trial"
                                                  ),
                                                  TextSpan(
                                                    // recognizer: TapGestureRecognizer()..onTap = () {
                                                    //   Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                                                    // },
                                                    text: "\nFull app access only at ",style: TextStyle(color: AppColor.green,fontSize: 14,fontWeight: FontWeight.w500),
                                                  ),
                                                  TextSpan(
                                                    text: "${subscriptionPlan.appTrial.discountPrice}৳",style: TextStyle(color: AppColor.green,fontSize: 20,fontWeight: FontWeight.w600),
                                                  ),
                                                  // TextSpan(
                                                  //   text: "(${subscriptionPlan.appTrial.subscriptionMonth} month)",style: TextStyle(color: AppColor.green,fontSize: 10,fontWeight: FontWeight.w500),
                                                  // ),
                                                  TextSpan(
                                                    text: " (${subscriptionPlan.appTrial.days-DateTime.now().difference(currentUserProvider.getUser().createdAt).abs().inDays} days left)",style: TextStyle(color: AppColor.blue,fontSize: 14, fontWeight: FontWeight.w500),
                                                  ),
                                                ]
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Container(
                                            margin: EdgeInsets.only(right: 20),
                                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(20),
                                              gradient: AppGradientTransparent.getColorGradient("default"),
                                              //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                                            ),
                                            child: Text("Purchase Now",style: TextStyle(fontSize: 10,color: themeProvider.themeColor().textColor,fontWeight: FontWeight.w500),),
                                          )
                                        ],
                                      ),
                                    ),
                                  );

                                // }else if(!isPremiumUser()){
                                }else if(true){

                                  return StreamBuilder(
                                    stream: SubscriptionServices.getSubscriptionCourses(isFeature: true),
                                    builder: (context,snapshot){

                                      APIResponse<List<CourseSubscription>> apiResponse = snapshot.data;
                                      List<CourseSubscription> courses = apiResponse?.data??[];
                                      courses = courses.where((course) => !isCourseSubscribed(SubjectCourse(id: course.id,level: course.level,subjectId: course.subjectId,),)).toList();

                                      if(courses.isNotEmpty) {

                                        return CarouselSlider.builder(
                                          options: CarouselOptions(
                                            aspectRatio: 1600 / 370,
                                            viewportFraction: 1,
                                            initialPage: 0,
                                            enableInfiniteScroll: true,
                                            reverse: false,
                                            autoPlay: courses.length>1?true:false,
                                            autoPlayInterval: Duration(seconds: 3),
                                            autoPlayAnimationDuration: Duration(
                                                milliseconds: 800),
                                            autoPlayCurve: Curves.fastOutSlowIn,
                                            onPageChanged: null,
                                            enlargeCenterPage: true,
                                            scrollDirection: Axis.horizontal,
                                          ),
                                          itemCount: courses.length,
                                          itemBuilder: (context, index, _) {
                                            return InkWell(
                                              onTap: () async{
                                                Navigator.pushNamed(context, CourseDetailsPage.routeName,arguments: courses[index].id);
                                              },
                                              child: Container(
                                                clipBehavior: Clip.antiAlias,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(7),
                                                ),
                                                child: CachedNetworkImage(
                                                  placeholder: (context, url) =>VideoCardShimmer(),
                                                  errorWidget: (context, url, error) => SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
                                                  imageUrl: courses[index].bannerImg,
                                                  fit: BoxFit.fitWidth,
                                                ),
                                              ),
                                            );

                                          },
                                        );

                                      }

                                      return SizedBox();
                                    },
                                  );
                                }
                              }
                            }

                            return SizedBox();
                          },
                        ),

                        SizedBox(height: 20,),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Row(
                              //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                              //   children: [
                              //     HomeFeatureContainer(
                              //       title: "Interactive Courses",
                              //       iconName: "interactiveCourses",
                              //       shadowColor: Color(0xFF388499).withOpacity(.5),
                              //       gradient: LinearGradient(
                              //           begin: Alignment.topLeft,
                              //           end: Alignment.bottomRight,
                              //           colors: [
                              //             Color(0xFF85D8CE),
                              //             Color(0xFF6CBDBD),
                              //             Color(0xFF53A2AC),
                              //             Color(0xFF3A869A),
                              //             Color(0xFF216B89),
                              //             Color(0xFF09537C),
                              //           ]
                              //       ),
                              //       onTap: (){
                              //         Navigator.of(context).pushNamed(CourseSubjectsPage.routeName,arguments: "HSC");
                              //       },
                              //     ),
                              //
                              //   ],
                              // ),
                              Row(
                                children: [
                                  Expanded(child: Text("Interactive Courses",style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18,fontWeight: FontWeight.w600))),
                                  InkWell(
                                    onTap: (){
                                      SelectLevelDialog(context: context).showDialog(title:"Select Level");
                                    },
                                    child: Container(
                                      padding: EdgeInsets.only(top: 5,bottom: 5,left: 15,right: 7),
                                      constraints: BoxConstraints(
                                        minWidth: 100
                                      ),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          gradient: AppGradient
                                              .getColorGradient("default"),
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      child: Row(
                                        children: [
                                          Text("${commonProvider.selectedLevel}",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 15),),
                                          Icon(Icons.arrow_drop_down_sharp,color: Colors.white,),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 10,),
                              if(commonProvider.selectedLevel == "HSC") HSCCourseSection(themeProvider: themeProvider),
                              if(commonProvider.selectedLevel == "CollegeAdmission")  CACourseSection(themeProvider: themeProvider),
                            ],
                          ),
                        ),
                        SizedBox(height: 20,),
                        Text("College Admission", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                        SizedBox(height: 12,),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(CollageAdmissionPage.routeName);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 0),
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
                                      child: Image.asset(ScreenTopRightBG.getPath("SSC"),height: 45,)),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 10,
                                  child:  SvgPicture.asset(AppSvg.getPath("interactive-courses"),color: themeProvider.themeColor().defaultColor,height: 50,),
                                ),
                                Container(
                                  height: 80,
                                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(13),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: AppGradient.getColorGradient("SSC"),
                                          boxShadow: themeProvider.themeColor().wideShadow,
                                        ),
                                        child:  SvgPicture.asset(AppSvg.getPath("ssc"),color: Colors.white,height: 29,),
                                      ),
                                      SizedBox(width: 15,),
                                      Row(
                                        children: [
                                          Text("Prepare for \nCollege Admission",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                          SizedBox(width: 15,),
                                          RightArrowWidget(
                                            size: 30,
                                            gradient: AppGradient.getColorGradient("SSC"),),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        LiveExamWidget(themeProvider: themeProvider),
                        SizedBox(height: 25,),

                        StreamBuilder(
                          stream: CrashCourseServices.getCrashCourses(),
                          builder: (context,snapshot){

                            APIResponse<List<CrashCourse>> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              List<CrashCourse> courses = apiResponse.data;

                              if(courses!=null && courses.isNotEmpty){
                                return Column(
                                  children: courses.map((course) {
                                    return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text( "${course.title}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                                      SizedBox(height: 12,),
                                      InkWell(
                                        onTap: () {
                                          Navigator.of(context).pushNamed(CrashCoursePage.routeName,arguments: course);
                                        },
                                        child: Container(
                                          margin: EdgeInsets.symmetric(vertical: 0),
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
                                                    child: Image.asset(ScreenTopRightBG.getPath(course.type),height: 45,)),
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(left: 10,right: 15,),
                                                child: Row(
                                                  children: [
                                                    Container(padding: EdgeInsets.only(top: 5),child: Image.asset(LevelIcon.getPath(course.type),height: 75,)),
                                                    SizedBox(width: 5,),
                                                    Expanded(
                                                      child: Row(
                                                        children: [
                                                          Expanded( flex: 1,child: Text("${course.subTitle}",style: TextStyle(color: themeProvider.isLightTheme? AppColor.green: AppColor.greenLight,fontSize: 11,fontWeight: FontWeight.w600),)),
                                                          SizedBox(width: 15,),
                                                          RightArrowWidget(
                                                            size: 30,
                                                            gradient: AppGradient.getColorGradient(course.type),),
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
                                      SizedBox(height: 30,),
                                    ],
                                  );
                                  }).toList(),
                                );
                              }else{
                                return SizedBox();
                              }

                            }else{
                              return SizedBox();
                            }
                          },
                        ),
                        if(commonProvider.selectedLevel != "CollegeAdmission") Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text("More",style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18,fontWeight: FontWeight.w600)),
                            SizedBox(height: 10,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                HomeFeatureContainer(
                                  title: "Test Yourself",
                                  iconName: "testYourself",
                                  shadowColor: Color(0xFF76BDE4).withOpacity(.5),
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFFAED6F7),
                                        Color(0xFF459ECE),
                                        Color(0xFF1985DD),
                                      ]
                                  ),
                                  onTap: (){
                                    Navigator.of(context).pushNamed(ExamPage.routeName,arguments: "HSC");
                                  },
                                ),
                                HomeFeatureContainer(

                                  title: "Question Bank",
                                  iconName: "questionBank",
                                  shadowColor: Color(0xFFE16966).withOpacity(.5),
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Color(0xFFCA5450),
                                        Color(0xFFDE6262),
                                        Color(0xFFEB8473),
                                        Color(0xFFF2967B),
                                        Color(0xFFF8A784),
                                        Color(0xFFFFB88C),
                                      ]
                                  ),
                                  onTap: (){
                                    Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName);
                                  },
                                ),
                                HomeFeatureContainer(

                                  title: "Live Class",
                                  iconName: "onlineTutor",
                                  shadowColor: Color(0xFFF7A637).withOpacity(.5),
                                  gradient: LinearGradient(
                                      begin: Alignment.bottomLeft,
                                      end: Alignment.topRight,
                                      colors: [
                                        Color(0xFFF49200),
                                        Color(0xFFFFC783),
                                      ]
                                  ),
                                  onTap: (){
                                    Navigator.of(context).pushNamed(OnlineTutorPage.routeName);
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: 30,),
                          ],
                        ),

                        StreamBuilder(
                          stream: SubscriptionServices.getOffers(),
                          builder: (context,snapshot){

                            APIResponse<List<Offer>> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              List<Offer> offers = apiResponse.data;

                              if(offers!=null && offers.isNotEmpty){

                                return Container(
                                  margin: EdgeInsets.only(top: 10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text("Offers", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 18, fontWeight: FontWeight.w500),),
                                      SizedBox(height: 5,),
                                      Column(
                                        children: offers.map((offer){
                                          return SubscriptionOfferCard(offer: offer, themeProvider: themeProvider);
                                        }).toList(),
                                      ),
                                      SizedBox(height: 30,),
                                    ],
                                  ),
                                );

                              }else{
                                return SizedBox();
                              }

                            }else{
                              return SizedBox();
                            }
                          },
                        ),
                        Text( "Leaderboard", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                        SizedBox(height: 12,),
                        InkWell(
                          onTap: (){
                            Navigator.of(context).pushNamed(LeaderBoardPage.routeName);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 0),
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
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text("This month",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 11),),
                                              SizedBox(height: 5,),
                                              Container(
                                                padding: EdgeInsets.all(15),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  gradient: AppGradient.getColorGradient("default"),
                                                  boxShadow: themeProvider.themeColor().wideShadow,
                                                ),
                                                child:  SvgPicture.asset(AppSvg.getPath("trophy"),color: Colors.white,height: 25,),
                                              ),
                                            ],
                                          ),
                                          SizedBox(width: 10,),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                StreamBuilder(
                                                    stream: MonthlyServices.getUserMonthly(DateTime.now()),
                                                    builder: (context, snapshot) {
                                                      APIResponse<UserMonthly> apiResponse = snapshot.data;

                                                      if (!snapshot.hasError && apiResponse != null) {
                                                        UserMonthly userRank = apiResponse.data;

                                                        if (userRank != null) {
                                                          return Row(
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              Text("${userRank.points.toStringAsFixed(2)} pts",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),
                                                              if(userRank.rank!=0)Row(
                                                                children: [
                                                                  Container(
                                                                    margin: EdgeInsets.symmetric(horizontal: 10),
                                                                    width: 2,
                                                                    height: 17,
                                                                    color: themeProvider.themeColor().defaultColor,
                                                                  ),
                                                                  Text("Rank: ${userRank.rank}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500),),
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
                                                SizedBox(height: 10,),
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
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        Text( "Subscription Plan", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                        SizedBox(height: 12,),
                        InkWell(
                          onTap: (){
                            Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                          },
                          child: Container(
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
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 0),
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
                                          Text("পাঠ্যবইয়ের সকল সমস্যার সমাধান\nSee our course plans",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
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
                        SizedBox(height: 30,),
                        Text( "Learn With Fun", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                        SizedBox(height: 12,),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).pushNamed(YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "Learn With Fun",playListId: "PLRodLxZ-JRYHW5-wegvdJ13sJdlB2YonM"));
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 0),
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
                                Positioned(
                                  bottom: 0,
                                  right: 10,
                                  child:  SvgPicture.asset(AppSvg.getPath("learnWithFun"),height: 60,),
                                ),
                                Container(
                                  height: 80,
                                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: AppGradient.getColorGradient("blue"),
                                          boxShadow: themeProvider.themeColor().wideShadow,
                                        ),
                                        child:  SvgPicture.asset(DrawerSvg.getPath("game"),color: Colors.white,height: 27,),
                                      ),
                                      SizedBox(width: 15,),
                                      Row(
                                        children: [
                                          Text("Learn more than that\nlies in your textbooks",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                          SizedBox(width: 15,),
                                          RightArrowWidget(
                                            size: 30,
                                            gradient: AppGradient.getColorGradient("blue"),),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        Column(
                          children: [
                            InkWell(
                              onTap: (){
                                Navigator.pushNamed(context, YoutubeActivitiesPage.routeName);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text("Prottoy’s Corner",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 19,fontWeight: FontWeight.w500),),
                                  RightArrowWidget(),
                                ],
                              ),
                            ),
                            SizedBox(height: 10,),
                            StreamBuilder(
                              stream: YoutubeActivityServices.getYoutubeActivities(5),
                              builder: (context,snapshot){

                                APIResponse<List<YoutubeVideo>> apiResponse = snapshot.data;

                                if(!snapshot.hasError && apiResponse != null) {
                                  List<YoutubeVideo> youtubeActivities = apiResponse.data;

                                  if(youtubeActivities!=null){

                                    return  Container(
                                      height: 200*(9/16)+45,
                                      child: ListView.separated(
                                        separatorBuilder: (context,index)=>SizedBox(width: 10,),
                                        scrollDirection: Axis.horizontal,
                                        itemCount: youtubeActivities.length,
                                        itemBuilder: (context,index){
                                          return HomeYoutubeActivityWidget(youtubeActivity: youtubeActivities[index]);
                                        },
                                      ),
                                    );

                                  }
                                }

                                return SizedBox();
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 30,),
                        Text( "Refer Your Friends", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),),
                        SizedBox(height: 12,),
                        InkWell(
                          onTap: () async{
                            final RenderBox box = context.findRenderObject();
                            await Share.share("দেখে শেখার এক নতুন জগৎ\n\nDownload the app: https://play.google.com/store/apps/details?id=bd.com.prottoy\n\nVisit our website: https://prottoy.com.bd/\n\nSubscribe to our channel: https://www.youtube.com/c/Prottoylearninghub",
                                subject: "Prottoy App",
                                sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(vertical: 0),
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
                                      child: Image.asset(ScreenTopRightBG.getPath("referFriend"),height: 45,)),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 10,
                                  child:  SvgPicture.asset(AppSvg.getPath("refer-friend"),height: 65,),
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
                                          gradient: AppGradient.getColorGradient("Physics-I"),
                                          boxShadow: themeProvider.themeColor().wideShadow,
                                        ),
                                        child:  SvgPicture.asset(AppSvg.getPath("refer-user"),color: Colors.white,height: 25,),
                                      ),
                                      SizedBox(width: 15,),
                                      Row(
                                        children: [
                                          Text("Share the Prottoy App\nwith your friends",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                          SizedBox(width: 15,),
                                          RightArrowWidget(
                                            size: 30,
                                            gradient: AppGradient.getColorGradient("Physics-I"),),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 50,),
                  StreamBuilder(
                    stream: CommonServices.getCarouselImages(),
                    builder: (context,snapshot){

                      APIResponse<List<CarouselImage>> apiResponse = snapshot.data;

                      if(true) {

                        List<CarouselImage> carouselImages = apiResponse?.data??[];

                        if(true) {

                          carouselImages.sort((carouselImage1,carouselImage2)=>carouselImage1.serialNumber>carouselImage2.serialNumber?1:0);

                          return CarouselSlider.builder(
                            options: CarouselOptions(
                              aspectRatio: 19 / 9,
                              viewportFraction: 0.8,
                              initialPage: 0,
                              enableInfiniteScroll: true,
                              reverse: false,
                              autoPlay: true,
                              autoPlayInterval: Duration(seconds: 3),
                              autoPlayAnimationDuration: Duration(
                                  milliseconds: 800),
                              autoPlayCurve: Curves.fastOutSlowIn,
                              onPageChanged: null,
                              enlargeCenterPage: true,
                              scrollDirection: Axis.horizontal,
                            ),
                            itemCount: carouselImages.length+1,
                            itemBuilder: (context, index, _) {
                              if(index == carouselImages.length){
                                return InkWell(
                                  onTap: () async{
                                    const url = 'https://www.facebook.com/prottoy.com.bd';
                                    if (await canLaunch(url)) {
                                      await launch(url);
                                    }
                                  },
                                  child: Container(
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      color: themeProvider
                                          .themeColor()
                                          .defaultColor
                                          .withOpacity(.15),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.getPath("logo"), height: 65,),
                                        SizedBox(height: 5,),
                                        Text("Prottoy",
                                          style: TextStyle(color: themeProvider
                                              .themeColor()
                                              .defaultColor,
                                              fontSize: 25,
                                              fontWeight: FontWeight.w500),),
                                        SizedBox(height: 10,),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text("Click",
                                              style: TextStyle(color: themeProvider
                                                  .themeColor()
                                                  .defaultColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400),),
                                            Container(
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 10),
                                              width: 1.5,
                                              height: 17,
                                              color: themeProvider
                                                  .themeColor()
                                                  .defaultColor,
                                            ),
                                            Text("Learn",
                                              style: TextStyle(color: themeProvider
                                                  .themeColor()
                                                  .defaultColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400),),
                                            Container(
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 10),
                                              width: 1.5,
                                              height: 17,
                                              color: themeProvider
                                                  .themeColor()
                                                  .defaultColor,
                                            ),
                                            Text("Excel",
                                              style: TextStyle(color: themeProvider
                                                  .themeColor()
                                                  .defaultColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400),),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              return InkWell(
                                onTap: () async{
                                  String url = carouselImages[index].clickUrl;
                                  if (await canLaunch(url)) {
                                    await launch(url);
                                  }
                                },
                                child: Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: CachedNetworkImage(
                                    placeholder: (context, url) =>VideoCardShimmer(),
                                    errorWidget: (context, url, error) => SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
                                    imageUrl: carouselImages[index].imageUrl,
                                    fit: BoxFit.cover,
                                    width: MediaQuery.of(context).size.width-20,
                                    height: (MediaQuery.of(context).size.width-20)*(9/16),
                                  ),
                                ),
                              );
                            },
                          );
                        }

                      }

                      return SizedBox();
                    },
                  ),
                  SizedBox(height: 80,),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive =>true;
}


