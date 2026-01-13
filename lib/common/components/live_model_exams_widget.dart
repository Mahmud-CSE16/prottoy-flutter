import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:prottoy/services/services.dart';

class LiveModelExamsWidget extends StatelessWidget {
  const LiveModelExamsWidget({
    Key key,
    @required this.themeProvider,
    @required this.level
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String level;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StreamBuilder(
              stream: LiveExamServices.getModelExams(level),
              builder: (context,snapshot){

                if(snapshot.data!=null && !snapshot.data.error){
                  List<LiveExam> liveExams = snapshot.data.data;

                  if(liveExams.isNotEmpty) {
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      height: 150,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: liveExams.length,
                          itemBuilder: (context, index) {
                            return LiveExamCard(
                              themeProvider: themeProvider,
                              liveExam: liveExams[index],
                              onTap: () {
                                Navigator.of(context).pushNamed(LiveExamPrePage.routeName, arguments: liveExams[index]);
                              },
                            );
                          }
                      ),
                    );
                  }

                }

                //error
                return Container(
                  padding: EdgeInsets.symmetric(vertical: 25),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: AppGradientTransparent.getColorGradient("exam"),
                    boxShadow: themeProvider.themeColor().wideShadow,
                  ),
                  child: Column(
                    children: [
                      SvgPicture.asset(AppSvg.getPath("no-live-exam"),height: 60,),
                      SizedBox(height: 5,),
                      Text("No model exam going on now"),
                    ],
                  ),
                );
              }
          )
        ],
      ),
    );
  }
}