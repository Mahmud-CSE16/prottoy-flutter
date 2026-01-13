import 'dart:io';
import 'dart:ui';
import 'package:device_info/device_info.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:prottoy/models/models.dart';



@HiveType(typeId: 0)
class SavedVideo extends HiveObject{
  @HiveField(0)
  String id;

  @HiveField(1)
  String vimeoId;

  @HiveField(2)
  String videoUrl;

  @HiveField(3)
  String thumbnailUrl;

  @HiveField(4)
  int videoDuration;

  @HiveField(5)
  String name;

  @HiveField(6)
  String description;

  @HiveField(7)
  String subjectId;

  @HiveField(8)
  int chapter;

  @HiveField(9)
  bool important;

  @HiveField(10)
  String type;

  @HiveField(11)
  int ratingCount;

  @HiveField(12)
  int commentCount;

  @HiveField(13)
  double totalRating;

  SavedVideo({
      this.id,
      this.vimeoId,
      this.videoUrl,
      this.thumbnailUrl,
      this.videoDuration,
      this.name,
      this.description,
      this.subjectId,
      this.chapter,
      this.important,
      this.type,
      this.ratingCount,
      this.commentCount,
      this.totalRating});

  @override
  String toString(){
    return "$name | ${SubjectCourse.getSubject(subjectId)} | Chap-$chapter";
  }

}


class SavedVideoAdapter extends TypeAdapter<SavedVideo> {
  @override
  final typeId = 0;

  @override
  SavedVideo read(BinaryReader reader) {

    return SavedVideo(
        id: reader.read(),
        vimeoId: reader.read(),
        videoUrl: reader.read(),
        thumbnailUrl: reader.read(),
        videoDuration: reader.read(),
        name: reader.read(),
        description: reader.read(),
        subjectId: reader.read(),
        chapter: reader.read(),
        important: reader.read(),
        type: reader.read(),
        ratingCount: reader.read(),
        commentCount: reader.read(),
        totalRating: reader.read()
    );
  }

  @override
  void write(BinaryWriter writer, SavedVideo obj) {
    writer..write(obj.id)
          ..write(obj.vimeoId)
          ..write(obj.videoUrl)
          ..write(obj.thumbnailUrl)
          ..write(obj.videoDuration)
          ..write(obj.name)
          ..write(obj.description)
          ..write(obj.subjectId)
          ..write(obj.chapter)
          ..write(obj.important)
          ..write(obj.type)
          ..write(obj.ratingCount)
          ..write(obj.commentCount)
          ..write(obj.totalRating);
  }
}



class TaskInfo {
  TaskInfo({this.name, this.link});

  final String name;
  final String link;

  String taskId;
  int progress = 0;
  DownloadTaskStatus status = DownloadTaskStatus.undefined;
}


class VideoDownloader{

  static String videoDirectoryPath;
  static var savedVideoDownloadBox;

  static Future<bool> retryRequestPermission() async {
    final hasGranted = await checkPermission();

    if (hasGranted) {
      await getSaveDir();
    }

    return hasGranted;
  }


  static void downloadCallback(String id, DownloadTaskStatus status, int progress) {
    print(
      'Callback on background isolate: task ($id) is in status ($status) and process ($progress)',
    );

    IsolateNameServer.lookupPortByName('downloader_send_port')?.send([id, status, progress]);
  }


  static Future<List<SavedVideo>> retrieveDownloadedVideo()async{
    //print(savedVideoDownloadBox.getAt(0));
    savedVideoDownloadBox = await Hive.openBox<SavedVideo>('savedVideoDownloadBox');
    List<SavedVideo> savedVideos =  savedVideoDownloadBox.values.toList();

    return savedVideos;
  }


