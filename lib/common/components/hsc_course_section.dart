import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/subject_widget.dart';
import 'package:prottoy/common/constants.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/screens/Courses/course_chapter_page.dart';
import 'package:prottoy/screens/Courses/math_solve_chapter_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';

class HSCCourseSection extends StatelessWidget {
  const HSCCourseSection({
    Key key,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
              SizedBox(height: 20,),
              Text("Math Solve (HSC 1st Year)", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w600),),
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
      ],
    );
  }
}