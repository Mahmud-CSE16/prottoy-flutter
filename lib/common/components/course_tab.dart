import 'package:flutter/material.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';

class CourseTab extends StatelessWidget {
  const CourseTab({
    Key key,
    @required this.tabName,
    @required this.subject,
    @required this.isSelected,
    @required this.onTap,
    @required this.themeProvider,
  }) : super(key: key);

  final String tabName;
  final SubjectCourse subject;
  final bool isSelected;
  final Function onTap;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        padding: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
        margin: EdgeInsets.symmetric(vertical: 0,horizontal: 7),
        decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(width: 1.5,color: isSelected ? AppColor.getColorLight(subject.name):Colors.transparent),
            )
        ),
        child: Center(child: Text(tabName, style: TextStyle(color: isSelected ? AppColor.getColorLight(subject.name):Colors.grey, fontSize: 14, fontWeight: FontWeight.w600),)),
      ),
    );
  }
}