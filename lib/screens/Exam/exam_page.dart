import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/live_exam_widget.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/screens.dart';
import 'package:provider/provider.dart';

class ExamPage extends StatefulWidget {
  static const String routeName = "ExamPage";

  final String examLevel;
  ExamPage({this.examLevel});

  @override
  _ExamPageState createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {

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
                  child: Image.asset(ScreenTopRightBG.getPath("Exam"),height: 110, fit: BoxFit.fitHeight,),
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
                          Text("Test yourself (${widget.examLevel})", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  Container(margin: EdgeInsets.symmetric(horizontal: 15),child: LiveExamWidget(themeProvider: themeProvider)),

                  SizedBox(height: 20,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text("Select Subject to take exam", style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 18,fontWeight: FontWeight.w500),),
                          SizedBox(height: 10,),
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            runAlignment: WrapAlignment.center,
                            spacing: 15,
                            runSpacing: 15,
                            children: SubjectCourse.getSubjects("${widget.examLevel} All").map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
                                onTab: (){
                                  Navigator.of(context).pushNamed(ExamChaptersPage.routeName,arguments: subject);
                                },
                                themeProvider: themeProvider)).toList(),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 15,),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
