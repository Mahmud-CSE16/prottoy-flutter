import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/left_arrow_widget.dart';
import 'package:prottoy/common/downloader/video_downloader.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/screens/Download/download_list_item.dart';
import 'package:provider/provider.dart';

class VideoDownloadScreen extends StatefulWidget with WidgetsBindingObserver {
  const VideoDownloadScreen({@required this.title, @required this.platform});

  final TargetPlatform platform;

  final String title;

  @override
  _VideoDownloadScreenState createState() => _VideoDownloadScreenState();
}

class _VideoDownloadScreenState extends State<VideoDownloadScreen> {
  ThemeProvider themeProvider;

  List<TaskInfo> _tasks;
  List<ItemHolder> _items;
  bool _loading;
  final ReceivePort _port = ReceivePort();

  @override
  void initState() {
    super.initState();

    _bindBackgroundIsolate();

    FlutterDownloader.registerCallback( VideoDownloader.downloadCallback);

    _loading = true;

    _prepare();
  }

  @override
  void dispose() {
    _unbindBackgroundIsolate();
    super.dispose();
  }

  void _bindBackgroundIsolate() {
    final isSuccess = IsolateNameServer.registerPortWithName(
      _port.sendPort,
      'downloader_send_port',
    );
    // if (isSuccess) {
    //   _unbindBackgroundIsolate();
    //   _bindBackgroundIsolate();
    //   return;
    // }
    _port.listen((dynamic data) {
      final taskId = (data as List<dynamic>)[0] as String;
      final status = data[1] as DownloadTaskStatus;
      final progress = data[2] as int;

      print(
        'Callback on UI isolate: '
        'task ($taskId) is in status ($status) and process ($progress)',
      );

      if (_tasks != null && _tasks.isNotEmpty) {
        final task = _tasks.firstWhere((task) => task.taskId == taskId);
        setState(() {
          task
            ..status = status
            ..progress = progress;
        });
      }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }


  Widget _buildDownloadList() => ListView(
        padding: const EdgeInsets.symmetric(vertical: 5),
        children: [
          for (final item in _items)
            item.task == null
                ? _buildListSectionHeading(item.savedVideo.name)
                : DownloadListItem(
                    data: item,
                    onActionTap: (TaskInfo task,SavedVideo savedVideo) async{
                      if (task.status == DownloadTaskStatus.undefined) {
                        VideoDownloader.requestDownload(task,savedVideo);
                      } else if (task.status == DownloadTaskStatus.running) {
                        VideoDownloader.pauseDownload(task);
                      } else if (task.status == DownloadTaskStatus.paused) {
                        VideoDownloader.resumeDownload(task);
                      } else if (task.status == DownloadTaskStatus.complete) {
                        await VideoDownloader.delete(task,savedVideo.vimeoId);
                        _prepare();
                      } else if (task.status == DownloadTaskStatus.failed) {
                        VideoDownloader.retryDownload(task);
                      }
                    },
                  ),
        ],
      );

  Widget _buildListSectionHeading(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
          fontSize: 18,
        ),
      ),
    );
  }

  Future<void> _prepare() async {
    final tasks = await FlutterDownloader.loadTasks();

    if (tasks == null) {
      print('No tasks were retrieved from the database.');
      return;
    }

    List<SavedVideo> savedVideos = await VideoDownloader.retrieveDownloadedVideo();

    var count = 0;
    _tasks = [];
    _items = [];

    _tasks.addAll(
      savedVideos.map(
        (document) => TaskInfo(name: document.name, link: document.videoUrl),
      ),
    );

    for (var i = count; i < _tasks.length; i++) {
      _items.add(ItemHolder(savedVideo: savedVideos[i], task: _tasks[i]));
      count++;
    }

    for (final task in tasks) {
      for (final info in _tasks) {
        if (info.link == task.url) {
          info
            ..taskId = task.taskId
            ..status = task.status
            ..progress = task.progress;
        }
      }
    }


    await VideoDownloader.getSaveDir();

    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("default"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 75,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LeftArrowWidget(
                            gradient: AppGradient.getColorGradient("default"),
                            onTap: (){
                              Navigator.of(context).pop();
                            },
                          ),
                          SizedBox(height: 15,),
                          Text("Offline Videos", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5,),
          Expanded(
            child: Builder(
              builder: (context) {
                if (_loading) {
                  return Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,));
                }

                return _buildDownloadList();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ItemHolder {
  ItemHolder({this.savedVideo, this.task});

  final SavedVideo savedVideo;
  final TaskInfo task;
}