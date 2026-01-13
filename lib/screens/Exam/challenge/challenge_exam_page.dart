import 'package:cached_network_image/cached_network_image.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/question_option_button.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/exam_dialogs.dart';
import 'package:prottoy/common/dialogs/mcq_exam_result_bottom_sheet.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';
import 'package:swipe_gesture_recognizer/swipe_gesture_recognizer.dart';

import 'challage_exam_bloc/challenge_exam_bloc.dart';

class ChallengeExamPage extends StatefulWidget {
  static const String routeName = "challenge_exam_page";

  final ChallengeExam challengeExam;


  ChallengeExamPage({this.challengeExam});

  @override
  _ChallengeExamPageState createState() => _ChallengeExamPageState();
}

class _ChallengeExamPageState extends State<ChallengeExamPage> {
  ThemeProvider themeProvider;

  CountDownController _countdownController = CountDownController();

  final _scrollController = ScrollController();


  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  bool showSolutions = false;
  bool isShowQuestions = false;
  int totalQuestion=0;
  int selectedQuestion=0;

  List<int> answers = [];
  List<MCQQuestion> _questions = [];


  void _blocListener(BuildContext context, ChallengeExamState state){
    print(state);
    if(state is ChallengeExamErrorState){
      showInSnackBar(context, state.errorMessage, (){
        BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamInItEvent(questionList: widget.challengeExam.questionList));});
    }else if(state is ChallengeExamResultState){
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
    BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamInItEvent(questionList: widget.challengeExam.questionList));
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    TransformationController transformationController = TransformationController();

