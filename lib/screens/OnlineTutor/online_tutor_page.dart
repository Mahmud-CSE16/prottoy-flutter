import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/user_avatar.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/live_class.dart';
import 'package:prottoy/models/youtube_activity.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_player_page.dart';
import 'package:prottoy/services/live_class_services.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

class OnlineTutorPage extends StatefulWidget {
  static const String routeName = "online_tutor_page";

  final CourseArguments arguments;

  const OnlineTutorPage({Key key, this.arguments}) : super(key: key);

  @override
  _OnlineTutorPageState createState() => _OnlineTutorPageState();
}

class _OnlineTutorPageState extends State<OnlineTutorPage> {
  ThemeProvider themeProvider;
  int limit = 15;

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
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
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
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Live Class", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
                // Positioned(
                //   bottom: 0,
                //   right: 15,
                //   child: DefaultButton(
                //     onPressed: () async{
                //       const url = 'https://prottoy.com.bd/tutors';
                //       if (await canLaunch(url)) {
                //       await launch(url);
                //       } else {
                //       //throw 'Could not launch $url';
                //       }
                //     },
                //     buttonText: "See our tutors  ➤",
                //   ),
                // ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: LiveClassServices.getClasses(),
              builder: (context,snapshot){

                APIResponse<List<LiveClass>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<LiveClass> liveClasses = apiResponse.data;

                  if(liveClasses!=null && liveClasses.isNotEmpty){

                    return ListView.separated(
                      padding: EdgeInsets.only(left: 15,right: 15,bottom: 80,top: 10),
                      separatorBuilder: (context,index)=>SizedBox(height: 15,),
                      itemCount: liveClasses.length,
                      itemBuilder: (context,index){

                        WidgetsBinding.instance.addPostFrameCallback((_){

                          if(limit<=liveClasses.length && index==(limit-1)){
                            if(mounted){
                              setState(() {
                                print(limit);
                                limit+=10;
                              });
                            }
                          }

                        });

                        return LiveClassCard(themeProvider: themeProvider, liveClass: liveClasses[index]);
                        },
                      );

                  }else{
                    return Center(child: Text("No Live Class!!",textAlign: TextAlign.center,),);
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            ),
          )
        ],
      ),
    );
  }
}

class LiveClassCard extends StatelessWidget {
  const LiveClassCard({
    Key key,
    @required this.themeProvider,
    @required this.liveClass,
    this.onTap
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final LiveClass liveClass;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap?? (){
        if(isPremiumUser() || !liveClass.isPremium){

          if(liveClass.isFinished && liveClass.videoId!=null && liveClass.videoId.isNotEmpty) {

            Navigator.of(context).pushNamed(YoutubePlayerPage.routeName,arguments: YoutubeVideo(serialNumber: 1,date: liveClass.startAt,title: liveClass.title,description: liveClass.shortDescription,videoId: liveClass.videoId));

          }else{

            if(liveClass.classLink != null && liveClass.classLink.trim().isNotEmpty) {
              DefaultDialogs(context: context).showDialog(
                  text: "Do you want to join\n${liveClass.title} class?",
                  onSubmitText: "Join Now",
                  onSubmit: () async {
                    LiveClassServices.addStudentToLiveClass(liveClass.id);

                    String url = liveClass.classLink;
                    if (await canLaunch(url)) {
                      await launch(url);
                    } else {
                      showInSnackBar(context, "The class is not live yet. Join at the mentioned time", null);
                    }
                  }
              );
            }else{
              DefaultDialogs(context: context).showDialog(text: "The class is not live yet. Join at the mentioned time",onSubmitText: "Okay",onSubmit: (){
                Navigator.pop(context);
              });
            }
          }
        }else{
          DefaultDialogs(context: context).showDialog(text: "This class is Premium. To join the class you should subscribe to one of our subscription plans.",onSubmitText: "See Plan",onSubmit: (){
            Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
          });
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        decoration: BoxDecoration(
          color: themeProvider.themeColor().cardColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: themeProvider.themeColor().smallShadow
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: AppGradientTransparent.getColorGradient("default")
                    ),
                    child: Text("${liveClass.subject!=null && liveClass.subject.isNotEmpty? "${liveClass.subject} | ":""}${liveClass.level}",style: TextStyle(fontSize: 10,fontWeight:FontWeight.w600))
                ),
                Expanded(child: SizedBox()),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 15,vertical: 2),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.9),
                        borderRadius: BorderRadius.circular(10),
                        gradient: AppGradient.getColorGradient('green')
                    ),
                    child: Text("${liveClass.startAt != null? DateFormat("hh:mm aa | dd MMMM").format(liveClass.startAt):""}", style: TextStyle(color: Colors.black,fontSize: 10,fontWeight:FontWeight.w700))),
              ],
            ),
            SizedBox(height: 7,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 UserAvatar(themeProvider: themeProvider,userId: liveClass.tutorId,),
                 SizedBox(width: 5,),
                 Expanded(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.stretch,
                     children: [
                       Padding(
                         padding: const EdgeInsets.symmetric(vertical: 4.0),
                         child: Text("${liveClass.title}", style: TextStyle(fontSize: 15,fontWeight:FontWeight.w500),),
                       ),
                       Text("${liveClass.shortDescription}", style: TextStyle(fontSize: 12,fontWeight:FontWeight.w400),),
                     ],
                   ),
                 )
                ],
              ),
            SizedBox(height: 5,),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    width: 60,
                    alignment: Alignment.center,
                    child: Text(liveClass.isPremium?  "Premium" : "Free",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontWeight: FontWeight.w600,fontSize: 12),)
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    //"Join ➤"
                    if(liveClass.isLive && !liveClass.isFinished) Shimmer.fromColors(
                        baseColor: AppColor.red,
                        highlightColor: themeProvider.themeColor().defaultColor,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Text("Live",style: TextStyle(color: AppColor.red,fontWeight: FontWeight.w600, fontSize: 11),)
                        )
                    ),
                    if(liveClass.isLive && !liveClass.isFinished) SizedBox(width: 7,),
                    Container(
                        padding: EdgeInsets.only(left: 15,right: 15,top: 2,bottom: 5),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            gradient: AppGradient.getColorGradient("default")
                        ),
                        child: Text(liveClass.videoId!=null && liveClass.videoId.trim().isNotEmpty? "View Recordings": liveClass.classLink!=null && liveClass.classLink.trim().isEmpty? "Upcoming" : "Join Class",style: TextStyle(color: Colors.black,fontSize: 12,fontWeight:FontWeight.w700))
                    )
                  ],
                ),
              ],
            )
          ],
        ),
        ),
    );
  }
}