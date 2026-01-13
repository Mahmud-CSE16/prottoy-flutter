import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/cancel_widget.dart';
import 'package:prottoy/common/components/static_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/mcq_exam_result_arguments.dart';

// ignore: must_be_immutable
class McqExamResultBottomSheet extends StatelessWidget {
  final ThemeProvider themeProvider;
  final McqExamResultArguments mcqExamResultArguments;
  final Function solutionTap;
  McqExamResultBottomSheet({@required this.themeProvider,@required this.mcqExamResultArguments,@required this.solutionTap});

  String greeting;

  @override
  Widget build(BuildContext context) {

    double accuracy = mcqExamResultArguments.totalAnswered == 0? 0:((mcqExamResultArguments.totalCorrectAnswer/ mcqExamResultArguments.totalAnswered)*100);
    double percentage = (mcqExamResultArguments.totalCorrectAnswer/mcqExamResultArguments.totalQuestion)*100;

    print(percentage);

    greeting = getResultGreeting(percentage);

    return Container(
      padding: EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: themeProvider.themeColor().backgroundColor,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20),)
        //borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10,),
                    Text(mcqExamResultArguments.examArguments.subject.name,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500),),
                    Text("Chapters ${mcqExamResultArguments.examArguments.selectedChapters}",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w400),),
                  ],
                ),
              ),
              CancelWidget(
                size: 32,
                onTap: (){
                  solutionTap();
                },
              )
            ],
          ),
          SizedBox(height: 10,),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text("Performance: ",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15,fontWeight: FontWeight.w400)),
              Text(greeting,style: TextStyle(color: Color(0xFF37C282),fontSize: 20,fontWeight: FontWeight.w500)),
            ],
          ),
          SizedBox(height: 5,),
          Text("${getResultGreetingText(greeting)}",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w300)),
          SizedBox(height: 15,),
          Text("Score & Solution",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500)),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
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
                    Text("${mcqExamResultArguments.achieveMark}",style: TextStyle(color: Colors.white, fontSize: 25,fontWeight: FontWeight.w500),),
                    Text("Out of ${mcqExamResultArguments.totalMark}",style: TextStyle(color: Colors.white, fontSize: 11,fontWeight: FontWeight.w400),),
                  ],
                )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Row(
                    children: [
                      Icon(CupertinoIcons.checkmark_alt_circle_fill,color: Color(0xFF37C282),),
                      SizedBox(width: 10,),
                      Text("Correct: ${mcqExamResultArguments.totalCorrectAnswer}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Row(
                    children: [
                      Icon(CupertinoIcons.clear_circled_solid,color: Color(0xFFF15858),),
                      SizedBox(width: 10,),
                      Text("Incorrect: ${ mcqExamResultArguments.totalAnswered-mcqExamResultArguments.totalCorrectAnswer}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                    ],
                  ),
                  SizedBox(height: 5,),
                  Row(
                    children: [
                      Icon(CupertinoIcons.exclamationmark_circle_fill,color: Color(0xFF0B80A8),),
                      SizedBox(width: 10,),
                      Text("Skipped: ${ mcqExamResultArguments.totalQuestion-mcqExamResultArguments.totalAnswered}",style: TextStyle(fontSize: 13,fontWeight: FontWeight.w400),),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 10,),
            ],
          ),
          SizedBox(height: 20,),
          Center(
            child: InkWell(
              onTap: solutionTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 7),
                decoration: BoxDecoration(
                  gradient: AppGradient.getColorGradient("default"),
                  borderRadius: BorderRadius.circular(7.0),
                ),
                child:Text('View solutions',style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w700)),
              ),
            ),
          ),
          SizedBox(height: 20,),
          Text("Statics",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w500)),
          SizedBox(height: 10,),
          Row(
            children: [
              Expanded(child: StaticWidget(themeProvider: themeProvider, iconData: CupertinoIcons.checkmark_alt_circle_fill ,calculatedText: "${accuracy.toStringAsFixed(1)}%",staticName: "Accuracy rate",color: Color(0xFF289F68),)),
              SizedBox(width: 15,),
              Expanded(child: StaticWidget(themeProvider: themeProvider, iconData: CupertinoIcons.time_solid ,calculatedText: "${mcqExamResultArguments.timeSpend}",staticName: "Time left",color: Color(0xFF4E33AA),)),
            ],
          ),
        ],
      ),);
  }
}