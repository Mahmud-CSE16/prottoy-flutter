import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/models.dart';

import '../colors.dart';
import '../images.dart';

class PracticeExamResultWidget extends StatelessWidget {
  const PracticeExamResultWidget({
    Key key,
    @required this.themeProvider,
    @required this.practiceExamResult,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final PracticeExamResult practiceExamResult;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15,vertical: 13),
      margin: EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        color: themeProvider.themeColor().cardColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: themeProvider.themeColor().smallShadow,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(SubjectIcon.getPath(practiceExamResult.subject),height: 35,fit: BoxFit.fitHeight,),
              SizedBox(width: 7,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(practiceExamResult.subject,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                    Text("Chap: ${practiceExamResult.chapters}",style: TextStyle(fontSize: 12),),
                    //Text("${practiceExamResult.level}",style: TextStyle(fontSize: 12),),
                  ],
                ),
              ),
              Container(
                  width: 44,
                  height: 44,
                  padding: EdgeInsets.all(3),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppGradient.getColorGradient("default"),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FittedBox(child: Text("${practiceExamResult.gotNumber.toStringAsFixed(2)}",style: TextStyle(color: Colors.white, fontSize: 13,fontWeight: FontWeight.w500),)),
                      FittedBox(child: Text("Out of ${practiceExamResult.totalNumber}",style: TextStyle(color: Colors.white, fontSize: 7,fontWeight: FontWeight.w400),)),
                    ],
                  )
              ),
            ],
          ),
          Divider(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.checkmark_alt_circle_fill,size: 20,color: Color(0xFF37C282),),
                  SizedBox(width: 5,),
                  Text("Correct: ${practiceExamResult.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.clear_circled_solid,size: 20,color: Color(0xFFF15858),),
                  SizedBox(width: 5,),
                  Text("Incorrect: ${ practiceExamResult.totalAnswered-practiceExamResult.correctAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.exclamationmark_circle_fill,size: 20,color: Color(0xFF0B80A8),),
                  SizedBox(width: 5,),
                  Text("Skipped: ${ practiceExamResult.totalQuestion-practiceExamResult.totalAnswered}",softWrap: true,maxLines: 1,overflow: TextOverflow.fade,style: TextStyle(color: themeProvider.themeColor().textColor,fontFamily: "NotoSans",fontSize: 12,decoration: TextDecoration.none,fontWeight: FontWeight.w500),),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}