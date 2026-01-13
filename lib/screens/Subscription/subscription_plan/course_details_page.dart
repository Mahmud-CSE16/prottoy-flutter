import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:marquee_widget/marquee_widget.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/subscription_plan_card.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/course_chapter.dart';
import 'package:prottoy/models/course_subscription.dart';
import 'package:prottoy/models/instructor.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
import 'package:prottoy/screens/Courses/course_chapter_page.dart';
import 'package:prottoy/screens/Courses/course_page.dart';
import 'package:prottoy/screens/Courses/math_solve_chapter_page.dart';
import 'package:prottoy/screens/Courses/math_solve_course_page.dart';
import 'package:prottoy/screens/Exam/exam_chapters_page.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_level_page.dart';
import 'package:prottoy/screens/Subscription/payment/course_subscription_payment_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/services/college_admission_course_services.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

class CourseDetailsPage extends StatefulWidget {
  static const String routeName = "CourseDetailsPage";


  CourseDetailsPage({@required this.courseId});

  final String courseId;

  @override
  _CourseDetailsPageState createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);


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
                          Text("Course Details", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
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
              child: //Subscription listener
              Column(
                children: [
                  StreamBuilder(
                    stream: SubscriptionServices.getSubscriptionCourse(widget.courseId),
                    builder: (context,snapshot){

                      APIResponse<CourseSubscription> apiResponse = snapshot.data;

                      if(snapshot.data != null && apiResponse != null) {
                        CourseSubscription course = apiResponse.data;
                         if(course!=null){
                           // SubscriptionServices.addSubscriptionCourse("HSC",course);
                           return Container(
                             padding: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.stretch,
                               children: [
                                 Container(
                                   clipBehavior: Clip.antiAlias,
                                   decoration: BoxDecoration(
                                     borderRadius: BorderRadius.circular(10)
                                   ),
                                   child: CachedNetworkImage(
                                     placeholder: (context, url) => VideoCardShimmer(),
                                     errorWidget: (context, url, error) => SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
                                     imageUrl: course.img,
                                     fit: BoxFit.cover,
                                   ),
                                 ),

                                 SizedBox(height: 10,),
                                 
                                 Column(
                                   crossAxisAlignment: CrossAxisAlignment.stretch,
                                   children: [
                                     Text("${course.name} | ${course.categoryName}", style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),),
                                     SizedBox(height: 10,),
                                     Text("${"${course.descriptionShort.replaceAll("\\n", "\n")}"}", textAlign: TextAlign.justify, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w500),),
                                     SizedBox(height: 15,),
                                     Text("এই কোর্সে যা যা থাকবে:", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                     Column(
                                       crossAxisAlignment: CrossAxisAlignment.stretch,
                                       children: course.highlights.map((highlight) => CourseHighlight(themeProvider: themeProvider, highlight: highlight)).toList(),
                                     ),
                                     SizedBox(height: 15,),
                                     if(course.isOfflineActive)Column(
                                       crossAxisAlignment: CrossAxisAlignment.stretch,
                                       children: [
                                         Column(
                                           crossAxisAlignment: CrossAxisAlignment.stretch,
                                           children: course.offlineInfos.map((info) => Column(
                                             crossAxisAlignment: CrossAxisAlignment.stretch,
                                             children: [
                                               Text(info.title, style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w600),),
                                               SizedBox(height: 3,),
                                               Text("${info.description.replaceAll("\\n", "\n")}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
                                               SizedBox(height: 15,)
                                             ],
                                           )).toList(),
                                         ),
                                         Text("অফলাইন সেন্টার সমূহঃ", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w600),),
                                         SizedBox(height: 2,),
                                         Column(
                                           crossAxisAlignment: CrossAxisAlignment.stretch,
                                           children: course.offlineCenterZones.map((zone) => OfflineExamCenters(themeProvider: themeProvider,zone: zone,)).toList(),
                                         ),
                                         SizedBox(height: 15,),
                                       ],
                                     ),
                                     Text("${course.courseId=="CH01HN"?"Chemistry ":""}Instructors", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                     SizedBox(height: 10,),
                                     Marquee(
                                       child: Row(
                                         children: course.instructors.map((instructorId) =>InstructorWidget(instructorId: instructorId,themeProvider: themeProvider)).toList(),
                                       ),
                                       direction: Axis.horizontal,
                                       textDirection : TextDirection.ltr,
                                       animationDuration: Duration(milliseconds: 5000),
                                       pauseDuration: Duration(milliseconds: 1000),
                                       directionMarguee: DirectionMarguee.TwoDirection,
                                     ),
                                     SizedBox(height: 15,),
                                     if(course.courseType == "Single") Column(
                                       crossAxisAlignment: CrossAxisAlignment.stretch,
                                       children: [
                                         Text("See Course Details", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                         SizedBox(height: 5,),
                                         StreamBuilder(
                                           stream: CourseServices.getChapters(course.subjectId),
                                           builder: (context,snapshot){

                                             APIResponse<List<CourseChapter>> apiResponse = snapshot.data;

                                             if(!snapshot.hasError && apiResponse != null) {
                                               List<CourseChapter> chapters = apiResponse.data;

                                               if(chapters != null) {
                                                 return Column(
                                                   children: [
                                                     Column(
                                                       children: chapters.sublist(0,3).map((chapter){
                                                         return Padding(
                                                           padding: const EdgeInsets.symmetric(vertical: 3),
                                                           child: CoursesChapterCard(
                                                             subject: SubjectCourse.getSubject(course.courseId),
                                                             chapter: chapter,
                                                             onTap: () {
                                                               if(course.courseId == course.subjectId){
                                                                 Navigator.of(context).pushNamed(CoursePage.routeName,arguments: CourseArguments(subject: SubjectCourse.getSubject(course.courseId),chapter: chapter));
                                                               }else{
                                                                 Navigator.of(context).pushNamed(MathSolveCoursePage.routeName,arguments: CourseArguments(subject: SubjectCourse.getSubject(course.courseId),chapter: chapter));
                                                               }
                                                             },
                                                             isDetailsHide: true,
                                                             themeProvider: themeProvider,
                                                           ),
                                                         );
                                                       }).toList(),
                                                     ),
                                                     SizedBox(height: 7,),
                                                     DefaultButton(onPressed: (){
                                                       if(course.courseId == course.subjectId){
                                                         Navigator.of(context).pushNamed(CourseChaptersPage.routeName,arguments: SubjectCourse.getSubject(course.courseId));
                                                       }else{
                                                         Navigator.of(context).pushNamed(MathSolveChaptersPage.routeName,arguments: SubjectCourse.getSubject(course.courseId));
                                                       }
                                                     }, buttonText: "See Full Course",linearGradient: AppGradient.getColorGradient(course.subjectId),)
                                                   ],
                                                 );
                                               }else{
                                                 return Center(
                                                     child: Column(
                                                       mainAxisSize: MainAxisSize.min,
                                                       children: [
                                                         SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                                                         SizedBox(height: 10,),
                                                         Text("",style: TextStyle(fontSize: 16),),
                                                         SizedBox(height: 150,),
                                                       ],
                                                     )
                                                 );
                                               }
                                             } else{
                                               return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                                             }
                                           },
                                         ),
                                         SizedBox(height: 15,),
                                       ],
                                     ),
                                     if(course.courseId == "HSC") Column(
                                       crossAxisAlignment: CrossAxisAlignment.stretch,
                                       children: [
                                          Text("See Course Details", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                          SizedBox(height: 10,),
                                          Container(
                                             // constraints: BoxConstraints(minHeight: 300),
                                             child: Wrap(
                                               alignment: WrapAlignment.center,
                                               crossAxisAlignment: WrapCrossAlignment.center,
                                               runAlignment: WrapAlignment.start,
                                               spacing: 12,
                                               runSpacing: 17,
                                               children: SubjectCourse.getSubjects("HSC Courses").map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
                                                   onTab: (){
                                                     if(isCourseSubscribed(subject)){
                                                       Navigator.of(context).pushNamed(CourseChaptersPage.routeName,arguments: subject);
                                                     }else{
                                                       Navigator.of(context).pushNamed(CourseDetailsPage.routeName,arguments: subject.id);
                                                       // Navigator.of(context).pushNamed(CourseChaptersPage.routeName,arguments: subject);
                                                     }
                                                   },
                                                   themeProvider: themeProvider)).toList(),
                                             ),
                                           ),
                                          Container(
                                             padding: EdgeInsets.symmetric(horizontal: 0),
                                             child: Column(
                                               crossAxisAlignment: CrossAxisAlignment.start,
                                               children: [
                                                 SizedBox(height: 10,),
                                                 Text("Math Solve (HSC 1st Year)", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
                                                 SizedBox(height: 10,),
                                                 Center(
                                                   child: Wrap(
                                                     alignment: WrapAlignment.center,
                                                     crossAxisAlignment: WrapCrossAlignment.center,
                                                     runAlignment: WrapAlignment.start,
                                                     spacing: 12,
                                                     runSpacing: 17,
                                                     children: SubjectCourse.getSubjects("HSC Math Solve").map((subject) => SubjectWidget(name: subject.book,iconPath: SubjectIcon.getPath(subject.name),
                                                         onTab: (){
                                                           if(isCourseSubscribed(subject)){
                                                             Navigator.of(context).pushNamed(MathSolveChaptersPage.routeName,arguments: subject);
                                                           }else{
                                                             // Navigator.of(context).pushNamed(MathSolveChaptersPage.routeName,arguments: subject);
                                                             Navigator.of(context).pushNamed(CourseDetailsPage.routeName,arguments: subject.id);
                                                           }
                                                         },
                                                         themeProvider: themeProvider)).toList(),
                                                   ),
                                                 ),
                                               ],
                                             ),
                                           ),
                                         SizedBox(height: 20,),
                                       ],
                                     ),
                                     if(course.courseId == "CollegeAdmission") StreamBuilder(
                                       stream: CollegeAdmissionCourseServices.getCollegeAdmissionCourseSubjects(),
                                       builder: (context,snapshot){

                                         APIResponse<List<CollegeAdmissionCourse>> apiResponse = snapshot.data;

                                         if(!snapshot.hasError && apiResponse != null) {
                                           List<CollegeAdmissionCourse> subjects = apiResponse.data;

                                           if(subjects != null) {
                                             return Column(
                                               crossAxisAlignment: CrossAxisAlignment.stretch,
                                               children: [
                                                 Text("See Course Details", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                                 SizedBox(height: 10,),
                                                 Wrap(
                                                   alignment: WrapAlignment.center,
                                                   crossAxisAlignment: WrapCrossAlignment.center,
                                                   runAlignment: WrapAlignment.center,
                                                   spacing: 12,
                                                   runSpacing: 17,
                                                   children: subjects.map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
                                                       onTab: (){
                                                         // if(isCourseSubscribed(SubjectCourse(id: subject.id,level: "CollegeAdmission",name: subject.name))){
                                                           Navigator.of(context).pushNamed(CollegeAdmissionCoursePage.routeName,arguments: subject);
                                                         // }else{
                                                         //   Navigator.of(context).pushNamed(CourseDetailsPage.routeName,arguments: "CollegeAdmission");
                                                         // }
                                                       },
                                                       themeProvider: themeProvider)).toList(),
                                                 ),
                                                 SizedBox(height: 20,),
                                               ],
                                             );
                                           }else{
                                             return SizedBox();
                                           }
                                         } else{
                                           return SizedBox();
                                         }
                                       },
                                     ),
                                     if(course.courseId != "CollegeAdmission")Column(
                                       crossAxisAlignment: CrossAxisAlignment.stretch,
                                       children: [
                                         Text("More you will get", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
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
                                                 if(course.courseType == "Single"){
                                                   Navigator.of(context).pushNamed(ExamChaptersPage.routeName,arguments:  SubjectCourse.getSubject(course.subjectId));
                                                 }else if(course.courseId == "HSC"){
                                                   Navigator.of(context).pushNamed(ExamPage.routeName,arguments: "HSC");
                                                 }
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
                                                 if(course.courseType == "Single"){
                                                   Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName,arguments: SubjectCourse.getSubject(course.subjectId));
                                                 }else if(course.courseId == "HSC"){
                                                   Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName);
                                                 }
                                                 //Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName);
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
                                         SizedBox(height: 15,),
                                       ],
                                     ),
                                     Text("Know More", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                     SizedBox(height: 5,),
                                     CourseInDetails(themeProvider: themeProvider, title: "কোর্স সম্পর্কে বিস্তারিত", description: course.descriptionOne,initExpanded: true,),
                                     CourseInDetails(themeProvider: themeProvider, title: "কোর্সটি যাদের জন্য", description: course.descriptionTwo),
                                     CourseInDetails(themeProvider: themeProvider, title: "কোর্সের মূল্য ও মেয়াদ ", description: course.descriptionThree),
                                     CourseInDetails(themeProvider: themeProvider, title: "কোর্স যেভাবে কিনবেন", description: course.descriptionHowTo),
                                     // SizedBox(height: 15,),
                                     // Text("Notice:", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                     // SizedBox(height: 5,),
                                     // Text("${course.notice}", textAlign: TextAlign.justify, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w500),),
                                   ],
                                 ),
                                 SizedBox(height: 20,),
                                 Text("Contact Us:", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                 SizedBox(height: 5,),
                                 InkWell(onTap: ()async{
                                   const url = 'https://wa.me/+8801300501395';
                                   if (await canLaunch(url)) {
                                     await launch(url);
                                   }
                                 },child: Container(
                                   margin: EdgeInsets.symmetric(horizontal: 20),
                                   padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                                   decoration: BoxDecoration(
                                     borderRadius: BorderRadius.circular(10),
                                     border: Border.all(color: themeProvider.themeColor().defaultColor,width: 1.5)
                                   ),
                                   child: Row(
                                     children: [
                                       SvgPicture.asset(AppSvg.getPath("whatsApp"),height: 30,),
                                       SizedBox(width: 15,),
                                       Expanded(child: Center(child: Text("WhatsApp at 01300501395",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 15,fontWeight: FontWeight.w700),))),
                                     ],
                                   ),
                                 )),
                                 SizedBox(height: 20,),
                                 Text("Pricing", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7), fontSize: 19, fontWeight: FontWeight.w500),),
                                 SizedBox(height: 10,),
                                 StreamBuilder(
                                   stream: SubscriptionServices.getSubscriptionPlan(),
                                   builder: (context,snapshot){

                                     APIResponse apiResponse = snapshot.data;

                                     if(snapshot.data != null && apiResponse != null) {
                                       SubscriptionPlan subscriptionPlan = apiResponse.data;

                                       if(subscriptionPlan!=null){
                                         return  InkWell(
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
                                                           Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             mainAxisAlignment: MainAxisAlignment.center,
                                                             children: [
                                                               Text("Full HSC 1st Year course for\n6 months",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w600),),
                                                               Text("${subscriptionPlan.app.priceHalfYearly}tk only ",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w700),),
                                                             ],
                                                           ),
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
                                         );
                                       }
                                     }

                                     return SizedBox();
                                   },
                                 ),
                                 SizedBox(height: 15,),
                                 InkWell(
                                   onTap: (){
                                     Navigator.of(context).push(MaterialPageRoute(builder: (context) => CourseSubscriptionPaymentPage(course:course)));
                                   },
                                   child: Column(
                                     crossAxisAlignment: CrossAxisAlignment.stretch,
                                     children: [
                                       Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceAround,
                                         children: [
                                           ///Pricing Cards
                                           //SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: course.discountPrice, regularPricePerMonth: course.priceMonthly, totalMonths: 1, title: "Monthly"),
                                           SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: course.priceHalfYearly, regularPricePerMonth: course.priceMonthly, totalMonths: 6, title: "6 Months"),
                                           SubscriptionPriceCard(themeProvider: themeProvider, currentPrice: course.priceYearly, regularPricePerMonth: course.priceMonthly, totalMonths: 12, title: "Yearly"),
                                         ],
                                       ),
                                       SizedBox(height: 10,),
                                       Container(
                                         width: double.infinity,
                                         padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                         decoration: BoxDecoration(
                                           color: AppColor.defaultColor,
                                           borderRadius: BorderRadius.circular(20),
                                           gradient: AppGradient.getColorGradient("default"),
                                           //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                                         ),
                                         child: Center(child: Text("${ subscriptionProvider.getUserSubscription().courses !=null && subscriptionProvider.getUserSubscription().courses[course.courseId] !=null?"Renew":"Purchase Now"}",style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.w600),)),
                                       ),
                                     ],
                                   ),
                                 )
                               ],
                             ),
                           );
                         }
                      }

                      return Center(child: SpinKitCircle(color:themeProvider.themeColor().defaultColor) );
                    },
                  ),
                  SizedBox(height: 20,)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class OfflineExamCenters extends StatefulWidget {
  const OfflineExamCenters({
    Key key,
    @required this.themeProvider,
    @required this.zone,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final OfflineCenterZone zone;

  @override
  State<OfflineExamCenters> createState() => _OfflineExamCentersState();
}

class _OfflineExamCentersState extends State<OfflineExamCenters> {

  bool isShowMore = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.zone.zoneName, style: TextStyle(decoration: TextDecoration.underline,color: widget.themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w500),),
        SizedBox(height: 5,),
        Wrap(
          children: getCenters(),
        )
      ],
    );
  }

  List<Widget> getCenters(){

    List<OfflineCenter> offlineCenters = isShowMore? widget.zone.centers : widget.zone.centers.sublist(0,6);

    List<Widget> widgets = offlineCenters.map((center) => Container(
        margin: EdgeInsets.only(right: 5,bottom: 5),
        padding: EdgeInsets.symmetric(horizontal: 7,vertical: 4),
        decoration: BoxDecoration(
          color: widget.themeProvider.themeColor().defaultColor.withOpacity(.4),
          borderRadius: BorderRadius.circular(5),
          gradient: AppGradientTransparent.getColorGradient("default"),
        ),
        child: Text(center.name,style: TextStyle(fontWeight: FontWeight.w500),)
    )).toList();

    widgets.add(Container(
      child: InkWell(
        onTap: (){
          setState(() {
            isShowMore = !isShowMore;
          });
        },
        child: Container(
            margin: EdgeInsets.only(right: 5,bottom: 5),
            padding: EdgeInsets.symmetric(horizontal: 7,vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              gradient: AppGradientTransparent.getColorGradient("default"),
            ),
            child: Text(isShowMore? "Show less":"Show more",style: TextStyle(fontWeight: FontWeight.w600),)
        ),
      ),
    ));
    return widgets;
  }
}

