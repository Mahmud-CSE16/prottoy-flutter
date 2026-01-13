import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/screens/Exam/challenge/challage_exam_bloc/challenge_exam_bloc.dart';
import 'package:prottoy/screens/Exam/challenge/challenge_exam_page.dart';
import 'package:prottoy/screens/Exam/challenge/user_list_page.dart';
import 'package:provider/provider.dart';

class ChallengePage extends StatefulWidget {
  static const String routeName = "challenge_page";


  final ExamArguments arguments;
  ChallengePage({@required this.arguments});

  @override
  _ChallengePageState createState() => _ChallengePageState();
}

class _ChallengePageState extends State<ChallengePage> {

  ThemeProvider themeProvider;
  var opponentUser;


  void _blocListener(BuildContext context,ChallengeExamState state){
    print(state);
    if(state is ChallengeExamErrorState){
      showInSnackBar(context, state.errorMessage, (){}, durationInSeconds: 2);
    }else if(state is ChallengeSentState){
      Fluttertoast.showToast(msg: "Challenge sent");
      Navigator.of(context).pushReplacementNamed(ChallengeExamPage.routeName, arguments: state.challengeExam);
    }
  }


  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    return SafeArea(
      top: false,
      child: Scaffold(
        body: BlocListener<ChallengeExamBloc, ChallengeExamState>(
          listener: _blocListener,
          child: Column(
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
                          Text("Challenge a friend", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                      child: Row(
                        children: [
                          Image.asset(SubjectIcon.getPath(widget.arguments.subject.name),width: 80,height: 80,),
                          SizedBox(width: 5,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.arguments.subject.name, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 20, fontWeight: FontWeight.w500),),
                              SizedBox(height: 2,),
                              Text("Chapters ${widget.arguments.selectedChapters}", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w500),),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        gradient: AppGradientTransparent.getColorGradient("exam"),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: themeProvider.themeColor().wideShadow,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left:15.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Invite your friends to challenge",style:TextStyle(color: themeProvider.themeColor().textColor, fontSize: 15, fontWeight: FontWeight.w500)),
                                  SizedBox(height: 15,),
                                  InkWell(
                                    onTap: ()async{
                                      var _user = await Navigator.of(context).pushNamed(UserListPage.routeName);
                                      if(_user!=null){
                                        setState(() {
                                          opponentUser = _user;
                                        });
                                      }
                                    },
                                    child: Row(
                                      children: [
                                        Text("Select Friend",style:TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500)),
                                        SizedBox(width: 10,),
                                        RightArrowWidget(gradient: AppGradient.getColorGradient("exam"),)
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top:15.0,right: 15.0),
                            child: SvgPicture.asset(AppSvg.getPath("refer-img"),height: 100,),
                          ),
                        ],
                      ),
                    ),

                    if(opponentUser!=null)Padding(
                      padding: const EdgeInsets.symmetric(vertical:15.0),
                      child: Column(
                        children: [
                          ChallengeUserWidgetWidget(
                              themeProvider: themeProvider,
                              user: opponentUser,
                              onTap: (){
                                setState(() {
                                  opponentUser = null;
                                });
                              }
                          ),
                          SizedBox(height: 20,),
                          BlocBuilder<ChallengeExamBloc,ChallengeExamState>(
                            buildWhen: (previous,current)=> current is ChallengeSendingState || current == null,
                            builder: (context,state){
                              if(state is ChallengeSendingState){
                                return SpinKitCircle(color: AppColor.examScreenColor);
                              }else{
                                return InkWell(
                                  onTap: (){
                                    BlocProvider.of<ChallengeExamBloc>(context).add(ChallengeNowEvent(examArguments: widget.arguments,opponentUser: opponentUser));
                                  },
                                  child: Container(
                                    width: 200,
                                    height: 40,
                                    alignment: Alignment.center,
                                    constraints: BoxConstraints(minWidth: 80),
                                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                                    decoration: BoxDecoration(
                                      gradient: AppGradient.getColorGradient("exam"),
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    child: Text("Challenge now",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
