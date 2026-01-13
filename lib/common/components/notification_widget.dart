import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/video_card_shimmer.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/push_notificaton.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:prottoy/screens/Exam/exam_page.dart';
import 'package:prottoy/screens/Main/AskQuestion/live_chat_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:url_launcher/url_launcher.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    Key key,
    @required this.pushNotification,
    @required this.themeProvider,
  }) : super(key: key);

  final PushNotification pushNotification;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    return InkWell(

      onTap: (){
        if(pushNotification.notificationType == "LiveExam"){
          Navigator.of(context).pushNamed(ExamPage.routeName,arguments: pushNotification.level??"HSC");
        }else if(pushNotification.notificationType == "Course"){
          Navigator.of(context).pushNamed(CourseSubjectsPage.routeName,arguments: pushNotification.level??"HSC");
        }else if(pushNotification.notificationType == "Subscription"){
          Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName,arguments: pushNotification.level??"HSC");
        }else if(pushNotification.notificationType == "LiveClass"){
          Navigator.of(context).pushNamed(OnlineTutorPage.routeName,arguments: pushNotification.level??"HSC");
        }else if(pushNotification.notificationType == "AskQuestion"){
          Navigator.of(context).pushNamed(LiveChatPage.routeName,arguments: pushNotification.level??"HSC");
        }
      },

      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: themeProvider.themeColor().cardColor
        ),
        child: Column(
          children: [
            if(pushNotification.image!=null && pushNotification.image.isNotEmpty) Column(
              children: [
                Container(
                  width: SizeConfig.screenWidth,
                  height: SizeConfig.screenWidth*.4,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: CachedNetworkImage(imageUrl: pushNotification.image,placeholder: (context,url) => VideoCardShimmer(),fit: BoxFit.fitWidth,errorWidget: (context,url,error) => SvgPicture.asset(AppSvg.getPath("logo")) ,),
                ),
                SizedBox(height: 7,),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(3),
                  child: Icon(Icons.notifications_active_rounded,size: 25,),
                ),
                SizedBox(width: 10,),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: Text(pushNotification.title,style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500))),
                        if(pushNotification.notificationType!=null && pushNotification.notificationType.isNotEmpty) RightArrowWidget(size: 22,),
                      ],
                    ),
                    SizedBox(height: 5,),
                    Linkify(
                      onOpen: (link) async {
                        if (await canLaunch(link.url)) {
                          await launch(link.url);
                        } /*else {
                            throw 'Could not launch $link';
                          }*/
                      },
                      text:pushNotification.body,style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 13, fontWeight: FontWeight.w500),),
                    Divider(color: themeProvider.themeColor().defaultColor.withOpacity(.5),height: 7,),
                    Row(
                      children: [
                        if(pushNotification.level != null && pushNotification.level.isNotEmpty) Text("${pushNotification.level}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 10),textAlign: TextAlign.end,softWrap: true,overflow: TextOverflow.ellipsis,),
                        Expanded(child: Text("${DateFormat("dd MMM, yyyy hh:mm aa").format(pushNotification.createdAt)}",style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.6),fontSize: 9),textAlign: TextAlign.end,softWrap: true,overflow: TextOverflow.ellipsis,)),
                      ],
                    ),
                  ],
                ))
              ],
            ),
          ],
        ),
      ),
    );
  }
}