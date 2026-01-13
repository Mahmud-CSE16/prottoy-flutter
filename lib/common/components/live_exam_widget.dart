import 'package:flutter/material.dart';
import 'package:prottoy/common/components/right_arrow_widget.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/live_exam.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:prottoy/screens/Exam/live_exam_list_page.dart';
import 'package:prottoy/services/live_exam_services.dart';

import '../colors.dart';
import 'live_exam_small_card.dart';

class LiveExamWidget extends StatelessWidget {
  const LiveExamWidget({
    Key key,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: LiveExamServices.getLiveExams(),
        builder: (context,snapshot){

          if(snapshot.data!=null && !snapshot.data.error){
            List<LiveExam> liveExams = snapshot.data.data;

            if(liveExams != null && liveExams.isNotEmpty) {

              liveExams = liveExams.reversed.toList();

              return InkWell(
                onTap: (){
                  Navigator.pushNamed(context, LiveExamListPage.routeName);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      border: Border.all(color: themeProvider.themeColor().defaultColor,width: .5),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Live Exams",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                                  Text("${liveExams.length} Upcoming Exams",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11,fontWeight: FontWeight.w300),),
                                ],
                              ),
                            ),
                            RightArrowWidget(gradient: AppGradient.getColorGradient("exam"),size: 25,),
                          ],
                        ),
                      ),
                      Container(
                        height: 130,
                        child: ListView.builder(
                            padding: EdgeInsets.only(top: 10),
                            itemCount: liveExams.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return Container(
                                alignment: Alignment.topLeft,
                                child: Center(
                                  child: LiveExamSmallCard(
                                    themeProvider: themeProvider,
                                    liveExam: liveExams[index],
                                    onTap: () {
                                      Navigator.of(context).pushNamed(
                                          LiveExamPrePage.routeName,
                                          arguments: liveExams[index]);
                                    },
                                  ),
                                ),
                              );
                            }
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

          }

          //error
          return InkWell(
            onTap: (){
              Navigator.pushNamed(context, LiveExamListPage.routeName);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal:10,vertical: 10),
              decoration: BoxDecoration(
                  border: Border.all(color: themeProvider.themeColor().defaultColor,width: .5),
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Live Exams",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 17,fontWeight: FontWeight.w500),),
                        Text("No Exam | Upcoming exams will show here",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 11,fontWeight: FontWeight.w300),),
                      ],
                    ),
                  ),
                  RightArrowWidget(gradient: AppGradient.getColorGradient("exam"),size: 25,),
                ],
              ),
            ),
          );
        }
    );
  }
}