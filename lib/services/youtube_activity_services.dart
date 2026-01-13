import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/youtube_activity.dart';

class YoutubeActivityServices {

  //get youtube Activities
  static Stream<APIResponse<List<YoutubeVideo>>> getYoutubeActivities(int limit) {
    CollectionReference youtubeActivityRef = FirebaseInstance().firestore.collection("YouTubeActivity");


    return youtubeActivityRef.orderBy("serialNumber").limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<YoutubeVideo> youtubeActivities =[];

      youtubeActivities.addAll(querySnapshot.docs.map((documentSnapshot) {
        YoutubeVideo youtubeActivity = YoutubeVideo.fromJson(documentSnapshot.data());
        return youtubeActivity;
      }).toList());

      return APIResponse<List<YoutubeVideo>>(data: youtubeActivities);

    }).handleError((onError){
      return APIResponse<List<YoutubeVideo>>(error: true, errorMessage: "An Error Occurred");
    });
  }


}