    ExamDialogs examDialogs = ExamDialogs(context: context, themeProvider: themeProvider);
    ExamArguments examArguments = ExamArguments(subject: SubjectCourse.getSubject(widget.challengeExam.subject), selectedChapters: widget.challengeExam.chapters.toSet(), level: widget.challengeExam.level);


    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 125,
              width: double.infinity,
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
                                if(showSolutions || !isShowQuestions) {
                                  return examDialogs.showExitDialog();
                                }else{
                                  return examDialogs.showSubmitDialog((){
                                    Navigator.of(context).pop();
                                    _countdownController.pause();

                                    setState(() {
                                      selectedQuestion = 0;
                                      _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                    });

                                    BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamSubmitEvent(challengeExam: widget.challengeExam,examArguments: examArguments ,questions: _questions, answers: answers,timeSpend: _countdownController.getTime()));
                                  });
                                }
                              },
                            ),
                            SizedBox(height: 10,),
                            Text(widget.challengeExam.subject, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),
                            SizedBox(height: 2,),
                            Text("Chapters ${widget.challengeExam.chapters}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if(isShowQuestions)Positioned(
                    top: 35,
                    left: 0,
                    right: 0,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StreamBuilder(
                          stream: UserServices.getUser(widget.challengeExam.participant1.uid),
                          builder: (context,snapshot){
                            APIResponse<AppUser> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              AppUser user = apiResponse.data;

                              if (user != null) {
                                return ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight) ,),);
                              }else{
                                return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,));
                              }
                            }else{
                              return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,));
                            }
                          },
                        ),
                        SizedBox(width: 5,),
                        Text("Challenge",style: TextStyle(fontSize: 17)),
                        SizedBox(width: 5,),
                        StreamBuilder(
                          stream: UserServices.getUser(widget.challengeExam.participant2.uid),
                          builder: (context,snapshot){
                            APIResponse<AppUser> apiResponse = snapshot.data;

                            if(!snapshot.hasError && apiResponse != null) {
                              AppUser user = apiResponse.data;

                              if (user != null) {
                                return ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 35,width: 35,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight) ,),);
                              }else{
                                return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,));
                              }
                            }else{
                              return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 35,fit: BoxFit.fitHeight,));
                            }
                          },
                        ),
                      ],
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
                                duration: (widget.challengeExam.level.numberOfQuestions*widget.challengeExam.level.timeForEachQuestionInMinute*60).round(),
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
                                  BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamSubmitEvent(challengeExam: widget.challengeExam,examArguments: examArguments,questions: _questions, answers: answers,timeSpend: _countdownController.getTime(),));
                                  print('Countdown Ended');
                                },
                              ),
                            ),
                            SizedBox(height: 3,),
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

                                  BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamSubmitEvent(challengeExam: widget.challengeExam,examArguments: examArguments ,questions: _questions, answers: answers,timeSpend: _countdownController.getTime()));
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
                  if(showSolutions || !isShowQuestions) {
                    return examDialogs.showExitDialog();
                  }else{
                    return examDialogs.showSubmitDialog((){
                      Navigator.of(context).pop();
                      _countdownController.pause();

                      setState(() {
                        selectedQuestion = 0;
                        _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                      });

                      BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeExamSubmitEvent(challengeExam: widget.challengeExam,examArguments: examArguments ,questions: _questions, answers: answers,timeSpend: _countdownController.getTime()));
                    });
                  }
                },
                child: BlocListener<ChallengeExamBloc,ChallengeExamState>(
                  listener: _blocListener,
                  child: Scaffold(
                    key: _scaffoldKey,
                    body: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        BlocBuilder<ChallengeExamBloc,ChallengeExamState> (
                          buildWhen: (previous, current) => current is ChallengeExamResultState,
                          builder:(context,state)=>state is ChallengeExamResultState? Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 7),
                            margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            decoration: BoxDecoration(
                              color: themeProvider.themeColor().cardColor,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: themeProvider.themeColor().smallShadow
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
                          child: BlocBuilder<ChallengeExamBloc,ChallengeExamState>(
                              buildWhen: (previous, current) => (current is ChallengeQuestionsLoadingState || current is ChallengeQuestionsLoadedState) && (previous != current),
                              builder:(context,state){
                                if(state is ChallengeQuestionsLoadedState && isShowQuestions){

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
                                                          child: TeXView(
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
                                                    ],
                                                  ):SizedBox(),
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

                                            InkWell(
                                              onTap: (){
                                                setState(() {});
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
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              StreamBuilder(
                                                stream: UserServices.getUser(widget.challengeExam.participant1.uid),
                                                builder: (context,snapshot){
                                                  APIResponse<AppUser> apiResponse = snapshot.data;

                                                  if(!snapshot.hasError && apiResponse != null) {
                                                    AppUser user = apiResponse.data;

                                                    if (user != null) {
                                                      return ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight) ,),);
                                                    }else{
                                                      return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight,));
                                                    }
                                                  }else{
                                                    return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight,));
                                                  }
                                                },
                                              ),
                                              SizedBox(width: 10,),
                                              Text("Challenge",style: TextStyle(fontSize: 21,color: AppColor.examScreenColor),),
                                              SizedBox(width: 10,),
                                              StreamBuilder(
                                                stream: UserServices.getUser(widget.challengeExam.participant2.uid),
                                                builder: (context,snapshot){
                                                  APIResponse<AppUser> apiResponse = snapshot.data;

                                                  if(!snapshot.hasError && apiResponse != null) {
                                                    AppUser user = apiResponse.data;

                                                    if (user != null) {
                                                      return ClipOval(child: CachedNetworkImage(imageUrl: user.photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 45,width: 45,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight) ,),);
                                                    }else{
                                                      return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight,));
                                                    }
                                                  }else{
                                                    return ClipOval(child: Image.asset(AppImage.getPath("defaultProfile"),height: 45,fit: BoxFit.fitHeight,));
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 15,),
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
                                                      Text("${widget.challengeExam.level.numberOfQuestions} Questions", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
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
                                                      Text("${(widget.challengeExam.level.numberOfQuestions*widget.challengeExam.level.timeForEachQuestionInMinute).round()} minutes", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 16, fontWeight: FontWeight.w600),),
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
                                                    RulesItemWidget(themeProvider: themeProvider,text: "${widget.challengeExam.level.positiveMarks} mark is awarded for each correct attempt and ${widget.challengeExam.level.negativeMarks} marks deducted for incorrect attempts.",),
                                                    RulesItemWidget(themeProvider: themeProvider,text: "Tap on options to select the correct answer.",),
                                                    RulesItemWidget(themeProvider: themeProvider,text: "Swipe or tap previous/next to scroll through questions",),
                                                    //RulesItemWidget(themeProvider: themeProvider,text: "Tap on the Bookmark icon to save interesting questions",),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 35,),
                                          state is ChallengeQuestionsLoadedState ? InkWell(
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
