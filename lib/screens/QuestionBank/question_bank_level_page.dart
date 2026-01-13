import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_chapters_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_subject_page.dart';
import 'package:provider/provider.dart';

import '../../models/arguments/question_bank_arguments.dart';

class QuestionBankLevelPage extends StatefulWidget {
  static const String routeName = "question_bank_page";
  final SubjectCourse subject;

  QuestionBankLevelPage({this.subject});

  @override
  _QuestionBankLevelPageState createState() => _QuestionBankLevelPageState();
}

class _QuestionBankLevelPageState extends State<QuestionBankLevelPage> {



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
                  child: Image.asset(ScreenTopRightBG.getPath("questionBank"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("questionBank"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Question Bank${widget.subject == null? "":" (${widget.subject.name})"}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 20,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            runAlignment: WrapAlignment.center,
                            spacing: 20,
                            runSpacing: 20,
                            children: ["HSC","Varsity","Engineering","Medical"].map((value) => LevelWidget(name: value,iconPath: LevelIcon.getPath(value),
                                onTab: (){
                                  if(widget.subject != null){
                                    Navigator.of(context).pushNamed(QuestionBankChaptersPage.routeName,arguments: QuestionBankArguments(subject: widget.subject, level: value));
                                  }else{
                                    Navigator.of(context).pushNamed(QuestionBankSubjectPage.routeName,arguments: value);
                                  }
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
