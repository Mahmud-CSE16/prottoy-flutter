import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/question_option_button.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/dialogs/exam_dialogs.dart';
import 'package:prottoy/common/dialogs/mcq_exam_result_bottom_sheet.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/questionbank_services.dart';
import 'package:provider/provider.dart';
import 'package:swipe_gesture_recognizer/swipe_gesture_recognizer.dart';

import 'practice_exam_bloc/practice_exam_bloc.dart';

class PracticeExamPage extends StatefulWidget {
  static const String routeName = "practice_exam_page";

  final ExamArguments arguments;
  PracticeExamPage({@required this.arguments});

  @override
  _PracticeExamPageState createState() => _PracticeExamPageState();
}

class _PracticeExamPageState extends State<PracticeExamPage> {

  ThemeProvider themeProvider;

  CountDownController _countdownController = CountDownController();

  final _scrollController = ScrollController();


  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  bool showSolutions = false;
  bool isShowQuestions = false;
  int showSolution = -1;
  int totalQuestion=0;
  int selectedQuestion=0;

  List<int> answers = [];
  List<MCQQuestion> _questions = [];


  void _blocListener(BuildContext context, PracticeExamState state){
    print(state);
    if(state is PracticeExamErrorState){
      showInSnackBar(context, state.errorMessage, (){
        BlocProvider.of<PracticeExamBloc>(context).add(PracticeExamInItEvent(practiceExamArguments: widget.arguments));});
    }else if(state is PracticeExamResultState){
      setState(() {
        showSolutions = true;
      });
      showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => McqExamResultBottomSheet(
          themeProvider: themeProvider     ,
          mcqExamResultArguments: state.mcqExamResultArguments,
          solutionTap: (){
            Navigator.pop(context);
          },
        ),
      );
    }
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    BlocProvider.of<PracticeExamBloc>(context).add(PracticeExamInItEvent(practiceExamArguments: widget.arguments));
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    TransformationController transformationController = TransformationController();

    ExamDialogs examDialogs = ExamDialogs(context: context, themeProvider: themeProvider);

