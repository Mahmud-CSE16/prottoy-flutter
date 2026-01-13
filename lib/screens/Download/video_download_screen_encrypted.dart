import 'dart:io';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:prottoy/screens/Download/local_video_player.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class VideoDownloadScreenEncrypted extends StatefulWidget {

  const VideoDownloadScreenEncrypted({Key key}) : super(key: key);

  @override
  _VideoDownloadScreenEncryptedState createState() => _VideoDownloadScreenEncryptedState();
}

class _VideoDownloadScreenEncryptedState extends State<VideoDownloadScreenEncrypted> {

  bool _isGranted = true;



  String filename = "video.mp4";
  String _videoURL = "https://player.vimeo.com/progressive_redirect/playback/515432393/rendition/360p/360p.mp4?loc=external&oauth2_token_id=1446734647&signature=d3d7f07082a389bfbe7a81bc3956bc71f5dcbb72052310e90fdd77154fc5b5b4";

  Future<Directory> get getAppDir async{
    final appDocDir = await getApplicationDocumentsDirectory();
    final directory = await Directory(appDocDir.path+'/Videos').create(recursive: true);
    return directory;
  }

  Future<Directory> get getExternalVisibleDir async{

    Directory directory = await getExternalStorageDirectory();

    print(directory);
    List<String> paths = directory.path.split("/");

    String newPath = "";
    for (int x = 1; x < paths.length; x++) {
      String folder = paths[x];
      if (folder != "Android") {
        newPath += "/" + folder;
      } else {
        break;
      }
    }
    newPath = newPath + "/Prottoy/Videos";

    if( await Directory(newPath).exists()){
      final externalDir = Directory(newPath);
      return externalDir;
    }else{
      await Directory(newPath).create(recursive: true);
      final externalDir = Directory(newPath);
      return externalDir;
    }
  }

  requestStoragePermission() async{
    if (!await Permission.storage.isGranted){
      PermissionStatus result = await Permission.storage.request();
      if(result.isGranted){
        setState(() {
          _isGranted = true;
        });
      }else{
        setState(() {
          _isGranted = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();

    requestStoragePermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextButton(onPressed: () async{
            if(_isGranted){
              Directory d = await getAppDir;
              _downloadAndCreate(_videoURL,d,filename);
            }else{
              print("No permission granted");
              requestStoragePermission();
            }
          }, child: Text("Download & Encrypt")),

          FutureBuilder(
            future: getAppDir,
            builder: (context, AsyncSnapshot<Directory> snapshot){

              Directory directory = snapshot.data;

              if(directory != null){
                return FutureBuilder(
                    future: VideoThumbnail.thumbnailData(
                      video: directory.path+"/$filename",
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

                        return InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> LocalVideoPlayer(videoPath: directory.path+"/$filename")));
                          },
                          child: Image.memory(unit8List)
                        );


                      }else{
                        return SizedBox();
                      }
                    }
                );
              }else{
                return SizedBox();
              }
            }
          ),

          TextButton(onPressed: () async{
            if(_isGranted){
              Directory d = await getAppDir;
              _getNormalFile(d,filename);
            }else{
              print("No permission granted");
              requestStoragePermission();
            }
          }, child: Text("Play"))
        ],
      ),
    );
  }

  void _downloadAndCreate(String url, Directory directory, String filename) async{
    if(await canLaunchUrl(Uri.parse(url))){
      print("Data downloading....");
      var resp =  await get(Uri.parse(url));

      print(resp.contentLength);

      //var encResult = _encryptData(resp.bodyBytes);
      // String p = await _writeData(resp.bodyBytes,directory.path+'/$filename.aes');
      String p = await _writeData(resp.bodyBytes,directory.path+'/$filename');
      print("file downloaded successfully: $p");
    }else{
      print("Can't launch Url");
    }
  }

  void _getNormalFile(Directory directory, String filename) async{
    // Uint8List encData = await _readData(directory.path+"/$filename.aes");
    // var plainData = await _decryptData(encData);

    // String p = await _writeData(plainData, directory.path+"/$filename");
    // print("File decrypted successfully: $p");

    Navigator.push(context, MaterialPageRoute(builder: (context)=> LocalVideoPlayer(videoPath: directory.path+"/$filename")));
  }

  // _encryptData(plainString) {
  //   print("Encrypting File...");
  //   final encrypted = MyEncrypt.myEncrypter.encryptBytes(plainString,iv: MyEncrypt.myIv);
  //   return encrypted.bytes;
  // }

  _writeData(encResult, String filePath) async{
    print("Writing Data....");
    File f = File(filePath);
    await f.writeAsBytes(encResult);
    return f.absolute.toString();
  }

  _readData(String filePath) async{
    print("Reading Data....");
    File f = File(filePath);
    return await f.readAsBytes();
  }

  _decryptData(Uint8List encData) async{
    print("File Decryption in progress....");
    encrypt.Encrypted encrypted = encrypt.Encrypted(encData);
    return MyEncrypt.myEncrypter.decryptBytes(encrypted,iv: MyEncrypt.myIv);
  }
}

class MyEncrypt {
  static final myKey = encrypt.Key.fromUtf8("ProttoyIsOurDream&Mahmud&Swajan@");
  static final myIv = encrypt.IV.fromUtf8("Prottoy@OurDream");
  static final myEncrypter = encrypt.Encrypter(encrypt.AES(myKey));
}
