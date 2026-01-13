import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/dialogs/exam_dialogs.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/QuestionBank/written_question_bank/written_questions_bloc/written_questions_bloc.dart';
import 'package:prottoy/services/questionbank_services.dart';
import 'package:provider/provider.dart';
import 'package:swipe_gesture_recognizer/swipe_gesture_recognizer.dart';


class WrittenQuestionsPage extends StatefulWidget {
  static const String routeName = "Written_questions_exam_page";

  final QuestionBankArguments arguments;
  WrittenQuestionsPage({@required this.arguments});

  @override
  _WrittenQuestionsPageState createState() => _WrittenQuestionsPageState();
}

class _WrittenQuestionsPageState extends State<WrittenQuestionsPage> {

  ThemeProvider themeProvider;

  final _scrollController = ScrollController();


  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  int totalQuestion=0;
  int selectedQuestion=0;

  List<bool> solutions = [];
  List<WrittenQuestion> _questions = [];


  void _blocListener(BuildContext context, WrittenQuestionsState state){
    print(state);
    if(state is WrittenQuestionsErrorState){
      showInSnackBar(context, state.errorMessage, (){
        BlocProvider.of<WrittenQuestionsBloc>(context).add(WrittenQuestionsInItEvent(arguments: widget.arguments));});
    }
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    BlocProvider.of<WrittenQuestionsBloc>(context).add(WrittenQuestionsInItEvent(arguments: widget.arguments));
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    TransformationController transformationController = TransformationController();

    ExamDialogs examDialogs = ExamDialogs(context: context, themeProvider: themeProvider);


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
                    child: Image.asset(ScreenTopRightBG.getPath(widget.arguments.subject.name),height: 125, fit: BoxFit.fitHeight,),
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
                              gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                              onTap: (){
                                examDialogs.showExitDialog(text: "Are you want to exit");
                              },
                            ),
                            SizedBox(height: 10,),
                            Text(widget.arguments.subject.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),
                            SizedBox(height: 2,),
                            Text("${widget.arguments.chapter!=null? "Chapter-${widget.arguments.chapter}": widget.arguments.previousYear.board+" "+widget.arguments.previousYear.year.toString()} (${widget.arguments.level})", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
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
                  return examDialogs.showExitDialog(text: "Are you want to exit");
                },
                child: BlocListener<WrittenQuestionsBloc,WrittenQuestionsState>(
                  listener: _blocListener,
                  child: Scaffold(
                    key: _scaffoldKey,
                    body: BlocBuilder<WrittenQuestionsBloc,WrittenQuestionsState>(
                        buildWhen: (previous, current) => (current is WrittenQuestionsQuestionsLoadingState || current is WrittenQuestionsQuestionsLoadedState) && (previous != current),
                        builder:(context,state){
                          if(state is WrittenQuestionsQuestionsLoadedState){

                            totalQuestion = state.questions.length;

                            //total questions == 0
                            if(totalQuestion == 0){
                              return Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                                      SizedBox(height: 10,),
                                      Text("No written question available you can try MCQ questions ;-)",textAlign: TextAlign.center,style: TextStyle(fontSize: 16),),
                                      SizedBox(height: 150,),
                                    ],
                                  )
                              );
                            }

                            _questions.clear();
                            _questions.addAll(state.questions);
                            //answers.clear();
                            solutions.addAll(List<bool>.generate(totalQuestion, (i) => false));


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
                                      decoration: BoxDecoration(
                                        gradient: AppGradientTransparent.getColorGradient(widget.arguments.subject.name),
                                        border: Border(
                                          bottom: selectedQuestion == i?  BorderSide(color: AppColor.getColor(widget.arguments.subject.name),width: 4):BorderSide.none,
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
                                    (state.questions[selectedQuestion].question.text.trim().isNotEmpty ?'<p>${state.questions[selectedQuestion].question.text}</p>':'')+
                                    (state.questions[selectedQuestion].question.img.trim().isNotEmpty ? '<div align="center"> <img src="${state.questions[selectedQuestion].question.img}" width="80%"></div>':"")+
                                    '</div></div>';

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
                                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                        margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                                          if(solutions[selectedQuestion]) TeXViewDocument(solution, style: TeXViewStyle.fromCSS('padding-top: 15px; padding-bottom: 15px;'))]),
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
                                            // SizedBox(height: 3,),
                                            // Text(state.questions[selectedQuestion].previousYears.toString(),textAlign: TextAlign.end,style: TextStyle(color: Colors.black,fontSize: 12),),
                                            SizedBox(height: 3,),
                                            InkWell(
                                              onTap: (){
                                                setState(() {
                                                  solutions[selectedQuestion] = !solutions[selectedQuestion];
                                                });
                                              },
                                              child: AnimatedContainer(
                                                duration: Duration(milliseconds: 500),
                                                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                                                decoration: BoxDecoration(
                                                    gradient: AppGradient.getColorGradient(widget.arguments.subject.name),
                                                    borderRadius: BorderRadius.circular(5)
                                                ),
                                                child: Center(child: Text(solutions[selectedQuestion]?"Hide Solution":"Show Solution", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500),)),
                                              ),
                                            )
                                          ],
                                        )),
                                  ),
                                ),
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
                                      }, buttonText: "< Previous",linearGradient:AppGradient.getColorGradient(widget.arguments.subject.name)),

                                      InkWell(
                                        onTap: (){
                                          if(state.questions[selectedQuestion].isReported) {
                                            DefaultDialogs(context: context).showDialog(
                                                text: "Do you think this question is Right?",
                                                onSubmitText: "Yes",
                                                onSubmit: () {

                                                  QuestionBankServices.updateReportToWritten(state.questions[selectedQuestion].id, false);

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

                                                  QuestionBankServices.updateReportToWritten(state.questions[selectedQuestion].id, true);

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

                                      selectedQuestion ==  (totalQuestion-1)?SizedBox():DefaultButton(onPressed: (){
                                        if(selectedQuestion<totalQuestion-1){
                                          setState(() {
                                            selectedQuestion++;
                                            _scrollController.animateTo((59.0 * selectedQuestion),duration: const Duration(milliseconds: 300),curve: Curves.easeOut);
                                          });
                                        }
                                      }, buttonText: " Next >",linearGradient: AppGradient.getColorGradient(widget.arguments.subject.name),),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10,),
                              ],
                            );
                          }else{

                            return SpinKitCircle(
                              color: AppColor.examScreenColor,
                              size: 50,
                            );
                          }
                        }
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