  static Future<void> requestDownload(TaskInfo task,SavedVideo savedVideo) async {


    savedVideoDownloadBox = await Hive.openBox<SavedVideo>('savedVideoDownloadBox');
    savedVideoDownloadBox.add(savedVideo);


    // //Retrieve
    // print(savedVideoDownloadBox.getAt(0));
    // List<SavedVideo> savedVideos =  savedVideoDownloadBox.values.toList();
    //
    // print(savedVideos.where((element) => element.vimeoId == widget.arguments.video.vimeoId).length);
    // savedVideos.where((element) => element.vimeoId == widget.arguments.video.vimeoId).forEach((element) {
    //   // print(element);
    //   // element.delete();
    // });


    task.taskId = await FlutterDownloader.enqueue(
      url: task.link,
      fileName: savedVideo.vimeoId,
      headers: {'auth': 'test_for_sql_encoding'},
      savedDir: videoDirectoryPath,
      saveInPublicStorage: false,
      openFileFromNotification: false,
      showNotification: true,
    );
  }


  static Future<void> cancelDownload(TaskInfo task, String vimeoId) async {

    savedVideoDownloadBox = await Hive.openBox<SavedVideo>('savedVideoDownloadBox');
    List<SavedVideo> savedVideos =  savedVideoDownloadBox.values.toList();

    print(savedVideos.where((element) => element.vimeoId == vimeoId).length);
    savedVideos.where((element) => element.vimeoId == vimeoId).forEach((savedVideo) {
       print(savedVideo);
       savedVideo.delete();
    });

    await FlutterDownloader.cancel(taskId: task.taskId);
  }

  static Future<void> pauseDownload(TaskInfo task) async {
    await FlutterDownloader.pause(taskId: task.taskId);
  }

  static Future<void> resumeDownload(TaskInfo task) async {
    final newTaskId = await FlutterDownloader.resume(taskId: task.taskId);
    task.taskId = newTaskId;
  }

  static Future<void> retryDownload(TaskInfo task) async {
    final newTaskId = await FlutterDownloader.retry(taskId: task.taskId);
    task.taskId = newTaskId;
  }

  static Future<void> delete(TaskInfo task, String vimeoId) async {

    savedVideoDownloadBox = await Hive.openBox<SavedVideo>('savedVideoDownloadBox');
    List<SavedVideo> savedVideos =  savedVideoDownloadBox.values.toList();

    print(savedVideos.where((element) => element.vimeoId == vimeoId).length);
    savedVideos.where((element) => element.vimeoId == vimeoId).forEach((savedVideo) {
      print(savedVideo);
      savedVideo.delete();
    });

    await FlutterDownloader.remove(
      taskId: task.taskId,
      shouldDeleteContent: true,
    );

    return;
  }

  static Future<bool> checkPermission() async {
    if (Platform.isIOS) {
      return true;
    }

    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (Platform.isAndroid && androidInfo.version.sdkInt <= 28) {
      final status = await Permission.storage.status;
      if (status != PermissionStatus.granted) {
        final result = await Permission.storage.request();
        if (result == PermissionStatus.granted) {
          return true;
        }
      } else {
        return true;
      }
    } else {
      return true;
    }
    return false;
  }


  static Future<void> getSaveDir() async {

    final hasGranted = await checkPermission();

    if (hasGranted) {
      // _localPath = (await findLocalPath());
      Directory appDir = await getAppDir;
      videoDirectoryPath = (await Directory(appDir.path+'/Videos').create(recursive: true)).path;
      print(videoDirectoryPath);
      // final savedDir = Directory(videoDirectoryPath);
      // final hasExisted = savedDir.existsSync();
      // if (!hasExisted) {
      //   await savedDir.create();
      // }
    }
  }

  static Future<String> findLocalPath() async {
    String externalStorageDirPath;
    if (Platform.isAndroid) {
      try {
        externalStorageDirPath = (await getDownloadsDirectory()).path;
      } catch (e) {
        final directory = await getExternalStorageDirectory();
        externalStorageDirPath = directory?.path;
      }
    } else if (Platform.isIOS) {
      externalStorageDirPath =
          (await getApplicationDocumentsDirectory()).absolute.path;
    }
    return externalStorageDirPath;
  }

  static Future<Directory> get getAppDir async{
    final appDocDir = await getApplicationDocumentsDirectory();
    return appDocDir;
  }
}