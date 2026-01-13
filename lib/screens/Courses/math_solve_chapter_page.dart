import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/course_chapter.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Courses/course_page.dart';
import 'package:prottoy/screens/Courses/math_solve_course_page.dart';
import 'package:prottoy/screens/Exam/exam_chapters_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_chapters_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_level_page.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:provider/provider.dart';

class MathSolveChaptersPage extends StatefulWidget {
  static const String routeName = "MathSolveChaptersPage";

  final SubjectCourse subject;

  const MathSolveChaptersPage({Key key, this.subject}) : super(key: key);

  @override
  _MathSolveChaptersPageState createState() => _MathSolveChaptersPageState();
}

class _MathSolveChaptersPageState extends State<MathSolveChaptersPage> {

  ThemeProvider themeProvider;

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();



  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }



  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);


    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        key: _scaffoldKey,
        body: Column(
          children: [
            Container(
              height: 110,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath(widget.subject.name),height: 110, fit: BoxFit.fitHeight,),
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
                            LeftArrowWidget(
                              gradient: AppGradient.getColorGradient(widget.subject.name),
                              onTap: (){
                                Navigator.of(context).pop();
                              },
                            ),
                            SizedBox(height: 10,),
                            Text(widget.subject.book +" (Math Solve)", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: StreamBuilder(
                stream: CourseServices.getChapters(widget.subject.subjectId),
                builder: (context,snapshot){

                  APIResponse<List<CourseChapter>> apiResponse = snapshot.data;

                  if(!snapshot.hasError && apiResponse != null) {
                    List<CourseChapter> chapters = apiResponse.data;

                    if(chapters != null) {
                      // return Container(
                      //   padding: EdgeInsets.symmetric(horizontal: 15),
                      //   width: double.infinity,
                      //   child: ListView.separated(
                      //     padding: EdgeInsets.only(top: 10,bottom: 10),
                      //     separatorBuilder: (context, index) =>
                      //         SizedBox(height: 7,),
                      //     itemCount: chapters.length,
                      //     itemBuilder: (context, index) {
                      //       return CoursesChapterCard(
                      //         subject: widget.subject,
                      //         chapter: chapters[index],
                      //         isDetailsHide: true,
                      //         onTap: () {
                      //           Navigator.of(context).pushNamed(MathSolveCoursePage.routeName,arguments: CourseArguments(subject: widget.subject,chapter: chapters[index]));
                      //         },
                      //         themeProvider: themeProvider,
                      //       );
                      //     },
                      //   ),
                      // );


                      return SingleChildScrollView(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Column(
                                children: chapters.map((chapter) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3.0),
                                  child: CoursesChapterCard(
                                    subject: widget.subject,
                                    chapter: chapter,
                                    onTap: () {
                                      Navigator.of(context).pushNamed(MathSolveCoursePage.routeName,arguments: CourseArguments(subject: widget.subject,chapter: chapter));
                                    },
                                    isDetailsHide: true,
                                    themeProvider: themeProvider,
                                  ),
                                )).toList(),
                              ),
                              SizedBox(height: 20,),
                              Text("Accelerate yourself",style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18,fontWeight: FontWeight.w600)),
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
                                      Navigator.of(context).pushNamed(ExamChaptersPage.routeName,arguments: widget.subject);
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
                                      //Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName);
                                      Navigator.of(context).pushNamed(QuestionBankLevelPage.routeName,arguments: widget.subject);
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
                              SizedBox(height: 10,),
                            ],
                          ),
                        ),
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
            )
          ],
        ),
      ),
    );
  }
}