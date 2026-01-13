import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/video_card_shimmer.dart';
import 'package:prottoy/common/downloader/video_downloader.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/arguments/video_player_arguments.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/models/video.dart';
import 'package:prottoy/models/vimeo_video.dart';
import 'package:prottoy/screens/Courses/video_player/video_player_page.dart';
import 'package:prottoy/screens/Download/local_video_player.dart';
import 'package:prottoy/screens/Download/video_download_screen.dart';
import 'package:provider/provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

// ignore: must_be_immutable
class DownloadListItem extends StatelessWidget {
   DownloadListItem({
    this.data,
    this.onActionTap,
  });

  final ItemHolder data;
  final Function(TaskInfo, SavedVideo) onActionTap;

  ThemeProvider themeProvider;

  Widget _buildTrailing(TaskInfo task) {
    if (task.status == DownloadTaskStatus.undefined) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            onPressed: () => onActionTap(task,data.savedVideo),
            icon: const Icon(Icons.file_download),
          ),
        ],
      );
    } else if (task.status == DownloadTaskStatus.running) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text('${task.progress}%', style: TextStyle(color: Colors.green,fontWeight: FontWeight.w600),),
          // IconButton(
          //   padding: EdgeInsets.symmetric(horizontal: 3),
          //   onPressed: () => VideoDownloader.cancelDownload(task,widget.arguments.video.vimeoId),
          //   constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
          //   icon: const Icon(Icons.cancel, color: Colors.red),
          // ),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 3),
            onPressed: () => onActionTap(task,data.savedVideo),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.pause, color: Colors.green),
          ),
          SizedBox(width: 5,)
        ],
      );
    } else if (task.status == DownloadTaskStatus.paused) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text('${task.progress}%', style: TextStyle(color: Colors.green,fontWeight: FontWeight.w600),),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => onActionTap(task,data.savedVideo),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.play_arrow, color: Colors.green),
          ),
        ],
      );
    } else if (task.status == DownloadTaskStatus.complete) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 3),
            onPressed: () async {

            },
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.file_download_done_sharp, color: Colors.green,),
          ),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 3),
            onPressed: () =>onActionTap(task,data.savedVideo),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.delete_forever, color: Colors.red,),
          ),
          SizedBox(width: 5,)
        ],
      );
    } else if (task.status == DownloadTaskStatus.canceled) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // const Text('Canceled', style: TextStyle(color: Colors.red)),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => onActionTap(task,data.savedVideo),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.file_download),
          )
        ],
      );
    } else if (task.status == DownloadTaskStatus.failed) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text('Failed', style: TextStyle(color: Colors.red)),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => onActionTap(task,data.savedVideo),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.refresh, color: Colors.green),
          )
        ],
      );
    } else if (task.status == DownloadTaskStatus.enqueued) {
      return const Text('Pending', style: TextStyle(color: Colors.orange));
    } else {
      return SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: (){
        if(data.task.status == DownloadTaskStatus.complete || data.task.status == DownloadTaskStatus.running){
          Video video = Video(
            id: data.savedVideo.id,
            vimeoId: data.savedVideo.vimeoId,
            name: data.savedVideo.name,
            description: data.savedVideo.description,
            subjectId: data.savedVideo.subjectId,
            chapter: data.savedVideo.chapter,
            important: data.savedVideo.important,
            type: data.savedVideo.type,
            ratingCount: data.savedVideo.ratingCount,
            commentCount: data.savedVideo.commentCount,
            totalRating: data.savedVideo.totalRating,
          );

          VimeoVideo vimeoVideo = VimeoVideo(
            name: data.savedVideo.name,
            description: data.savedVideo.description,
            duration: data.savedVideo.videoDuration,
            thumbnailUrl: data.savedVideo.thumbnailUrl,
            videoUrl: data.savedVideo.videoUrl,
          );

          Navigator.of(context).pushNamed(VideoPlayerPage.routeName, arguments: VideoPlayerArguments(video: video, vimeoVideo: vimeoVideo,isOffline: true));
          //Navigator.push(context, MaterialPageRoute(builder: (context)=> LocalVideoPlayer(videoPath: VideoDownloader.videoDirectoryPath+"/${data.savedVideo.vimeoId}")));
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10,horizontal: 15),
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
                    errorWidget: (context, url, error) => FutureBuilder(
                        future: VideoThumbnail.thumbnailData(
                          video: VideoDownloader.videoDirectoryPath+"/${data.savedVideo.vimeoId}",
                          imageFormat: ImageFormat.JPEG,
                          maxWidth: 512, // specify the width of the thumbnail, let the height auto-scaled to keep the source aspect ratio
                          quality: 100,
                        ),
                        builder: (context,AsyncSnapshot snapshot){

                          final unit8List =  snapshot.data;

                          if(unit8List != null) {
                            // return FutureBuilder(
                            //   future: File('${directory.path}/image.png').create(),
                            //   builder: (context, snapshot) {
                            //     File file = snapshot.data;
                            //
                            //     if (file != null) {
                            //       file.writeAsBytesSync(unit8List);
                            //       return Image.file(file);
                            //     } else {
                            //       return SizedBox();
                            //     }
                            //   },
                            // );

                            return Image.memory(unit8List,fit: BoxFit.cover);


                          }else{
                            return SvgPicture.asset('assets/svgs/logo.svg', fit: BoxFit.scaleDown,);
                          }
                        }
                    ),
                    imageUrl: data.savedVideo.thumbnailUrl,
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
                          child: FittedBox(child: SvgPicture.asset(AppSvg.getPath("play-icon"),)))),
                  Positioned(
                    right: 7,
                    bottom: 4,
                    child: Text("${(data.savedVideo.videoDuration / 60).round()}:${data.savedVideo.videoDuration % 60 < 10 ? "0" + (data.savedVideo.videoDuration % 60).toString() : data.savedVideo.videoDuration % 60}",
                      style: TextStyle(color: AppColor.green, fontSize: 12,fontWeight: FontWeight.w500),),
                  ),
                  if(data.savedVideo.important)Positioned(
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
            Expanded(child: Container(
              height: 200 * (9 / 16),
              child: Column(
                children: [
                  Expanded(child: Text("${SubjectCourse.getSubject(data.savedVideo.subjectId).name} | Chapter-${data.savedVideo.chapter} | ${data.savedVideo.name}", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),)),
                  _buildTrailing(data.task)
                ],
              ),
            )),
          ],
        ) /*Row(
          children: [
            Expanded(
              child: Text(
                data.savedVideo.name,
                maxLines: 1,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: _buildTrailing(data.task),
            ),
          ],
        )*/,
      ),
    );
  }
}
