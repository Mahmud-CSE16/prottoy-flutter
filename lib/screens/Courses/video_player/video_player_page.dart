import 'dart:isolate';
import 'dart:ui';

import 'package:better_player/better_player.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/downloader/video_downloader.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/video_player_arguments.dart';
import 'package:prottoy/screens/Courses/video_player/comments_tab.dart';
import 'package:prottoy/screens/Courses/video_player/reviews_tab.dart';
import 'package:prottoy/singleton/firebase_instance.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/models/user_result.dart';
import 'package:prottoy/models/watched_video.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';
import 'package:wakelock/wakelock.dart';

class VideoPlayerPage extends StatefulWidget {
  static const String routeName ="video_player_page";

  final VideoPlayerArguments arguments;


  VideoPlayerPage({this.arguments});

  @override
  _VideoPlayerPageState createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> with WidgetsBindingObserver{

  PageController _pageController = PageController(initialPage: 0);
  Size screenSize;
  ThemeProvider themeProvider;
  BetterPlayerController _betterPlayerController;
  GlobalKey _betterPlayerKey = GlobalKey();

  int selectedTab=0;
  bool isMore = false;


  TaskInfo taskInfo;
  final ReceivePort _port = ReceivePort();


  void _bindBackgroundIsolate() {
    final isSuccess = IsolateNameServer.registerPortWithName(
      _port.sendPort,
      'downloader_send_port',
    );

    _port.listen((dynamic data) {
      final taskId = (data as List<dynamic>)[0] as String;
      final status = data[1] as DownloadTaskStatus;
      final progress = data[2] as int;

      print('Callback on UI isolate: task ($taskId) is in status ($status) and process ($progress)',);

      if (taskInfo != null && taskInfo.taskId != null && taskInfo.taskId == taskId) {
        if(mounted) setState(() {
          taskInfo
            ..status = status
            ..progress = progress;
        });
      }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  void taskInfoPrepare() async{

    VideoDownloader.getSaveDir();

    taskInfo = TaskInfo(name: widget.arguments.video.name,link: widget.arguments.vimeoVideo.videoUrl);

    final tasks = await FlutterDownloader.loadTasks();

    if (tasks == null) {
      print('No tasks were retrieved from the database.');
      return;
    }

    final filteredTasks = tasks.where((task) => taskInfo.link == task.url).toList();

    if(filteredTasks.isNotEmpty){
      final task = filteredTasks.first;
      taskInfo..taskId = task.taskId
        ..status = task.status
        ..progress = task.progress;
    }

    setState((){});

  }



  getTabs(){
    List<Widget> widgets=[];
    List<String> tabs = ["Comments(${widget.arguments.video.commentCount})","Reviews: ${(widget.arguments.video.totalRating==0 || widget.arguments.video.ratingCount==0)?"":(widget.arguments.video.totalRating/widget.arguments.video.ratingCount).toStringAsFixed(1)}(${widget.arguments.video.ratingCount})"];

    for(int i=0 ;i<tabs.length;i++){
      Widget widget1 = InkWell(
        onTap: (){
          _pageController.animateToPage(i, duration: Duration(milliseconds:300), curve: Curves.easeIn);
        },
        child: Container(
          padding: EdgeInsets.only(bottom: 3),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: selectedTab == i? themeProvider.themeColor().defaultColor:Colors.transparent)
              )
          ),
          child: Text(tabs[i],style: TextStyle(color:  selectedTab == i? themeProvider.themeColor().defaultColor:themeProvider.themeColor().textColor,fontSize: 14,fontWeight: FontWeight.w500),),
        ),
      );

      widgets.add(widget1);
    }

    return widgets;
  }

  void initVideoPlayer() async{

    BetterPlayerConfiguration betterPlayerConfiguration = BetterPlayerConfiguration(
      aspectRatio: 16 / 9,
      fit: BoxFit.contain,
      autoPlay: true,
      controlsConfiguration: BetterPlayerControlsConfiguration(
        backgroundColor: ThemeProvider().themeColor().cardColor,
        enableSubtitles: false,
        enableAudioTracks: false,
        overflowModalColor: ThemeProvider().themeColor().cardColor,
        overflowModalTextColor: ThemeProvider().themeColor().textColor,
        textColor: AppColor.green,
        iconsColor: AppColor.green,
        progressBarBackgroundColor: AppColor.green.withOpacity(.30),
        progressBarBufferedColor: AppColor.green.withOpacity(.60),
        progressBarPlayedColor:AppColor.green,
        progressBarHandleColor: AppColor.green,
        loadingColor: AppColor.green,
        controlBarColor: AppColor.green.withOpacity(.07)
      ),
    );
    BetterPlayerDataSource dataSource = widget.arguments.isOffline? BetterPlayerDataSource(
      BetterPlayerDataSourceType.file,
      VideoDownloader.videoDirectoryPath+"/${widget.arguments.video.vimeoId}",
      notificationConfiguration: BetterPlayerNotificationConfiguration(
        showNotification: true,
        title: "${SubjectCourse.getSubject(widget.arguments.video.subjectId).name} | Chapter-${widget.arguments.video.chapter} | ${widget.arguments.video.name}",
        author: "Prottoy",
        imageUrl: widget.arguments.vimeoVideo.thumbnailUrl,
      ),
    ) : BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      widget.arguments.vimeoVideo.videoUrl,
      resolutions:widget.arguments.vimeoVideo.videoUrls,
      notificationConfiguration: BetterPlayerNotificationConfiguration(
        showNotification: true,
        title: "${SubjectCourse.getSubject(widget.arguments.video.subjectId).name} | Chapter-${widget.arguments.video.chapter} | ${widget.arguments.video.name}",
        author: "Prottoy",
        imageUrl: widget.arguments.vimeoVideo.thumbnailUrl,
      ),
    );
    _betterPlayerController = BetterPlayerController(betterPlayerConfiguration);
    _betterPlayerController.setupDataSource(dataSource);
    _betterPlayerController.setBetterPlayerGlobalKey(_betterPlayerKey);


    _betterPlayerController.addEventsListener((BetterPlayerEvent event) {
      if(event.betterPlayerEventType == BetterPlayerEventType.changedResolution) {
        print(_betterPlayerController.betterPlayerDataSource.url);
      }
    });

    updateWatchedVideo();
  }

