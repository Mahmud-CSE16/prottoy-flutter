
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/video_card_shimmer.dart';
import 'package:prottoy/common/components/video_item_error_card.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/video_player_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/course_important_singleton.dart';
import 'package:prottoy/models/video.dart';
import 'package:prottoy/models/vimeo_video.dart';
import 'package:prottoy/screens/Courses/video_player/video_player_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/services/vimeo_api_services.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CourseVideoWidget extends StatelessWidget {
  CourseVideoWidget({
    Key key,
    @required this.themeProvider,
    @required this.videoID,
    @required this.course,
    @required this.topicNumber,
    @required this.videoNumber
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final String videoID;
  final SubjectCourse course;
  final int topicNumber;
  final int videoNumber;

  CourseIsImportantProvider courseIsImportantProvider;

  @override
  Widget build(BuildContext context) {

    courseIsImportantProvider = Provider.of<CourseIsImportantProvider>(context);

    try {
      return StreamBuilder(
        stream: CourseServices.getVideo(videoID.trim()),
        builder: (context, streamSnapshot) {
          APIResponse<Video> apiResponse = streamSnapshot.data;

          if (!streamSnapshot.hasError && apiResponse != null) {
            Video video = apiResponse.data;

            if (video != null) {
              //get video from vimeo

              if(courseIsImportantProvider.isImportant){
                if(video.important){
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: FutureBuilder(
                      future: VimeoApiServices.getVideo(video.vimeoId.trim()),
                      builder: (context, futureSnapshot) {
                        APIResponse<VimeoVideo> apiResponse = futureSnapshot.data;

                        if (!streamSnapshot.hasError && apiResponse != null) {
                          VimeoVideo vimeoVideo = apiResponse.data;

                          if (vimeoVideo != null) {

                            return InkWell(
                              onTap: () {
                                if((videoNumber < 1 && topicNumber <= 1) || video.type == "Outline" || isCourseSubscribed(course) || !isCrossedWatchLimit() || isWatchedWithinMonth(videoID)) {
                                  Navigator.of(context).pushNamed(VideoPlayerPage.routeName, arguments: VideoPlayerArguments(video: video, vimeoVideo: vimeoVideo));
                                }else{
                                  DefaultDialogs(context: context).showDialog(text: "This is paid content. Please see our subscription plan.",onSubmitText: "See Plan",onSubmit: (){
                                    Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                                  });
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: themeProvider.themeColor().cardColor,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: themeProvider.themeColor().smallShadow
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 200,
                                      height: 200 * (9 / 16),
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10)),
                                      child: Stack(
                                        children: [
                                          CachedNetworkImage(

                                            placeholder: (context, url) => VideoCardShimmer(),
                                            errorWidget: (context, url, error) => Container(padding: EdgeInsets.all(115),child: SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,)),
                                            imageUrl: vimeoVideo.thumbnailUrl,
                                            fit: BoxFit.cover,

                                          ),
                                          Center(
                                              child: Container(
                                                  height: 38,
                                                  width: 38,
                                                  padding: EdgeInsets.all(9),
                                                  decoration: BoxDecoration(
                                                      color: themeProvider
                                                          .themeColor()
                                                          .cardColor,
                                                      shape: BoxShape.circle
                                                  ),
                                                  child: FittedBox(child: SvgPicture.asset(AppSvg.getPath( ((videoNumber <1 && topicNumber <=1) || video.type == "Outline" || isCourseSubscribed(course) || !isCrossedWatchLimit() || isWatchedWithinMonth(videoID))?"play-icon":"lock"),)
                                                  )
                                              )
                                          ),
                                          Positioned(
                                            right: 7,
                                            bottom: 4,
                                            child: Text("${(vimeoVideo.duration / 60).round()}:${vimeoVideo.duration % 60 < 10 ? "0" + (vimeoVideo.duration % 60).toString() : vimeoVideo.duration % 60}",
                                              style: TextStyle(color: AppColor.green, fontSize: 12,fontWeight: FontWeight.w500),),
                                          ),
                                          if(video.important)Positioned(
                                            right: 7,
                                            top: 7,
                                            child: SvgPicture.asset(
                                              AppSvg.getPath("star"), height: 20,
                                              width: 20,),
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 5,),
                                    Expanded(child: Text("${SubjectCourse.getSubject(video.subjectId).name}${video.name!=null?" | Chapter-${video.chapter}":""} | ${video.name}", style: TextStyle(
                                        fontSize: 13, fontWeight: FontWeight.w500),)),
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return VideoItemErrorCard(video:video);
                          }
                        } else {
                          return VideoItemShimmer();
                        }
                      },
                    ),
                  );
                }else{
                  return SizedBox();
                }
              }else{
                return Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: FutureBuilder(
                    future: VimeoApiServices.getVideo(video.vimeoId.trim()),
                    builder: (context, futureSnapshot) {
                      APIResponse<VimeoVideo> apiResponse = futureSnapshot.data;

                      if (!streamSnapshot.hasError && apiResponse != null) {
                        VimeoVideo vimeoVideo = apiResponse.data;

                        if (vimeoVideo != null) {

                          return InkWell(
                            onTap: () {
                              if((videoNumber < 1 && topicNumber <=1) || video.type == "Outline" || isCourseSubscribed(course) || !isCrossedWatchLimit() || isWatchedWithinMonth(videoID)) {
                                Navigator.of(context).pushNamed(VideoPlayerPage.routeName, arguments: VideoPlayerArguments(video: video, vimeoVideo: vimeoVideo));
                              }else{
                                DefaultDialogs(context: context).showDialog(text: "This is paid content. Please see our subscription plan.",onSubmitText: "See Plan",onSubmit: (){
                                  Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                                });
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: themeProvider.themeColor().cardColor,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: themeProvider.themeColor().smallShadow
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 200,
                                    height: 200 * (9 / 16),
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Stack(
                                      children: [
                                        CachedNetworkImage(

                                          placeholder: (context, url) => VideoCardShimmer(),
                                          errorWidget: (context, url, error) => Container(padding: EdgeInsets.all(115),child: SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,)),
                                          imageUrl: vimeoVideo.thumbnailUrl,
                                          fit: BoxFit.cover,

                                        ),
                                        Center(
                                            child: Container(
                                                height: 38,
                                                width: 38,
                                                padding: EdgeInsets.all(9),
                                                decoration: BoxDecoration(
                                                    color: themeProvider
                                                        .themeColor()
                                                        .cardColor,
                                                    shape: BoxShape.circle
                                                ),
                                                child: FittedBox(child: SvgPicture.asset(AppSvg.getPath( ((videoNumber < 1 && topicNumber <=1) || video.type == "Outline" || isCourseSubscribed(course) || !isCrossedWatchLimit() || isWatchedWithinMonth(videoID))?"play-icon":"lock"),)))),
                                        Positioned(
                                          right: 7,
                                          bottom: 4,
                                          child: Text("${(vimeoVideo.duration / 60).round()}:${vimeoVideo.duration % 60 < 10 ? "0" + (vimeoVideo.duration % 60).toString() : vimeoVideo.duration % 60}",
                                            style: TextStyle(color: AppColor.green, fontSize: 12,fontWeight: FontWeight.w500),),
                                        ),
                                        if(video.important)Positioned(
                                          right: 7,
                                          top: 7,
                                          child: SvgPicture.asset(
                                            AppSvg.getPath("star"), height: 20,
                                            width: 20,),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 5,),
                                  Expanded(child: Text("${SubjectCourse.getSubject(video.subjectId).name} | Chapter-${video.chapter} | ${video.name}",maxLines: 5, softWrap: true, overflow: TextOverflow.fade, style: TextStyle(
                                      fontSize: 13, fontWeight: FontWeight.w500),)),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return VideoItemErrorCard(video:video);
                        }
                      } else {
                        return VideoItemShimmer();
                      }
                    },
                  ),
                );
              }

            } else {
              return Container(
                padding: EdgeInsets.symmetric(vertical: 5),
                  child: VideoItemErrorCard());
            }
          } else {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 5),
                child: VideoItemShimmer());
          }
        },
      );
    }catch(e){
      return Container(
        padding: EdgeInsets.symmetric(vertical: 5),
          child: VideoItemErrorCard());
    }
  }
}