    print(widget.arguments.selectedChapters);

    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 125,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("Exam"),height: 125, fit: BoxFit.fitHeight,),
                  ),
                  Positioned(
                    top: 35,
                    left: 15,
                    child: Container(
                      height: 90,
                      child: FittedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LeftArrowWidget(
                              gradient: AppGradient.getColorGradient("exam"),
                              onTap: (){
                                examDialogs.showExitDialog();
                              },
                            ),
                            SizedBox(height: 10,),
                            Text(widget.arguments.subject.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),
                            SizedBox(height: 2,),
                            Text("Chapters ${widget.arguments.selectedChapters}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if(isShowQuestions)Positioned(
                    top: 24,
                    right: 15,
                    child: Container(
                      height: 100,
                      child: FittedBox(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircularCountDownTimer(
                                duration: (widget.arguments.level.numberOfQuestions*widget.arguments.level.timeForEachQuestionInMinute*60).round(),
                                controller: _countdownController,
                                width: 50,

                                // Height of the Countdown Widget
                                height: 50,

                                // Default Color for Countdown Timer
                                ringColor: AppColor.red,

                                // Filling Color for Countdown Timer
                                fillColor: AppColor.examScreenColor,

                                // Background Color for Countdown Widget
                                backgroundColor: null,

                                // Border Thickness of the Countdown Circle
                                strokeWidth: 4.0,

                                // Begin and end contours with a flat edge and no extension
                                strokeCap: StrokeCap.butt,

                                // Text Style for Countdown Text
                                textStyle: TextStyle(fontSize: 14.0, color: themeProvider.themeColor().textColor, fontWeight: FontWeight.w500),

                                // true for reverse countdown (max to 0), false for forward countdown (0 to max)
                                isReverse: true,

                                // true for reverse animation, false for forward animation
                                isReverseAnimation: true,

                                // Optional [bool] to hide the [Text] in this widget.
                                isTimerTextShown: true,

                                // Function which will execute when the Countdown Ends
                                onComplete: () {
                                  // Here, do whatever you want
                                  BlocProvider.of<PracticeExamBloc>(context).add(PracticeExamSubmitEvent(examArguments: widget.arguments,questions: _questions, answers: answers,timeSpend: _countdownController.getTime(),));
                                  print('Countdown Ended');
                                },
                              ),
                            ),
                            showSolutions? DefaultButton(
                              onPressed: (){
                                Navigator.of(context).pop();
                              },
                              buttonText: 'Quit',
                              linearGradient: AppGradient.getColorGradient('exam'),
                            ):DefaultButton(
                              onPressed: (){
                                examDialogs.showSubmitDialog((){
                                  Navigator.of(context).pop();
                                  _countdownController.pause();
                                  /*print("submit"+_countdownController.getTime());
                                  DateTime tempDate = new DateFormat("mm:ss").parse(_countdownController.getTime());
                                  print(tempDate.second);*/

                                  setState(() {
                                    selectedQuestion = 0;
                                    _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                  });

                                  BlocProvider.of<PracticeExamBloc>(context).add(PracticeExamSubmitEvent(examArguments: widget.arguments,questions: _questions, answers: answers,timeSpend: _countdownController.getTime()));
                                });
                              },
                              buttonText: 'Submit',
                              linearGradient: AppGradient.getColorGradient('Exam'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: WillPopScope(
                onWillPop: (){
                  return examDialogs.showExitDialog();
                },
                child: BlocListener<PracticeExamBloc,PracticeExamState>(
                  listener: _blocListener,
                  child: Scaffold(
                    key: _scaffoldKey,
                    body: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        BlocBuilder<PracticeExamBloc,PracticeExamState> (
                          buildWhen: (previous, current) => current is PracticeExamResultState,
                          builder:(context,state)=>state is PracticeExamResultState? Container(
                            padding: EdgeInsets.symmetric(horizontal: 7,vertical: 7),
                            margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            decoration: BoxDecoration(
                              color: themeProvider.themeColor().cardColor,
                              boxShadow: themeProvider.themeColor().smallShadow,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('You got ',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w300),),
                                Text(state.mcqExamResultArguments.achieveMark.toString(),style: TextStyle(fontSize: 19,fontWeight: FontWeight.w600),),
                                Text(' out of ${state.mcqExamResultArguments.totalMark}.',style: TextStyle(fontSize: 17,fontWeight: FontWeight.w300),),
                              ],
                            ),
                          ):SizedBox(),
                        ),
                        Expanded(
                          child: BlocBuilder<PracticeExamBloc,PracticeExamState>(
                              buildWhen: (previous, current) => (current is PracticeExamQuestionsLoadingState || current is PracticeExamQuestionsLoadedState) && (previous != current),
                              builder:(context,state){
                                if(state is PracticeExamQuestionsLoadedState && isShowQuestions){

                                  totalQuestion = state.questions.length;

                                  //total questions == 0
                                  if(totalQuestion == 0){
                                      return Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                                              SizedBox(height: 10,),
                                              Text("No Question Available ;-)",style: TextStyle(fontSize: 16),),
                                              SizedBox(height: 150,),
                                            ],
                                          )
                                      );
                                  }

                                  _questions.clear();
                                  _questions.addAll(state.questions);
                                  //answers.clear();
                                  answers.addAll(List<int>.generate(totalQuestion, (i) => 0));


                                  List<Widget> questionTabWidgets = [];

                                  for(int i = 0 ; i<totalQuestion ; i++ ){
                                    Widget tabWidget = InkWell(
                                      onTap:(){
                                        setState(() {
                                          selectedQuestion = i;
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 3),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10)),
                                          child: Container(
                                            width: 53,
                                            padding: EdgeInsets.symmetric(vertical: 3),
                                            alignment: Alignment.center,

                                            //decoration logic
                                            decoration: !showSolutions? BoxDecoration(
                                              gradient: answers[i]!=0?  AppGradientTransparent.getColorGradient('green'):AppGradientTransparent.getColorGradient('exam'),
                                              border: Border(
                                                bottom: selectedQuestion == i?  BorderSide(color: answers[i]!=0? AppColor.green:AppColor.examScreenColor,width: 4):BorderSide.none,
                                              )
                                            ): answers[i]==0? BoxDecoration(
                                                gradient: AppGradientTransparent.getColorGradient('exam'),
                                                border: Border(
                                                  bottom: selectedQuestion == i?  BorderSide(color: AppColor.examScreenColor,width: 4):BorderSide.none,
                                                )
                                            ): answers[i]== state.questions[i].answer ? BoxDecoration(
                                                gradient: AppGradientTransparent.getColorGradient('green'),
                                                border: Border(
                                                  bottom: selectedQuestion == i?  BorderSide(color: AppColor.green,width: 4):BorderSide.none,
                                                )
                                            ): BoxDecoration(
                                                gradient: AppGradientTransparent.getColorGradient('red'),
                                                border: Border(
                                                  bottom: selectedQuestion == i?  BorderSide(color: AppColor.red,width: 4):BorderSide.none,
                                                )
                                            ),
                                            child: Text("Q.${i+1}",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w500),),
                                          ),
                                        ),
                                      ),
                                    );

                                    questionTabWidgets.add(tabWidget);
                                  }


                                  String questionBody =
                                      '<div style="display: flex; margin-bottom:10px;"><div style="padding-right:5px; font-size:18px; font-weight: 600;">' +
                                          (selectedQuestion+1).toString() +
                                          '. </div><div style="flex: 10; font-size:17px; font-weight: 500;">'+
                                          (state.questions[selectedQuestion].questionBody.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].questionBody.text}</p>':'')+
                                          (state.questions[selectedQuestion].questionBody.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].questionBody.img}" width="80%"></div>':"")+
                                          '</div></div>';
                                  String option1 =
                                      '<div style="display: flex; margin-left:10px; margin-bottom:10px;"><div style="padding-right:5px;">(a) </div><div style="flex: 10;">' +
                                          (state.questions[selectedQuestion].option1.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].option1.text}</p>':'')+
                                          (state.questions[selectedQuestion].option1.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].option1.img}" width="80%"></div>':"")+
                                          '</div></div>';
                                  String option2 =
                                      '<div style="display: flex; margin-left:10px; margin-bottom:10px;"><div style="padding-right:5px;">(b) </div><div style="flex: 10;">' +
                                          (state.questions[selectedQuestion].option2.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].option2.text}</p>':'')+
                                          (state.questions[selectedQuestion].option2.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].option2.img}" width="80%"></div>':"")+
                                          '</div></div>';
                                  String option3 =
                                      '<div style="display: flex; margin-left:10px; margin-bottom:10px;"><div style="padding-right:5px;">(c) </div><div style="flex: 10;">' +
                                          (state.questions[selectedQuestion].option3.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].option3.text}</p>':'')+
                                          (state.questions[selectedQuestion].option3.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].option3.img}" width="80%"></div>':"")+
                                          '</div></div>';
                                  String option4 =
                                      '<div style="display: flex; margin-left:10px; margin-bottom:10px;"><div style="padding-right:5px;">(d) </div><div style="flex: 10;">' +
                                          (state.questions[selectedQuestion].option4.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].option4.text}</p>':'')+
                                          (state.questions[selectedQuestion].option4.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].option4.img}" width="80%"></div>':"")+
                                          '</div></div>';

                                  String option5;
                                  if(state.questions[selectedQuestion].option5 != null && (state.questions[selectedQuestion].option5.text.trim().isNotEmpty || state.questions[selectedQuestion].option5.img.trim().isNotEmpty ) ){
                                    option5 =
                                        '<div style="display: flex; margin-left:10px; margin-bottom:10px;"><div style="padding-right:5px;">(e) </div><div style="flex: 10;">' +
                                            (state.questions[selectedQuestion].option5.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].option5.text}</p>':'')+
                                            (state.questions[selectedQuestion].option5.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].option5.img}" width="80%"></div>':"")+
                                            '</div></div>';
                                  }


                                  String answer = """<div><span style="color:green; font-size:17px; font-weight: 500;">Answer: </span></div>""";

                                  switch(state.questions[selectedQuestion].answer){

                                    case 1 :{
                                      answer += option1;
                                      break;
                                    }
                                    case 2 :{
                                      answer += option2;
                                      break;
                                    }
                                    case 3 :{
                                      answer += option3;
                                      break;
                                    }
                                    case 4 :{
                                      answer += option4;
                                      break;
                                    }
                                    case 5 :{
                                      answer += option5;
                                      break;
                                    }
                                    default:{
                                      answer += """<div style="padding:10px; margin-left:5px;">No answer</div>""";
                                      break;
                                    }
                                  }

                                  print("solution: ${state.questions[selectedQuestion].solution !=null}");

                                  String solution = state.questions[selectedQuestion].solution !=null && (state.questions[selectedQuestion].solution.text.trim().isNotEmpty || state.questions[selectedQuestion].solution.img.trim().isNotEmpty) ? '<div style="margin-top:10px;"><p style="color:green; font-size:17px; font-weight: 500;">Solution: </p><div style="margin-left:10px;">' +
                                          (state.questions[selectedQuestion].solution.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].solution.text}</p>':'')+
                                          (state.questions[selectedQuestion].solution.img.trim().isNotEmpty ? '<div align="center""> <img src="${state.questions[selectedQuestion].solution.img}" width="80%"></div>':"")+
                                          '</div></div>' :"";



                                  //Question Widget
                                  Widget questionViewWidget = Column(
                                    children: [
                                      SizedBox(height: 5,),
                                      Container(
                                        margin: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                                        alignment: Alignment.centerLeft,
                                        child: SingleChildScrollView(
                                          controller: _scrollController,
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: questionTabWidgets,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: SwipeGestureRecognizer(
                                          onSwipeLeft: (){
                                            if(selectedQuestion<totalQuestion-1){
                                              setState(() {
                                                selectedQuestion++;
                                                _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                              });
                                            }
                                          },
                                          onSwipeRight: (){
                                            if(selectedQuestion>0){
                                              setState(() {
                                                selectedQuestion--;
                                                _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                              });
                                            }
                                          },
                                          child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                                              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Column(
                                                children: [
                                                  Expanded(
                                                    child: InteractiveViewer(
                                                      onInteractionEnd: (value){
                                                        transformationController.value =Matrix4.skew(0.0, 0.0);
                                                      },
                                                      transformationController: transformationController,
                                                      minScale: 1.0,
                                                      maxScale: 2.5,
                                                      panEnabled: false,
                                                      child: Container(
                                                        color: Colors.white,
                                                        child: SingleChildScrollView(
                                                          child:TeXView(
                                                              fonts: [
                                                                TeXViewFont(fontFamily: "NotoSans", src: "assets/fonts/NotoSans-Regular.ttf"),
                                                              ],
                                                              renderingEngine: TeXViewRenderingEngine.mathjax(),
                                                              style: TeXViewStyle(backgroundColor: Colors.white),
                                                              child: TeXViewColumn(children: [
                                                                TeXViewDocument(questionBody, style: TeXViewStyle(padding: TeXViewPadding.only(bottom: 10),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                TeXViewDocument(option1, style: TeXViewStyle(padding: TeXViewPadding.only(top: 5,bottom: 5),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                TeXViewDocument(option2, style: TeXViewStyle(padding: TeXViewPadding.only(top: 5,bottom: 5),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                TeXViewDocument(option3, style: TeXViewStyle(padding: TeXViewPadding.only(top: 5,bottom: 5),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                TeXViewDocument(option4, style: TeXViewStyle(padding: TeXViewPadding.only(top: 5,bottom: 5),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                if(option5 != null) TeXViewDocument(option5, style: TeXViewStyle(padding: TeXViewPadding.only(top: 5,bottom: 5),fontStyle: TeXViewFontStyle(fontFamily: "NotoSans"))),
                                                                if(showSolutions) TeXViewDocument(answer+solution, style: TeXViewStyle.fromCSS('padding-top: 15px; padding-bottom: 15px;'))]),
                                                              // loadingWidgetBuilder: (context) {
                                                              //   return Center(
                                                              //       child: SpinKitCircle(
                                                              //         color: Colors.black,
                                                              //         size: 50,
                                                              //       ));
                                                              // }
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 5.0,),
                                                  showSolutions?Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      answers[selectedQuestion]==state.questions[selectedQuestion].answer? Row(
                                                        children: [
                                                          Image.asset(AppImage.getPath("ticked"),height: 20,width: 20,),
                                                          SizedBox(width: 5,),
                                                          Text('Correct',style: TextStyle(color: Colors.green,fontSize: 16),),
                                                        ],
                                                      ): answers[selectedQuestion]==0?Row(
                                                        children: [
                                                          Image.asset(AppImage.getPath("cross"),height: 20,width: 20,),
                                                          SizedBox(width: 5,),
                                                          Text('Not Answerd',style: TextStyle(color: Colors.red,fontSize: 16),),
                                                        ],
                                                      ):Row(
                                                        children: [
                                                          Image.asset(AppImage.getPath("cross"),height: 20,width: 20,),
                                                          SizedBox(width: 5,),
                                                          Text('Incorrect',style: TextStyle(color: Colors.red,fontSize: 16),),
                                                        ],
                                                      ),
                                                      /*InkWell(
                                                        onTap: (){
                                                          setState(() {
                                                            if(showSolution == selectedQuestion){
                                                              showSolution = -1;
                                                            }else{
                                                              showSolution = selectedQuestion;
                                                            }

                                                          });
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                                          decoration: BoxDecoration(
                                                            border: Border.all(color: Colors.green,width: 2,),
                                                            borderRadius: BorderRadius.circular(7.0),
                                                          ),
                                                          child:Text(showSolution==selectedQuestion?'Hide':'Show',style: TextStyle(color: Colors.green,fontSize: 13,fontWeight: FontWeight.w700)),
                                                        ),
                                                      ),*/
                                                    ],
                                                  ): SizedBox(),
                                                  SizedBox(height: 5.0,),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                    children: [
                                                      QuestionOptionButton(
                                                        onTap: () {
                                                          if(!showSolutions)
                                                            setState(() {
                                                              answers[selectedQuestion] = 1;
                                                              print(answers[selectedQuestion]);
                                                            });
                                                        },
                                                        buttonText: "a",
                                                        buttonGradient: answers[selectedQuestion] == 1 ? AppGradient.getColorGradient("exam"):null,
                                                        buttonBorderColor: answers[selectedQuestion] == 1 ? Colors.transparent:AppColor.examScreenColor,
                                                        textColor: answers[selectedQuestion] == 1 ? Colors.white : AppColor.examScreenColor,
                                                      ),
                                                      QuestionOptionButton(
                                                        onTap: () {
                                                          if(!showSolutions)
                                                            setState(() {
                                                              answers[selectedQuestion] = 2;
                                                              print(answers[selectedQuestion]);
                                                            });
                                                        },
                                                        buttonText: "b",
                                                        buttonGradient: answers[selectedQuestion] == 2 ? AppGradient.getColorGradient("exam"):null,
                                                        buttonBorderColor: answers[selectedQuestion] == 2 ? Colors.transparent:AppColor.examScreenColor,
                                                        textColor: answers[selectedQuestion] == 2 ? Colors.white : AppColor.examScreenColor,
                                                      ),
                                                      QuestionOptionButton(
                                                        onTap: () {
                                                          if(!showSolutions)
                                                            setState(() {
                                                              answers[selectedQuestion] = 3;
                                                              print(answers[selectedQuestion]);
                                                            });
                                                        },
                                                        buttonText: "c",
                                                        buttonGradient: answers[selectedQuestion] == 3 ? AppGradient.getColorGradient("exam"):null,
                                                        buttonBorderColor: answers[selectedQuestion] == 3 ? Colors.transparent:AppColor.examScreenColor,
                                                        textColor: answers[selectedQuestion] == 3 ? Colors.white : AppColor.examScreenColor,
                                                      ),
                                                      QuestionOptionButton(
                                                        onTap: () {
                                                          if(!showSolutions)
                                                            setState(() {
                                                              answers[selectedQuestion] = 4;
                                                              print(answers[selectedQuestion]);
                                                            });
                                                        },
                                                        buttonText: "d",
                                                        buttonGradient: answers[selectedQuestion] == 4 ? AppGradient.getColorGradient("exam"):null,
                                                        buttonBorderColor: answers[selectedQuestion] == 4 ? Colors.transparent:AppColor.examScreenColor,
                                                        textColor: answers[selectedQuestion] == 4 ? Colors.white : AppColor.examScreenColor,
                                                      ),
                                                      if (option5 != null) QuestionOptionButton(
                                                        onTap: () {
                                                          if(!showSolutions)
                                                            setState(() {
                                                              answers[selectedQuestion] = 5;
                                                              print(answers[selectedQuestion]);
                                                            });
                                                        },
                                                        buttonText: "e",
                                                        buttonGradient: answers[selectedQuestion] == 5 ? AppGradient.getColorGradient("exam"):null,
                                                        buttonBorderColor: answers[selectedQuestion] == 5 ? Colors.transparent:AppColor.examScreenColor,
                                                        textColor: answers[selectedQuestion] == 5 ? Colors.white : AppColor.examScreenColor,
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              )),
                                        ),
                                      )
                                    ],
                                  );


                                  return Column(
                                    children: [
                                      Expanded(
                                        child: questionViewWidget,
                                      ),
                                      SizedBox(height: 5,),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal:10.0),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            selectedQuestion == 0 ?SizedBox():DefaultButton(onPressed: (){
                                              if(selectedQuestion>0){
                                                setState(() {
                                                  selectedQuestion--;
                                                  _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                                });
                                              }
                                            }, buttonText: "< Previous",linearGradient:AppGradient.getColorGradient("exam")),

                                            InkWell(
                                              onTap: (){
                                                if(state.questions[selectedQuestion].isReported) {
                                                  DefaultDialogs(context: context).showDialog(
                                                      text: "Do you think this question is Right?",
                                                      onSubmitText: "Yes",
                                                      onSubmit: () {

                                                        QuestionBankServices.updateReportToMCQ(state.questions[selectedQuestion].id, false);

                                                        setState(() {
                                                          state.questions[selectedQuestion].isReported = false;
                                                        });
                                                        Navigator.of(context).pop();
                                                      }
                                                  );
                                                }else{
                                                  DefaultDialogs(context: context).showDialog(
                                                      text: "Do you think this question is Wrong?\nReport this question?",
                                                      onSubmitText: "Yes",
                                                      onSubmit: () {

                                                        QuestionBankServices.updateReportToMCQ(state.questions[selectedQuestion].id, true);

                                                        setState(() {
                                                          state.questions[selectedQuestion].isReported = true;
                                                        });
                                                        Navigator.of(context).pop();
                                                      }
                                                  );
                                                }
                                              },
                                              child: state.questions[selectedQuestion].isReported ?SvgPicture.asset(AppSvg.getPath("report-active"),height: 30,) : SvgPicture.asset(AppSvg.getPath("report"),height: 30,),
                                            ),

                                            InkWell(
                                              onTap: (){

                                                int currentQuestion = selectedQuestion;

                                                setState(() {
                                                  totalQuestion == selectedQuestion+1? selectedQuestion-- : selectedQuestion++;
                                                });

                                                Future.delayed(Duration(seconds: 1),(){
                                                  setState(() {
                                                    selectedQuestion = currentQuestion;
                                                  });
                                                });

                                              },
                                              child:Icon(Icons.refresh,size: 35,color: AppColor.examScreenColor,),
                                            ),

                                            selectedQuestion ==  (totalQuestion-1)?SizedBox():DefaultButton(onPressed: (){
                                              if(selectedQuestion<totalQuestion-1){
                                                setState(() {
                                                  selectedQuestion++;
                                                  _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                                });
                                              }
                                            }, buttonText: " Next >",linearGradient: AppGradient.getColorGradient("exam"),),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10,),
                                    ],
                                  );
                                }else{


                                  return Container(
                                      margin: EdgeInsets.symmetric(horizontal: 15,vertical: 25),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                                  decoration: BoxDecoration(
                                                      gradient: AppGradientTransparent.getColorGradient("exam"),
                                                      borderRadius: BorderRadius.circular(5)
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      SvgPicture.asset(AppSvg.getPath("test"),color: AppColor.examScreenColor,height: 25, width: 25,),
                                                      SizedBox(width: 5,),
                                                      Text("${widget.arguments.level.numberOfQuestions} Questions", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Expanded(
                                                child: Container(
                                                  alignment: Alignment.center,
                                                  padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                                  decoration: BoxDecoration(
                                                      gradient: AppGradientTransparent.getColorGradient("exam"),
                                                      borderRadius: BorderRadius.circular(5)
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      SvgPicture.asset(AppSvg.getPath("clock"),color: AppColor.examScreenColor,height: 25, width: 25,),
                                                      SizedBox(width: 5,),
                                                      Text("${(widget.arguments.level.numberOfQuestions*widget.arguments.level.timeForEachQuestionInMinute).round()} minutes", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 25,),
                                          Text("Instructions",style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 21, fontWeight: FontWeight.w500)),
                                          Expanded(
                                            child: Container(
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    RulesItemWidget(themeProvider: themeProvider,text: "${widget.arguments.level.positiveMarks} mark is awarded for each correct attempt and ${widget.arguments.level.negativeMarks} marks deducted for incorrect attempts.",),
                                                    RulesItemWidget(themeProvider: themeProvider,text: "Tap on options to select the correct answer.",),
                                                    RulesItemWidget(themeProvider: themeProvider,text: "Swipe or tap previous/next to scroll through questions",),
                                                    //RulesItemWidget(themeProvider: themeProvider,text: "Tap on the Bookmark icon to save interesting questions",),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          // SizedBox(height: 20,),
                                          // Container(
                                          //   decoration: BoxDecoration(
                                          //     borderRadius: BorderRadius.circular(10),
                                          //   ),
                                          //   clipBehavior: Clip.antiAlias,
                                          //   width: double.infinity,
                                          //   child: Image.network("https://firebasestorage.googleapis.com/v0/b/prottoy-16bf0.appspot.com/o/CarouselSliderImages%2FArtboard%201-20-min.jpg?alt=media&token=748ffc41-9cb6-431a-86f7-4ca6c265a0d6",fit: BoxFit.fitWidth,),
                                          // ),
                                          SizedBox(height: 35,),
                                          state is PracticeExamQuestionsLoadedState ? InkWell(
                                            onTap: (){
                                              setState(() {
                                                isShowQuestions = true;
                                              });
                                            },
                                            child: Center(
                                              child: Container(
                                                width: 200,
                                                alignment: Alignment.center,
                                                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                                decoration: BoxDecoration(
                                                    gradient: AppGradient.getColorGradient("exam"),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                child: Text("Start", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
                                              ),
                                            ),
                                          ):SpinKitCircle(
                                            color: AppColor.examScreenColor,
                                            size: 50,
                                          ),
                                        ],
                                      )
                                  );
                                }
                              }
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}