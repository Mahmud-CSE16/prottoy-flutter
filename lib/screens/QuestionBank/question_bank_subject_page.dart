import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_chapters_page.dart';
import 'package:provider/provider.dart';

class QuestionBankSubjectPage extends StatefulWidget {
  static const String routeName = "question_bank_subject_page";

  final String level;

  QuestionBankSubjectPage({this.level});

  @override
  _QuestionBankSubjectPageState createState() => _QuestionBankSubjectPageState();
}

class _QuestionBankSubjectPageState extends State<QuestionBankSubjectPage> {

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
                  child: Image.asset(ScreenTopRightBG.getPath(widget.level),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient(widget.level),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Question Bank (${widget.level})", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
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
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              width: double.infinity,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text("Select Subject", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runAlignment: WrapAlignment.center,
                      spacing: 15,
                      runSpacing: 15,
                      children: SubjectCourse.getSubjects(widget.level).map((subject) => SubjectWidget(name: subject.name,iconPath: SubjectIcon.getPath(subject.name),
                          onTab: (){
                           Navigator.of(context).pushNamed(QuestionBankChaptersPage.routeName,arguments: QuestionBankArguments(subject: subject, level: widget.level));
                          },
                          themeProvider: themeProvider)).toList(),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
