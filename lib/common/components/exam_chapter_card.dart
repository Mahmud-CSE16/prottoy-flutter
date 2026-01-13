import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';

class ExamChapterCard extends StatelessWidget {
  const ExamChapterCard({
    Key key,
    @required this.subject,
    @required this.chapterName,
    @required this.isSelected,
    @required this.onTap,
    @required this.themeProvider,
  }) : super(key: key);

  final SubjectCourse subject;
  final String chapterName;
  final bool isSelected;
  final Function onTap;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(microseconds: 700),
        curve: Curves.linear,
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          gradient: isSelected?AppGradient.getColorGradient(subject.name):AppGradientTransparent.getColorGradient(subject.name),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(3.0),
              child: Image.asset(SubjectIcon.getPath(subject.name),width: 45, height: 45,),
            ),
            Expanded(child: Align(alignment: Alignment.centerLeft,child: Text(chapterName, maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15, fontWeight: FontWeight.w500),))),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  child: Icon(isSelected? CupertinoIcons.checkmark_alt_circle_fill: CupertinoIcons.circle,size: 20,color: AppColor.examScreenColor,),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