  @override
  void initState() {
    super.initState();
    Wakelock.enable();
    Wakelock.toggle(enable: true);
    WidgetsBinding.instance.addObserver(this);
    initVideoPlayer();

    _bindBackgroundIsolate();

    FlutterDownloader.registerCallback(VideoDownloader.downloadCallback);
    taskInfoPrepare();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch(state){
      case AppLifecycleState.paused:
        if(_betterPlayerController !=null )_betterPlayerController.pause();
        Wakelock.toggle(enable: false);
        break;
      case AppLifecycleState.resumed:
        Wakelock.toggle(enable: true);
        if(_betterPlayerController !=null ) _betterPlayerController.play();
        print("Video resumed state");
        break;
      case AppLifecycleState.inactive:
        print("Video inactive state");
        break;
      case AppLifecycleState.detached:
        print("Video detached state");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {

    screenSize = MediaQuery.of(context).size;
    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: (screenSize.width-10)* (9/16),
                width: (screenSize.width-10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child:  BetterPlayer(
                  controller: _betterPlayerController,
                  key: _betterPlayerKey,
                ),
              ),
              SizedBox(height: 5,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child:Container(padding: EdgeInsets.symmetric(horizontal: 10),child: Icon(Icons.arrow_back,color: themeProvider.themeColor().textColor,))),
                  Expanded(child: Text("${SubjectCourse.getSubject(widget.arguments.video.subjectId).name} | Chapter-${widget.arguments.video.chapter} | ${widget.arguments.video.name}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500),)),
                  if(taskInfo!=null)_buildTrailing(taskInfo),
                  // if(widget.arguments.video.description!=null && widget.arguments.video.description.isNotEmpty)InkWell(
                  //     onTap: (){
                  //       setState(() {
                  //         isMore = !isMore;
                  //       });
                  //     },
                  //     child: SvgPicture.asset(isMore?AppSvg.getPath("arrow-up"):AppSvg.getPath("arrow-down"),height: 15,)
                  // ),
                ],
              ),
              // if(widget.arguments.video.description!=null && widget.arguments.video.description.isNotEmpty && isMore) Padding(
              //   padding: const EdgeInsets.symmetric(vertical:8.0),
              //   child: Text(widget.arguments.video.description,style: TextStyle(fontSize: 14),),
              // ),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: getTabs(),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (value){
                    setState(() {
                      selectedTab = value;
                    });
                  },
                  children: [
                    CommentsTab(video: widget.arguments.video,),
                    ReviewsTab(video: widget.arguments.video,),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    //_betterPlayerController.dispose(forceDispose: true);

    Wakelock.toggle(enable: false);
    Wakelock.disable();

    _unbindBackgroundIsolate();

    super.dispose();
  }

  Widget _buildTrailing(TaskInfo task) {
    if (task.status == DownloadTaskStatus.undefined) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            onPressed: () => VideoDownloader.requestDownload(task,SavedVideo(
                id: widget.arguments.video.id,
                vimeoId: widget.arguments.video.vimeoId,
                videoUrl: widget.arguments.vimeoVideo.videoUrl,
                thumbnailUrl: widget.arguments.vimeoVideo.thumbnailUrl,
                videoDuration: widget.arguments.vimeoVideo.duration,
                name: widget.arguments.video.name,
                description: widget.arguments.video.description,
                subjectId: widget.arguments.video.subjectId,
                chapter: widget.arguments.video.chapter,
                important: widget.arguments.video.important,
                type: widget.arguments.video.type,
                ratingCount: widget.arguments.video.ratingCount,
                commentCount: widget.arguments.video.commentCount,
                totalRating: widget.arguments.video.totalRating)),
            icon: const Icon(Icons.file_download),
          ),
        ],
      );
    } else if (task.status == DownloadTaskStatus.running) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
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
            onPressed: () => VideoDownloader.pauseDownload(task),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.pause, color: Colors.green),
          ),
          SizedBox(width: 5,)
        ],
      );
    } else if (task.status == DownloadTaskStatus.paused) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('${task.progress}%', style: TextStyle(color: Colors.green,fontWeight: FontWeight.w600),),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => VideoDownloader.resumeDownload(task),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.play_arrow, color: Colors.green),
          ),
        ],
      );
    } else if (task.status == DownloadTaskStatus.complete) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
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
            onPressed: () async {
              await VideoDownloader.delete(task,widget.arguments.video.vimeoId);
              taskInfoPrepare();
            },
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.delete_forever, color: Colors.red,),
          ),
          SizedBox(width: 5,)
        ],
      );
    } else if (task.status == DownloadTaskStatus.canceled) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // const Text('Canceled', style: TextStyle(color: Colors.red)),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => VideoDownloader.requestDownload(task,SavedVideo(
                id: widget.arguments.video.id,
                vimeoId: widget.arguments.video.vimeoId,
                videoUrl: widget.arguments.vimeoVideo.videoUrl,
                thumbnailUrl: widget.arguments.vimeoVideo.thumbnailUrl,
                videoDuration: widget.arguments.vimeoVideo.duration,
                name: widget.arguments.video.name,
                description: widget.arguments.video.description,
                subjectId: widget.arguments.video.subjectId,
                chapter: widget.arguments.video.chapter,
                important: widget.arguments.video.important,
                type: widget.arguments.video.type,
                ratingCount: widget.arguments.video.ratingCount,
                commentCount: widget.arguments.video.commentCount,
                totalRating: widget.arguments.video.totalRating)),
            constraints: const BoxConstraints(minHeight: 32, minWidth: 32),
            icon: const Icon(Icons.file_download),
          )
        ],
      );
    } else if (task.status == DownloadTaskStatus.failed) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text('Failed', style: TextStyle(color: Colors.red)),
          IconButton(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 0),
            onPressed: () => VideoDownloader.retryDownload(task),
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



  void updateWatchedVideo() {

    bool watchedUpdated = false;

    //print("Value: ${videoPlayerController.value.buffered[0].end.inSeconds}         Duration: ${widget.arguments.vimeoVideo.duration}");
    //double watchPercentage = (videoPlayerController.value.buffered[0].end.inSeconds/widget.arguments.vimeoVideo.duration)*100;
    //print("Watch Percentage: $watchPercentage");


    UserResultServices.getUserResult().listen((APIResponse<UserResult> apiResponse){

      if(!watchedUpdated){
        watchedUpdated = true;

        double points = 0;

        if(apiResponse.data!=null){
          UserResult userResult = apiResponse.data;
          if(userResult.watchedVideos!=null && userResult.watchedVideos[widget.arguments.video.id]==null){
            points = 1;
          }
        }


        //Watched Video update to daily
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update(
            {
              "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
              "points": FieldValue.increment(points),
            }
        ).catchError((onError){
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set(
                {
                  "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
                  "points": FieldValue.increment(points),
                  "date": DateTime.now(),
                }
            );
          }
        });


        //Watched Video update to user
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update(
            {
              "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
              "points": FieldValue.increment(points),
            }
        ).catchError((onError){
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set(
                {
                  "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
                  "points": FieldValue.increment(points),
                }
            );
          }
        });

        //update to monthly
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").update({
          "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
          "points":FieldValue.increment(points),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").set({
              "watchedVideos.${widget.arguments.video.id}": WatchedVideo(videoId: widget.arguments.video.id, watchedTime: DateTime.now()).toJson(),
              "points":FieldValue.increment(points),
            });
          }
        });

      }

    });
  }
}
