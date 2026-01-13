import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/course_chapter.dart';
import 'package:prottoy/models/models.dart';

class CoursesChapterCard extends StatelessWidget {
  const CoursesChapterCard({
    Key key,
    @required this.subject,
    @required this.chapter,
    @required this.onTap,
    @required this.themeProvider,
    this.isDetailsHide = false
  }) : super(key: key);

  final SubjectCourse subject;
  final CourseChapter chapter;
  final Function onTap;
  final ThemeProvider themeProvider;
  final bool isDetailsHide;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(top:8,bottom: 11,right: 8,left: 8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(.7),
          gradient: AppGradientTransparent.getColorGradient(subject.name),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:3.0),
                  child: Image.asset(SubjectIcon.getPath(subject.name),width: 45, height: 45,),
                ),
                Expanded(child: Align(alignment: Alignment.centerLeft,child: Text(chapter.name, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 15, fontWeight: FontWeight.w500),))),
              ],
            ),
            if(!isDetailsHide)SizedBox(height: 3,),
            if(!isDetailsHide)Padding(
              padding: const EdgeInsets.only(left:18.0,right: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppSvg.getPath("topics-icon"),width: 15, height: 15,),
                        SizedBox(width: 10,),
                        Text("${chapter.totalTopics} Topics",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300),),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppSvg.getPath("video-icon"),width: 15, height: 15,),
                        SizedBox(width: 10,),
                        Text("${chapter.totalVideos}  videos",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300),),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        SvgPicture.asset(AppSvg.getPath("clock-icon"),width: 15, height: 15,),
                        SizedBox(width: 10,),
                        Text("${chapter.totalHours}  hours",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300),),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
