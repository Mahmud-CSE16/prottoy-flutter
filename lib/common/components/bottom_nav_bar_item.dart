import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/challenge_exam.dart';
import 'package:prottoy/models/live_exam.dart';
import 'package:prottoy/singleton/result_provider.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/services/challenge_exam_services.dart';
import 'package:prottoy/services/live_exam_services.dart';
import 'package:provider/provider.dart';



// ignore: must_be_immutable
class BottomNavTabItem extends StatelessWidget {

  final String title;
  final String iconPath;
  final bool isTaped;
  final Function onTap;

  BottomNavTabItem({this.title,this.iconPath,this.isTaped,this.onTap});

  ThemeProvider themeProvider;
  ResultProvider resultProvider;
  CollectionReference userChatRef = FirebaseFirestore.instance.collection("AskQuestions").doc("users").collection(CurrentUserProvider().getUser().uid);
  DocumentReference userLastVisitRef = FirebaseFirestore.instance.collection("AskQuestions").doc("lastVisited").collection('users').doc(CurrentUserProvider().getUser().uid);


  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context,listen: false);
    resultProvider = Provider.of<ResultProvider>(context,listen: false);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: isTaped ?Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: themeProvider.bottomNavTheme().color,width: 7),
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF75CBBF),
                    Color(0xFF075E54),
                  ]
              )
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(iconPath, height: 22, fit: BoxFit.fitHeight,color: Colors.white,),
                FittedBox(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(title,style: TextStyle(color: Colors.white,fontSize: 10,),)),
                )
              ],
            ),
          ),
        ) : Center(child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          SizedBox(height: 7,),
          if(title == "Recent") Row(
            mainAxisSize: MainAxisSize.min,
            children: [

              StreamBuilder(
                stream: ChallengeExamServices.getNotAcceptedChallenges(),
                builder: (context,snapshot){

                  try{
                    APIResponse<List<ChallengeExam>> apiResponse = snapshot.data;

                    if(!snapshot.hasError && apiResponse != null) {
                      List<ChallengeExam> challenges = apiResponse.data;

                      if(challenges!=null && challenges.length!=0){

                        return Container(
                          margin: EdgeInsets.all(3),
                          padding: EdgeInsets.all(2.5),
                          decoration: BoxDecoration(
                              color: AppColor.red,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(
                                  color: AppColor.red, blurRadius: 3)
                              ]
                          ),
                        );
                      }
                    }
                  }catch(e){
                    return SizedBox(height: 10,);
                  }

                  return SizedBox(height: 10,);
                },
              ),
              StreamBuilder(
                  stream: LiveExamServices.getLiveExams(),
                  builder: (context,snapshot){

                    try{
                      if(snapshot.data!=null && !snapshot.data.error){
                        List<LiveExam> liveExams = snapshot.data.data;

                        if(liveExams!=null && liveExams.isNotEmpty) {
                          return Container(
                            margin: EdgeInsets.all(3),
                            padding: EdgeInsets.all(2.5),
                            decoration: BoxDecoration(
                                color: AppColor.examScreenColor,
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: AppColor.examScreenColor,blurRadius: 3)]
                            ),
                          );
                        }
                      }
                    }catch(e){
                      return SizedBox(height: 10,);
                    }

                    return SizedBox(height: 10,);
                  }
              ),
            ],
          ),
          if(title == "Ask")StreamBuilder(
              stream:  userChatRef.orderBy('timestamp',descending: true).limit(1).snapshots(),
              builder: (context,snapshots){
                try{
                  if(snapshots.hasData && snapshots.data!=null &&snapshots.data.documents.length != 0) {

                    DocumentSnapshot item = snapshots.data.documents[0] ;

                    if(item.exists) {
                      //print(item.data()["timestamp"].toDate());

                      return StreamBuilder(
                        stream: userLastVisitRef.snapshots(),
                        builder: (context,snapshot){

                          if(snapshot.hasData){

                            DateTime lastMessage = (item.data() as Map<String, dynamic> )["timestamp"].toDate();
                            DateTime userVisitedAt = snapshot.data.data()["userVisitedAt"].toDate();

                            if(lastMessage.isAfter(userVisitedAt)){
                              return Container(
                                margin: EdgeInsets.all(3),
                                padding: EdgeInsets.all(2.5),
                                decoration: BoxDecoration(
                                    color: AppColor.red,
                                    shape: BoxShape.circle,
                                    boxShadow: [BoxShadow(
                                        color: AppColor.red, blurRadius: 3)
                                    ]
                                ),
                              );
                            }
                          }

                          return SizedBox(height: 10,);
                        },
                      );

                    }
                  }
                }catch(e){
                  return SizedBox(height: 10,);
                }


                return SizedBox(height: 10,);
              },
            ) /*StreamBuilder(
                      stream: resultProvider.result == null ? null : AskQuestionServices.getLatestAskQuestions(resultProvider.result.askQuestionSeenAt),
                      builder: (context,snapshots){
                        try{
                          if(snapshots.hasData && snapshots.data!=null && snapshots.data.data.length != 0) {

                            return Container(
                              margin: EdgeInsets.all(3),
                              padding: EdgeInsets.all(2.5),
                              decoration: BoxDecoration(
                                  color: AppColor.red,
                                  shape: BoxShape.circle,
                                  boxShadow: [BoxShadow(
                                      color: AppColor.red, blurRadius: 3)
                                  ]
                              ),
                            );

                          }
                        }catch(e){
                          return SizedBox(height: 10,);
                        }


                        return SizedBox(height: 10,);
                      },
                    )*/,

            if(title.compareTo("Ask")!=0 && title.compareTo("Recent")!=0)SizedBox(height: 10,),
            ShaderMask(
              shaderCallback: (bounds)=>AppGradient.getColorGradient("default").createShader(bounds),
              child: SvgPicture.asset(iconPath,color: Colors.white, height: 27, fit: BoxFit.fitWidth,)
            ),
          ],
        )),
      ),
    );
  }
}
