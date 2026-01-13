import 'dart:convert';

import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/vimeo_video.dart';
import 'package:http/http.dart' as http;
import 'package:prottoy/services/api_constants.dart';

class VimeoApiServices{



  /// getVideo
  static Future<APIResponse<VimeoVideo>> getVideo(String videoId){
    return http.get(Uri.parse(API+videoId),headers:headers)
        .then((data){
      if(data.statusCode == 200){
        // print(data.body);
        final responseData = utf8.decode(data.bodyBytes);
        final jsonData = json.decode(responseData);

        //print(jsonData.toString());

        String name = jsonData["name"];
        //print(name);

        String description = jsonData["description"]??"";
        //print(description);

        int duration = (jsonData["duration"]).round();
        //print(duration);

        String thumbnailUrl = jsonData["pictures"]["sizes"].where((value) => value["height"] == 360 ).first["link"];
        //print(thumbnailUrl);

        //print(jsonData["files"].where((value) => value["public_name"] == "HD 720p").first);
        //print(jsonData["files"]);

        Map<String,String> videoUrls = Map<String,String>();

        var files = jsonData['files'].toList();

        files.sort((a,b){
          if (a['size'] < b['size']) {
            return -1;
          } else if (a['size'] > b['size']) {
            return 1;
          } else {
            return 0;
          }
        });

        files.forEach((file){
          //print(file['public_name']);
         // videoSizes[file['public_name']] = (file['size']).round();
          videoUrls[file['public_name']] = file['link'];
        });

        String videoUrl = (files[1])['link'];
        print(videoUrl);

        //short
        // var mapEntries = videoSizes.entries.toList()
        //   ..sort((a, b) => a.value.compareTo(b.value));
        // videoSizes
        //   ..clear()
        //   ..addEntries(mapEntries);


        VimeoVideo vimeoVideo = VimeoVideo(name: name,description: description,duration: duration,thumbnailUrl: thumbnailUrl,videoUrl: videoUrl,videoUrls: videoUrls);

        return APIResponse(data: vimeoVideo);
      }

      return APIResponse<VimeoVideo>(error: true, errorMessage: "An Error Occurred");

    }).catchError((onError)=> APIResponse<VimeoVideo>(error: true, errorMessage: "An Error Occured $onError"));
  }
