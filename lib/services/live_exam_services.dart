import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/constants.dart';
import 'package:prottoy/models/live_exam_participant.dart';
import 'package:prottoy/models/live_exam_result.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class LiveExamServices{

  //get Live Exam
  static Stream<APIResponse<LiveExam>> getLiveExam(String liveExamId) {
    DocumentReference liveExamRef = FirebaseInstance().firestore.doc("ExamOrQuiz/LiveExam/Exam/$liveExamId");


    return liveExamRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        LiveExam liveExam = LiveExam.fromJson(snapshot.data());
        liveExam.id = snapshot.id;

        return APIResponse<LiveExam>(data: liveExam);
      } else {
        return APIResponse<LiveExam>(error: true, errorMessage: "This course is not exist");
      }
    }).handleError((Object onError) {
      return APIResponse<LiveExam>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get Live Exams
  static Stream<APIResponse<List<LiveExam>>> getLiveExams({String level}) {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam");

    Query query;

    if(level==null){
      query = subjectRef.where("endAt",isGreaterThan: DateTime.now())
          .where("isPublished",isEqualTo:true);
    }else{
     query = subjectRef.where("endAt",isGreaterThan: DateTime.now())
         .where("level",isEqualTo: level)
         .where("isPublished",isEqualTo:true);
    }

    return query.snapshots().map((QuerySnapshot querySnapshot) {
      List<LiveExam> liveExams=[];

      liveExams.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        LiveExam liveExam =  LiveExam.fromJson(documentSnapshot.data());
        liveExam.id = documentSnapshot.id;
        return liveExam;
      }).toList());

      return APIResponse<List<LiveExam>>(data: liveExams);

    }).handleError((onError) {
      return APIResponse<List<LiveExam>>(error: true, errorMessage: "An Error Occurred");
    });
  }

  //get Model Exams
  static Stream<APIResponse<List<LiveExam>>> getModelExams(String level) {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam");


    return subjectRef.where("endAt",isGreaterThan: DateTime.now())
        .where("level",isEqualTo: level)
        .where("isPublishedForModelTest",isEqualTo:true).snapshots().map((QuerySnapshot querySnapshot) {
      List<LiveExam> liveExams=[];

      liveExams.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        LiveExam liveExam =  LiveExam.fromJson(documentSnapshot.data());
        liveExam.id = documentSnapshot.id;
        return liveExam;
      }).toList());

      return APIResponse<List<LiveExam>>(data: liveExams);

    }).handleError((onError) {
      return APIResponse<List<LiveExam>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //get Live Exam Questions
  static Stream<APIResponse<List<MCQQuestion>>> getExamQuestions(List<String> questionList,int numberOfQuestions) {

    CollectionReference collectionReference = FirebaseInstance().firestore.collection('ExamOrQuiz/Question/MCQ');

    List<Stream<DocumentSnapshot>> streams = [];


    questionList.forEach((id) {
      Stream<DocumentSnapshot> stream = collectionReference.doc(id.trim()).snapshots();
      streams.add(stream);
    });


    StreamZip streamZip = StreamZip(streams);



    return streamZip.map((snapshot) {

      List<MCQQuestion> questions = [];

      snapshot.forEach((element) {
        DocumentSnapshot documentSnapshot = element;

        MCQQuestion question = MCQQuestion.fromJson(documentSnapshot.data());
        question.id = documentSnapshot.id;

        questions.add(question);

      });

      questions.shuffle();

      return APIResponse<List<MCQQuestion>>(data: questions.length>numberOfQuestions? questions.sublist(0,numberOfQuestions) : questions);
    }).handleError((onError){
      return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //set Live Exam Result to db
  static void liveExamResultSentToDB(LiveExamResult liveExamResult){
    //add Live exam result
    FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/LiveExams").doc(liveExamResult.id)
        .set(liveExamResult.toJson()).then((documentReference){

      double points = (liveExamResult.gotNumber/(liveExamResult.totalNumber))*10; // 1 to 10

      //update to Results user
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
        "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
        "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
        "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
        "points":FieldValue.increment(points),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
            "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
            "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
            "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
            "points":FieldValue.increment(points),
          });
        }
      });


      //update to daily
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update({
        "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
        "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
        "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
        "points":FieldValue.increment(points),
        "liveExams":FieldValue.arrayUnion([liveExamResult.id]),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set({
            "correctAns":FieldValue.increment(liveExamResult.correctAnswered),
            "wrongAns":FieldValue.increment(liveExamResult.totalAnswered-liveExamResult.correctAnswered),
            "totalQuestion":FieldValue.increment(liveExamResult.totalQuestion),
            "points":FieldValue.increment(points),
            "liveExams":FieldValue.arrayUnion([liveExamResult.id]),
            "date": DateTime.now(),
          });
        }
      });

      //update to monthly
      FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").update({
        "points":FieldValue.increment(points),
      }).catchError((onError){

        //set Results user
        if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").set({
            "points":FieldValue.increment(points),
            "rank":0,
          });
        }
      });


      // update to PremiumMonthly
      if(isPremiumUser() && !isInTrail()){
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/PremiumMonthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").update({
          "points":FieldValue.increment(points),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/PremiumMonthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}").set({
              "points":FieldValue.increment(points),
              "rank":0,
            });
          }
        });
      }


      //add participant
      FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam").doc(liveExamResult.id).collection("participants").doc(CurrentUserProvider().getUser().uid).set(
          LiveExamParticipant(points: liveExamResult.gotNumber,rank: 0,dateTime: DateTime.now()).toJson()
      ).then((value){
        print("Participant Added");
      }).catchError((onError){
        //
      });

    }).catchError((onError){

    });
  }

  //get Live Exam Result
  static Stream<APIResponse<LiveExamResult>> getLiveExamResult(String id) {
    DocumentReference liveExamResultRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/LiveExams").doc(id);


    return liveExamResultRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        LiveExamResult liveExamResult = LiveExamResult.fromJson(snapshot.data());
        liveExamResult.id = snapshot.id;

        return APIResponse<LiveExamResult>(data: liveExamResult);
      } else {
        return APIResponse<LiveExamResult>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<LiveExamResult>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get live Exam Results
  static Stream<APIResponse<List<LiveExamResult>>> getLiveExamResults(int limit) {
    CollectionReference liveExamResultsRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/LiveExams");


    return liveExamResultsRef.orderBy("dateTime",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<LiveExamResult> liveExams=[];

      liveExams.addAll(querySnapshot.docs.map((documentSnapshot) {
        LiveExamResult liveExamResult = LiveExamResult.fromJson(documentSnapshot.data());
        liveExamResult.id = documentSnapshot.id;
        return liveExamResult;
      }).toList());

      return APIResponse<List<LiveExamResult>>(data: liveExams);

    }).handleError((onError){
      return APIResponse<List<LiveExamResult>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get live Exam User Rank
  static Stream<APIResponse<LiveExamParticipant>> getLiveExamUserRank(String liveExamId) {
    DocumentReference liveExamRankRef = FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam").doc(liveExamId).collection("participants").doc(CurrentUserProvider().getUser().uid);


    return liveExamRankRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        LiveExamParticipant liveExamParticipant = LiveExamParticipant.fromJson(snapshot.data());
        liveExamParticipant.uid = snapshot.id;

        return APIResponse<LiveExamParticipant>(data: liveExamParticipant);
      } else {
        return APIResponse<LiveExamParticipant>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<LiveExamParticipant>(error: true, errorMessage: "An Error Occurred");
    });
  }

  //get live Exam Results participants
  static Stream<APIResponse<List<LiveExamParticipant>>> getLiveExamParticipants(String liveExamId,int limit) {
    CollectionReference liveExamRankRef = FirebaseInstance().firestore.collection("ExamOrQuiz/LiveExam/Exam").doc(liveExamId).collection("participants");


    return liveExamRankRef.orderBy("points",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<LiveExamParticipant> liveExamParticipants=[];

      liveExamParticipants.addAll(querySnapshot.docs.map((documentSnapshot) {
        LiveExamParticipant liveExamParticipant = LiveExamParticipant.fromJson(documentSnapshot.data());
        liveExamParticipant.uid = documentSnapshot.id;
        return liveExamParticipant;
      }).toList());

      return APIResponse<List<LiveExamParticipant>>(data: liveExamParticipants);

    }).handleError((onError){
      return APIResponse<List<LiveExamParticipant>>(error: true, errorMessage: "An Error Occurred");
    });
  }
}