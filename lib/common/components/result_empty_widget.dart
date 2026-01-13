import 'package:flutter/material.dart';
import 'package:prottoy/common/components/right_arrow_widget.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';

class ResultEmptyWidget extends StatelessWidget {
  const ResultEmptyWidget({
    Key key,
    @required this.themeProvider,
  }) : super(key: key);

  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: (){
          Navigator.of(context).pushNamed(ExamPage.routeName,arguments: "HSC");
        },
        child: Row(
          children: [
            Text("Take test first", style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: themeProvider.themeColor().defaultColor),),
            SizedBox(width: 10,),
            RightArrowWidget(size: 22,),
          ],
        )
    );
  }
}
