import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Exam/live/live_exam_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_solution_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_videos_page.dart';
import 'package:prottoy/screens/LeaderBoard/live_exam_leaderboard_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:provider/provider.dart';

class LiveExamPrePage extends StatefulWidget {
  static const String routeName = "live_exam_pre_page";

  final LiveExam liveExam;
  LiveExamPrePage({this.liveExam});

  @override
  _LiveExamPrePageState createState() => _LiveExamPrePageState();
}

class _LiveExamPrePageState extends State<LiveExamPrePage> {

  ThemeProvider themeProvider;

  @override
  void dispose() {
    super.dispose();
  }

  int endTime;

  @override
  Widget build(BuildContext context) {

    endTime = widget.liveExam.startAt.millisecondsSinceEpoch;
    bool isStart = false;

    themeProvider = Provider.of<ThemeProvider>(context);

    DateFormat timeFormat = new DateFormat("hh:mm aa");
    DateFormat dateFormat = new DateFormat("dd MMM, yyyy");
    String date = dateFormat.format(widget.liveExam.startAt);
    String startAt = timeFormat.format(widget.liveExam.startAt);
    String endAt = timeFormat.format(widget.liveExam.endAt);

    bool isLive = widget.liveExam.startAt.difference(DateTime.now())<Duration.zero && widget.liveExam.endAt.difference(DateTime.now())>Duration.zero;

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
                      Text("Live Exam", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 260,
                      margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      padding: EdgeInsets.only(top:10,bottom: 10),
                      decoration: BoxDecoration(
                        color: themeProvider.themeColor().cardColor,
                        borderRadius: BorderRadius.only(topRight: Radius.circular(200),topLeft: Radius.circular(200),bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10)),
                        //gradient: AppGradientTransparent.getColorGradient("exam"),
                        boxShadow: themeProvider.themeColor().wideShadow,
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(LevelIcon.getPath(widget.liveExam.level),height: 70,width: 70,),
                                Text("${widget.liveExam.level} | ${widget.liveExam.isPremium?  "Premium" : "Free"}", maxLines: 2, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 10, fontWeight: FontWeight.w400),),
                                SizedBox(height: 2,),
                                Text(widget.liveExam.title, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 16, fontWeight: FontWeight.w500),),
                                SizedBox(height: 2,),
                                Text(widget.liveExam.subTitle, maxLines: 3,textAlign: TextAlign.center, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 12, fontWeight: FontWeight.w400),),
                              ],
                            ),
                          ),
                          Expanded(child: SizedBox(height: 3,)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 7),
                                decoration: BoxDecoration(
                                  color: AppColor.defaultColor.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(5),
                                  //boxShadow: themeProvider.themeColor().shadow,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(AppSvg.getPath("test"),color: AppColor.examScreenColor,height: 17, width: 17,),
                                    SizedBox(width: 5,),
                                    Text("${widget.liveExam.numberOfQuestions} Questions", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
                                  ],
                                ),
                              ),
                              isLive?Text("Live",style:TextStyle(color: Colors.red, fontSize: 15, fontWeight: FontWeight.w700),):SizedBox(),
                              Container(
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 7),
                                decoration: BoxDecoration(
                                  color: AppColor.defaultColor.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(5),
                                  //boxShadow: themeProvider.themeColor().shadow,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(AppSvg.getPath("clock"),color: AppColor.examScreenColor,height: 17, width: 17,),
                                    SizedBox(width: 5,),
                                    Text("${(widget.liveExam.numberOfQuestions * widget.liveExam.timeInMinutesForEachQuestion).round()} minutes", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal:15.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if(!isLive)Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(CupertinoIcons.calendar_circle,size: 17,),
                                    SizedBox(width: 5,),
                                    Text("$date", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 11, fontWeight: FontWeight.w500),),
                                  ],
                                ),
                                SizedBox(width: 10,),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(CupertinoIcons.timer_fill,size: 17,),
                                    SizedBox(width: 5,),
                                    Text("$startAt to $endAt", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13, fontWeight: FontWeight.w500),),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
                    if(widget.liveExam.videos != null && widget.liveExam.videos.isNotEmpty) InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(LiveExamVideosPage.routeName,arguments: widget.liveExam);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          borderRadius: BorderRadius.circular(10),
                          //gradient: AppGradientTransparent.getColorGradient("exam"),
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: AppGradient.getColorGradient("exam"),
                                boxShadow: themeProvider.themeColor().wideShadow,
                              ),
                              child:  SvgPicture.asset(AppSvg.getPath("study"),color: Colors.white,height: 27,),
                            ),
                            SizedBox(width: 15,),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Related Videos",style: TextStyle(fontSize: 17),),
                                  SizedBox(height: 3,),
                                  Text("Get prepared for the exam",style: TextStyle(fontSize: 13,color: themeProvider.themeColor().textColor.withOpacity(.6)),),
                                ],
                              ),
                            ),
                            RightArrowWidget(gradient: AppGradient.getColorGradient("exam"),),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 25,),
                    StreamBuilder(
                      stream: LiveExamServices.getLiveExamResult(widget.liveExam.id),
                      builder: (context,snapshot){
                        APIResponse<LiveExamResult> apiResponse = snapshot.data;

                        if(!snapshot.hasError && apiResponse != null) {
                          LiveExamResult liveExamResult = apiResponse.data;

                          if (liveExamResult != null) {

                            return InkWell(
                              onTap: (){
                                Navigator.of(context).pushNamed(LiveExamLeaderBoardPage.routeName,arguments: liveExamResult);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                                margin: EdgeInsets.symmetric(horizontal: 15),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: themeProvider.themeColor().cardColor,
                                  boxShadow: themeProvider.themeColor().wideShadow,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                                            children: [
                                              Container(
                                                  margin: EdgeInsets.all(3),
                                                  width: 100,
                                                  height: 100,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      gradient: AppGradient.getColorGradient("default"),
                                                      boxShadow: [BoxShadow(color: AppColor.defaultColor.withOpacity(.5),blurRadius: 5,offset: Offset(0,5)),]
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Text("You got",style: TextStyle(color: Colors.white,fontSize: 11,fontWeight: FontWeight.w400),),
                                                      Text("${liveExamResult.gotNumber}",style: TextStyle(color: Colors.white, fontSize: 25,fontWeight: FontWeight.w500),),
                                                      Text("Out of ${liveExamResult.totalNumber}",style: TextStyle(color: Colors.white, fontSize: 11,fontWeight: FontWeight.w400),),
                                                    ],
                                                  )),
                                              SizedBox(),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Icon(CupertinoIcons.checkmark_alt_circle_fill,color: Color(0xFF37C282),),
                                                      SizedBox(width: 10,),
                                                      Text("Correct: ${liveExamResult.correctAnswered}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                                                    ],
                                                  ),
                                                  SizedBox(height: 5,),
                                                  Row(
                                                    children: [
                                                      Icon(CupertinoIcons.clear_circled_solid,color: Color(0xFFF15858),),
                                                      SizedBox(width: 10,),
                                                      Text("Incorrect: ${ liveExamResult.totalAnswered-liveExamResult.correctAnswered}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                                                    ],
                                                  ),
                                                  SizedBox(height: 5,),
                                                  Row(
                                                    children: [
                                                      Icon(CupertinoIcons.exclamationmark_circle_fill,color: Color(0xFF0B80A8),),
                                                      SizedBox(width: 10,),
                                                      Text("Skipped: ${ liveExamResult.totalQuestion-liveExamResult.totalAnswered}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              SizedBox(),
                                            ],
                                          ),
                                        ),
                                        RightArrowWidget(size: 27,),
                                      ],
                                    ),
                                    SizedBox(height: 10,),
                                    SizedBox(height: 36,child: DefaultButton(onPressed: (){
                                      print("View Solution");
                                      Navigator.of(context).pushReplacementNamed(LiveExamSolutionPage.routeName,arguments: widget.liveExam);
                                    }, buttonText: "View Solution"))
                                  ],
                                ),
                              ),
                            );

                          }else{
                            return InkWell(
                              onTap: (){

                                if(isPremiumUser() || !widget.liveExam.isPremium){

                                  if(isStart){
                                    isInternetConnected().then((value){
                                      if(value){
                                        Navigator.of(context).pushReplacementNamed(LiveExamPage.routeName,arguments: widget.liveExam);
                                      }else{
                                        showInSnackBar(context,"No Internet Connected",(){},durationInSeconds: 1);
                                      }
                                    });
                                  }

                                }else{
                                  DefaultDialogs(context: context).showDialog(text: "This exam is for premium users. To access premium exams you should subscribe to one of our subscription plans.",onSubmitText: "See Plan",onSubmit: (){
                                    Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                                  });
                                }
                              },
                              child: Container(
                                height: 150,
                                width: 150,
                                decoration: BoxDecoration(
                                  gradient: AppGradient.getColorGradient("exam"),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: CountdownTimer(
                                    endTime: endTime,
                                    widgetBuilder: (_, CurrentRemainingTime time) {
                                      if (time == null) {
                                        isStart = true;

                                        return Text("Start",style: TextStyle(fontSize: 25), textAlign: TextAlign.center,);
                                      }
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text("Time left",style: TextStyle(fontSize: 15), textAlign: TextAlign.center,),
                                          SizedBox(height: 10,),
                                          Text('${ time.days == null? "":"${time.days}days\n" }'+
                                              '${time.hours==null? "": time.hours<10? "0${time.hours}:":"${time.hours}:"}'+
                                              '${time.min==null? "": time.min<10? "0${time.min}:":"${time.min}:"}'+
                                              '${ time.sec<10? "0${time.sec}":"${time.sec}"}',
                                            style: TextStyle(fontSize: 23),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                            );
                          }
                        }else{
                          return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                        }
                      },
                    ),
                    SizedBox(height: 50,),
                    if(!isPremiumUser()) InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: themeProvider.themeColor().cardColor,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: themeProvider.themeColor().wideShadow,
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              right: 0,
                              child:  ClipRRect(
                                  borderRadius: BorderRadius.only(topRight: Radius.circular(10)),
                                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 45,)),
                            ),
                            Container(
                              height: 80,
                              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 0),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: AppGradient.getColorGradient("default"),
                                      boxShadow: themeProvider.themeColor().wideShadow,
                                    ),
                                    child:  SvgPicture.asset(HomeFeatureIcon.getPath("testYourself"),color: Colors.white,height: 25,),
                                  ),
                                  SizedBox(width: 10,),
                                  Row(
                                    children: [
                                      Text("To access premium live exams\nSubscribe now",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 13,fontWeight: FontWeight.w500),),
                                      SizedBox(width: 15,),
                                      RightArrowWidget(
                                        size: 30,
                                        gradient: AppGradient.getColorGradient("default"),),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
