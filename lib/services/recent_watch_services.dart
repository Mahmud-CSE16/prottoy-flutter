import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/models/live_exam_participant.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/video.dart';

class RecentWatchServices{


  //get Live Exam Questions
  static Stream<APIResponse<List<Video>>> getRecentVideos(List<String> videoList) {

    CollectionReference collectionReference = FirebaseInstance().firestore.collection('Courses/Videos/courseVideos');

    List<Stream<DocumentSnapshot>> streams = [];


    videoList.forEach((id) {
      Stream<DocumentSnapshot> stream = collectionReference.doc(id).snapshots();
      streams.add(stream);
    });


    StreamZip streamZip = StreamZip(streams);



    return streamZip.map((snapshot) {

      List<Video> videos = [];

      snapshot.forEach((element) {
        DocumentSnapshot documentSnapshot = element;

        Video video = Video.fromJson(documentSnapshot.data());
        video.id = documentSnapshot.id;

        videos.add(video);

      });

      return APIResponse<List<Video>>(data: videos);
    }).handleError((onError){
      return APIResponse<List<Video>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  /*//set Live Exam Result to db
  static void liveExamResultSentToDB(LiveExamResult liveExamResult){
    //add Live exam result
    FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/LiveExams").doc(liveExamResult.id)
        .set(liveExamResult.toJson()).then((documentReference){

      //update to Results user
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
        "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
        "wrongAns":FieldValue.increment(liveExamResult.totalQuestion-liveExamResult.totalAnswered),
        "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
        "points":FieldValue.increment(liveExamResult.gotNumber),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
            "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
            "wrongAns":FieldValue.increment(liveExamResult.totalQuestion-liveExamResult.totalAnswered),
            "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
            "points":FieldValue.increment(liveExamResult.gotNumber),
          });
        }
      });


      //update to daily
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update({
        "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
        "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
        "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
        "points":FieldValue.increment(liveExamResult.gotNumber),
        "liveExams":FieldValue.arrayUnion([liveExamResult.id]),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set({
            "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
            "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
            "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
            "points":FieldValue.increment(liveExamResult.gotNumber),
            "liveExams":FieldValue.arrayUnion([liveExamResult.id]),
            "date": DateTime.now(),
          });
        }
      });

      //update to monthly
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").update({
        "points":FieldValue.increment(liveExamResult.gotNumber),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").set({
            "points":FieldValue.increment(liveExamResult.gotNumber),
            "rank":0,
          });
        }
      });


      //add participant
      FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam").doc(liveExamResult.id).collection("participants").doc(CurrentUserProvider().getUser().uid).set(
          LiveExamParticipant(points: liveExamResult.gotNumber,rank: 0).toJson()
      ).then((value){
        print("Participant Added");
      }).catchError((onError){
        //
      });

    }).catchError((onError){

    });
  }*/
}