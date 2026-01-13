import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/question_option_button.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/models.dart';
import 'package:provider/provider.dart';
import 'package:swipe_gesture_recognizer/swipe_gesture_recognizer.dart';

import 'live_exam_bloc/live_exam_bloc.dart';


class LiveExamSolutionPage extends StatefulWidget {
  static const String routeName = "live_exam_solution_page";

  final LiveExam liveExam;


  LiveExamSolutionPage({this.liveExam});

  @override
  _LiveExamSolutionPageState createState() => _LiveExamSolutionPageState();
}

class _LiveExamSolutionPageState extends State<LiveExamSolutionPage> {
  ThemeProvider themeProvider;

  final _scrollController = ScrollController();


  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  int totalQuestion=0;
  int selectedQuestion=0;
  List<MCQQuestion> _questions = [];


  void _blocListener(BuildContext context, LiveExamState state){
    print(state);
    if(state is LiveExamErrorState){
      showInSnackBar(context, state.errorMessage, (){
        BlocProvider.of<LiveExamBloc>(context).add(LiveExamInItEvent(questionList: widget.liveExam.questionList,numberOfQuestions: widget.liveExam.numberOfQuestions));});
    }
  }


  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    BlocProvider.of<LiveExamBloc>(context).add(LiveExamInItEvent(questionList: widget.liveExam.questionList,numberOfQuestions: widget.liveExam.numberOfQuestions));
  }

  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    TransformationController transformationController = TransformationController();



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
                                Navigator.of(context).pop();
                              },
                            ),
                            SizedBox(height: 15,),
                            Text(widget.liveExam.title, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocListener<LiveExamBloc,LiveExamState>(
                listener: _blocListener,
                child: Scaffold(
                  key: _scaffoldKey,
                  body: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: BlocBuilder<LiveExamBloc,LiveExamState>(
                            buildWhen: (previous, current) => (current is LiveQuestionsLoadingState || current is LiveQuestionsLoadedState) && (previous != current),
                            builder:(context,state){
                              if(state is LiveQuestionsLoadedState){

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
                                              gradient: AppGradientTransparent.getColorGradient('exam'),
                                              border: Border(
                                                bottom: selectedQuestion == i?  BorderSide(color: AppColor.examScreenColor,width: 4):BorderSide.none,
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
                                                              TeXViewDocument(answer+solution, style: TeXViewStyle.fromCSS('padding-top: 15px; padding-bottom: 15px;'))]),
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
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  children: [
                                                    QuestionOptionButton(
                                                      onTap: () {
                                                      },
                                                      buttonText: "a",
                                                      buttonGradient: _questions[selectedQuestion].answer == 1 ? AppGradient.getColorGradient("exam"):null,
                                                      buttonBorderColor: _questions[selectedQuestion].answer == 1 ? Colors.transparent:AppColor.examScreenColor,
                                                      textColor: _questions[selectedQuestion].answer == 1 ? Colors.white : AppColor.examScreenColor,
                                                    ),
                                                    QuestionOptionButton(
                                                      onTap: () {
                                                      },
                                                      buttonText: "b",
                                                      buttonGradient: _questions[selectedQuestion].answer == 2 ? AppGradient.getColorGradient("exam"):null,
                                                      buttonBorderColor: _questions[selectedQuestion].answer == 2 ? Colors.transparent:AppColor.examScreenColor,
                                                      textColor: _questions[selectedQuestion].answer == 2 ? Colors.white : AppColor.examScreenColor,
                                                    ),
                                                    QuestionOptionButton(
                                                      onTap: () {
                                                      },
                                                      buttonText: "c",
                                                      buttonGradient: _questions[selectedQuestion].answer == 3 ? AppGradient.getColorGradient("exam"):null,
                                                      buttonBorderColor: _questions[selectedQuestion].answer == 3 ? Colors.transparent:AppColor.examScreenColor,
                                                      textColor: _questions[selectedQuestion].answer == 3 ? Colors.white : AppColor.examScreenColor,
                                                    ),
                                                    QuestionOptionButton(
                                                      onTap: () {
                                                      },
                                                      buttonText: "d",
                                                      buttonGradient: _questions[selectedQuestion].answer == 4 ? AppGradient.getColorGradient("exam"):null,
                                                      buttonBorderColor: _questions[selectedQuestion].answer == 4 ? Colors.transparent:AppColor.examScreenColor,
                                                      textColor: _questions[selectedQuestion].answer == 4 ? Colors.white : AppColor.examScreenColor,
                                                    ),
                                                    if (option5 != null) QuestionOptionButton(
                                                      onTap: () {
                                                      },
                                                      buttonText: "e",
                                                      buttonGradient: _questions[selectedQuestion].answer == 5 ? AppGradient.getColorGradient("exam"):null,
                                                      buttonBorderColor: _questions[selectedQuestion].answer == 5 ? Colors.transparent:AppColor.examScreenColor,
                                                      textColor: _questions[selectedQuestion].answer == 5 ? Colors.white : AppColor.examScreenColor,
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


                                return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                              }
                            }
                        ),
                      ),
                    ],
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
