import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/default_button.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/course_chapter.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_subscription.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';

class CoursesSubscriptionCard extends StatelessWidget {
  const CoursesSubscriptionCard({
    Key key,
    @required this.course,
    @required this.themeProvider,
    this.isButtonHide = false
  }) : super(key: key);

  final UserSubscriptionCourse course;
  final ThemeProvider themeProvider;
  final bool isButtonHide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
      margin: EdgeInsets.symmetric(horizontal: 0,vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.7),
        gradient: AppGradientTransparent.getColorGradient(course.name),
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
                child: Image.asset(SubjectIcon.getPath(SubjectCourse.getSubject(course.courseId).name),width: 50, height: 50,),
              ),
              Expanded(child: Align(alignment: Alignment.centerLeft,child: Text(course.name, maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18, fontWeight: FontWeight.w500),))),
              if(!isButtonHide)DefaultButton(onPressed:null, buttonText: "Renew",linearGradient: AppGradient.getColorGradient(course.name),),
            ],
          ),
          SizedBox(height: 8,),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Row(
              //   mainAxisSize: MainAxisSize.min,
              //   children: [
              //     Icon(CupertinoIcons.calendar_badge_plus,size: 17,),
              //     SizedBox(width: 5,),
              //     Text("Start: ${DateFormat("dd MMM, yyyy").format(course.startAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
              //   ],
              // ),
              // SizedBox(width: 10,),
              !course.endAt.difference(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day)).isNegative ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.calendar_badge_minus,size: 17,),
                  SizedBox(width: 5,),
                  Text("Expire at:  ${DateFormat("dd MMM, yyyy").format(course.endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 13, fontWeight: FontWeight.w500),),
                ],
              ):Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.calendar_badge_minus,color: AppColor.red,size: 17,),
                  SizedBox(width: 5,),
                  Text("Expired:  ${DateFormat("dd MMM, yyyy").format(course.endAt)}", maxLines: 1,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color: AppColor.red,fontSize: 13, fontWeight: FontWeight.w700),)
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