class InstructorWidget extends StatelessWidget {
  const InstructorWidget({
    Key key,
    @required this.themeProvider,
    @required this. instructorId
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String instructorId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: SubscriptionServices.getInstructor(instructorId),
      builder: (context, snapshot){
        if(snapshot.data != null){

          Instructor instructor = snapshot.data.data;
          if(instructor != null){

            // SubscriptionServices.addInstructor("chem_efaz", instructor);

            return Container(
              width: 200,
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.7),
                gradient: AppGradientTransparent.getColorGradient("default"),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipOval(child: CachedNetworkImage(imageUrl: instructor.img,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 100,width: 100,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                  SizedBox(height: 5,),
                  Text("${instructor.name}",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 12, fontWeight: FontWeight.w600)),
                  Text("${instructor.shortInfo}",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 10, fontWeight: FontWeight.w500))
                ],
              ),
            );
          }else{
            return SizedBox();
          }

        }else{
          return Shimmer.fromColors(
            baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
            highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
            direction: ShimmerDirection.ltr,
            enabled: true,
            child: Container(
              width: 200,
              height: 150,
              margin: EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(.7),
                gradient: AppGradientTransparent.getColorGradient("default"),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SizedBox()
            ),
          );
        }
      },
    );
  }
}


class CourseHighlight extends StatelessWidget {
  const CourseHighlight({
    Key key,
    @required this.themeProvider,
    @required this.highlight,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String highlight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 3,horizontal: 6),
      // decoration: BoxDecoration(
      //   color: Colors.black.withOpacity(.7),
      //   gradient: AppGradientTransparent.getColorGradient("default"),
      //   borderRadius: BorderRadius.circular(10),
      // ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ShaderMask(
              shaderCallback: (bounds) => AppGradient.getColorGradient("default").createShader(bounds),
              child: Icon(CupertinoIcons.check_mark_circled_solid,size: 23,color: Colors.white,)
          ),
          SizedBox(width: 5,),
          Expanded(child: Text(highlight,style: TextStyle(fontFamily: "NotoSans",letterSpacing: 0,fontSize: 13,decoration: TextDecoration.none,fontWeight: FontWeight.w500),)),
        ],
      ),
    );
  }
}


class CourseInDetails extends StatefulWidget {
  const CourseInDetails({Key key,@required this.themeProvider, @required this.title, @required this.description, this.initExpanded = false}) : super(key: key);

  final ThemeProvider themeProvider;
  final String description;
  final String title;
  final bool initExpanded;

  @override
  State<CourseInDetails> createState() => _CourseInDetailsState();
}

class _CourseInDetailsState extends State<CourseInDetails> {

  bool isExpanded = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        isExpanded = widget.initExpanded;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(microseconds: 1000),
      child: Column(
        children: [
          InkWell(
            onTap: (){
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
              margin: EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: AppGradientTransparent.getColorGradient("default"),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(widget.title, style: TextStyle(color: widget.themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500),)),
                  Icon(isExpanded?Icons.arrow_drop_down:Icons.arrow_right),
                ],
              ),
            ),
          ),
          SizedBox(height: 5,),
          if(isExpanded)Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text("${widget.description.replaceAll("\\n", "\n")}", textAlign: TextAlign.justify, style: TextStyle(color: widget.themeProvider.themeColor().textColor,fontSize: 14, fontWeight: FontWeight.w500),),
          ),
        ],
      ),
    );
  }
}

