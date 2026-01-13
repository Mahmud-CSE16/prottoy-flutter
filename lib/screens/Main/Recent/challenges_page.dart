import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/challenge_exam_widget.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/challenge_exam.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class ChallengesPage extends StatefulWidget {
  static const String routeName = "challenges_page";
  @override
  _ChallengesPageState createState() => _ChallengesPageState();
}

class _ChallengesPageState extends State<ChallengesPage> {
  ThemeProvider themeProvider;

  int limit = 10;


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
                          Text("Challenges", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: StreamBuilder(
              stream: ChallengeExamServices.getChallenges(limit),
              builder: (context,snapshot){

                APIResponse<List<ChallengeExam>> apiResponse = snapshot.data;

                if(!snapshot.hasError && apiResponse != null) {
                  List<ChallengeExam> challenges = apiResponse.data;

                  if(challenges!=null){

                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: ListView.builder(
                        padding: EdgeInsets.only(top: 5,),
                        itemCount: challenges.length,
                        itemBuilder: (context,index){

                          WidgetsBinding.instance.addPostFrameCallback((_){

                            if(limit<=challenges.length && index==(limit-1)){
                              if(mounted){
                                setState(() {
                                  print(limit);
                                  limit+=10;
                                });
                              }
                            }

                          });

                          return ChallengeExamWidget(challengeExam: challenges[index]);
                        },
                      ),
                    );

                  }else{
                    return SizedBox();
                  }

                }else{
                  return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
                }
              },
            )
          ),
        ],
      ),
    );
  }
}
