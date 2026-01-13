// import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:prottoy/common/commons.dart';
// import 'package:prottoy/common/components/components.dart';
// import 'package:prottoy/common/config/size_config.dart';
// import 'package:prottoy/common/providers/providers.dart';
// import 'package:prottoy/models/college_admission_course.dart';
// import 'package:prottoy/models/models.dart';
// import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
// import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
// import 'package:prottoy/services/college_admission_course_services.dart';
// import 'package:provider/provider.dart';
//
// class CollegeAdmissionCourseSubjectsPage extends StatefulWidget {
//   static const String routeName = "CollegeAdmissionCourseSubjectsPage";
//
//   @override
//   _CollegeAdmissionCourseSubjectsPageState createState() => _CollegeAdmissionCourseSubjectsPageState();
// }
//
// class _CollegeAdmissionCourseSubjectsPageState extends State<CollegeAdmissionCourseSubjectsPage> {
//   ThemeProvider themeProvider;
//
//
//   @override
//   Widget build(BuildContext context) {
//     //init theme provider
//     themeProvider = Provider.of<ThemeProvider>(context);
//
//
//     return Scaffold(
//       body: Column(
//         children: [
//           Container(
//             height: 110,
//             child: Stack(
//               children: [
//                 Positioned(
//                   top: 0,
//                   right: 0,
//                   child: Image.asset(ScreenTopRightBG.getPath("interactiveCourses"),height: 110, fit: BoxFit.fitHeight,),
//                 ),
//                 Positioned(
//                   top: 35,
//                   left: 15,
//                   child: Container(
//                     height: 75,
//                     child: FittedBox(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           LeftArrowWidget(
//                             gradient: AppGradient.getColorGradient("interactiveCourses"),
//                             onTap: (){
//                               Navigator.of(context).pop();
//                             },
//                           ),
//                           SizedBox(height: 15,),
//                           Text("Interactive Courses (College Admission)", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 15, fontWeight: FontWeight.w500),)
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 15,),
//           Expanded(
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 15),
//               width: double.infinity,
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     SizedBox(height: 10,),
//
//                     StreamBuilder(
//                       stream: CollegeAdmissionCourseServices.getCollegeAdmissionCourseSubjects(),
//                       builder: (context,snapshot){
//
//                         APIResponse<List<CollegeAdmissionCourse>> apiResponse = snapshot.data;
//
//                         if(!snapshot.hasError && apiResponse != null) {
//                           List<CollegeAdmissionCourse> subjects = apiResponse.data;
//
//                           if(subjects != null) {
//                             return Wrap(
//                               alignment: WrapAlignment.center,
//                               crossAxisAlignment: WrapCrossAlignment.center,
//                               runAlignment: WrapAlignment.center,
//                               spacing: 12,
//                               runSpacing: 17,
//                               children: subjects.map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
//                                   onTab: (){
//                                     Navigator.of(context).pushNamed(CollegeAdmissionCoursePage.routeName,arguments: subject);
//                                   },
//                                   themeProvider: themeProvider)).toList(),
//                             );
//                           }else{
//                             return Center(
//                                 child: Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
//                                     SizedBox(height: 10,),
//                                     Text("",style: TextStyle(fontSize: 16),),
//                                     SizedBox(height: 150,),
//                                   ],
//                                 )
//                             );
//                           }
//                         } else{
//                           return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
//                         }
//                       },
//                     ),
//                     SizedBox(height: 60,),
//                     Center(
//                       child: InkWell(
//                         onTap: (){
//                           Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
//                         },
//                         child: Container(
//                           width: 220,
//                           height: 42,
//                           decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(10),
//                               gradient: AppGradient.getColorGradient("default")
//                           ),
//                           child: Center(child: Text("Purchase Now",style: TextStyle(color: Colors.white, fontSize: 17,fontWeight: FontWeight.w500),)),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 15,),
//                   ],
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
