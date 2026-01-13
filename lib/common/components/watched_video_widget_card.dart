import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/components/video_card_shimmer.dart';
import 'package:prottoy/common/components/watched_video_item_card_error.dart';
import 'package:prottoy/common/components/watched_video_item_card_shimmer.dart';
import 'package:prottoy/common/dialogs/default_dialogs.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/video_player_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/video.dart';
import 'package:prottoy/models/vimeo_video.dart';
import 'package:prottoy/models/watched_video.dart';
import 'package:prottoy/screens/Courses/video_player/video_player_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:prottoy/services/vimeo_api_services.dart';

// ignore: must_be_immutable
class WatchedVideoWidgetCard extends StatelessWidget {
  WatchedVideoWidgetCard({
    Key key,
    @required this.themeProvider,
    @required this.watchedVideo,
  }) : super(key: key);

  final ThemeProvider themeProvider;
  final WatchedVideo watchedVideo;


  @override
  Widget build(BuildContext context) {

    try {
      return Container(
        padding: EdgeInsets.symmetric(vertical: 5),
        child: StreamBuilder(
          stream: CourseServices.getVideo(watchedVideo.videoId.trim()),
          builder: (context, streamSnapshot) {
            APIResponse<Video> apiResponse = streamSnapshot.data;

            if (!streamSnapshot.hasError && apiResponse != null) {
              Video video = apiResponse.data;

              if (video != null) {
                //get video from vimeo

                return Container(
                  child: FutureBuilder(
                    future: VimeoApiServices.getVideo(video.vimeoId.trim()),
                    builder: (context, futureSnapshot) {
                      APIResponse<VimeoVideo> apiResponse = futureSnapshot.data;

                      if (!streamSnapshot.hasError && apiResponse != null) {
                        VimeoVideo vimeoVideo = apiResponse.data;

                        if (vimeoVideo != null) {

                          return InkWell(
                            onTap: () {
                              if(video.type == "Outline" || isPremiumUser()) {
                                Navigator.of(context).pushNamed(VideoPlayerPage.routeName, arguments: VideoPlayerArguments(video: video, vimeoVideo: vimeoVideo));
                              }else{
                                DefaultDialogs(context: context).showDialog(text: "This is paid content. Please see our subscription plan.",onSubmitText: "See Plan",onSubmit: (){
                                  Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                                });
                              }
                            },
                            child: Container(
                              width: 200,
                              height: 170,
                              child: Column(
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
                                          errorWidget: (context, url, error) => SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,),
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
                                                child: FittedBox(child: SvgPicture.asset(AppSvg.getPath( (video.type == "Outline" || isPremiumUser())?"play-icon":"lock"),)))),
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
                                  SizedBox(height: 3,),
                                  Text("${SubjectCourse.getSubject(video.subjectId).name} | Chapter-${video.chapter} | ${video.name}", softWrap: true, maxLines: 2, overflow: TextOverflow.fade, style: TextStyle(
                                      fontSize: 12, fontWeight: FontWeight.w500),),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return WatchedVideoItemCardError();
                        }
                      } else {
                        return WatchedVideoItemCardShimmer();
                      }
                    },
                  ),
                );

              } else {
                return WatchedVideoItemCardError();
              }
            } else {
              return WatchedVideoItemCardShimmer();
            }
          },
        ),
      );
    }catch(e){
      return WatchedVideoItemCardShimmer();
    }
  }
}