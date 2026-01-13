import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class ChallengeExamServices {

  //get Challenge Exam Questions
  static Stream<APIResponse<List<MCQQuestion>>> getExamQuestions(List<String> questionList) {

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

      return APIResponse<List<MCQQuestion>>(data: questions);
    }).handleError((onError){
      return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //set Challenge Exam Result to db
  static Future<bool> challengeSentToDB(ChallengeExam challengeExam){
    return FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges").doc(challengeExam.id)
        .set(challengeExam.toJson()).then((value) {
      return true;
    }).catchError((onError)=>false);
  }


  //set Challenge Exam Update to db
  static Future<bool> challengeUpdateToDB(ChallengeExam challengeExam, ChallengeParticipant participant){

    print("Challenge Exam Id: ${challengeExam.id}");
    if(challengeExam.participant1.uid == CurrentUserProvider().getUser().uid) {
      
      return FirebaseInstance().firestore.collection(
          "ExamOrQuiz/Results/Challenges").doc(challengeExam.id).update({
        "participant1":participant.toJson(),
      }).then((documentReference){

        double points = (participant.gotNumber/(challengeExam.questionList.length*challengeExam.level.positiveMarks))*5; //1 to 5
        //update to user
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
          "correctAns":FieldValue.increment(participant.correctAnswered),
          "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
          "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
          "points":FieldValue.increment(points), //1 to 5
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
              "correctAns":FieldValue.increment(participant.correctAnswered),
              "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
              "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
              "points":FieldValue.increment(points), //1 to 5
            });
          }
        });


        //update to daily
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update({
          "correctAns":FieldValue.increment(participant.correctAnswered),
          "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
          "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
          "points":FieldValue.increment(points),
          "challengeExams":FieldValue.arrayUnion([challengeExam.id]),
        }).catchError((onError){

          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set({
              "correctAns":FieldValue.increment(participant.correctAnswered),
              "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
              "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
              "points":FieldValue.increment(points),
              "challengeExams":FieldValue.arrayUnion([challengeExam.id]),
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

        return true;
      }).catchError((onError){
        print("Error $onError");
        return false;
      });
      
    }else{

      return FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges").doc(challengeExam.id).update({
        "isAccepted":true,
        "participant2":participant.toJson(),
      }).then((documentReference){

        double points = (participant.gotNumber/(challengeExam.questionList.length*challengeExam.level.positiveMarks))*5; // 1 to 5

        //update to user
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
          "correctAns":FieldValue.increment(participant.correctAnswered),
          "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
          "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
          "points":FieldValue.increment(points),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
              "correctAns":FieldValue.increment(participant.correctAnswered),
              "wrongAns":FieldValue.increment(challengeExam.participant2.totalAnswered-participant.correctAnswered),
              "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
              "points":FieldValue.increment(points),
            });
          }
        });


        //update to daily
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update({
          "correctAns":FieldValue.increment(participant.correctAnswered),
          "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
          "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
          "points":FieldValue.increment(points),
          "challengeExams":FieldValue.arrayUnion([challengeExam.id]),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set({
              "correctAns":FieldValue.increment(participant.correctAnswered),
              "wrongAns":FieldValue.increment(participant.totalAnswered-participant.correctAnswered),
              "totalQuestion":FieldValue.increment(challengeExam.questionList.length),
              "points":FieldValue.increment(points),
              "challengeExams":FieldValue.arrayUnion([challengeExam.id]),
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

        return true;
      }).catchError((onError){
        return false;
      });
      
      
    }
  }


  //get live Exam Result
  static Stream<APIResponse<ChallengeExam>> getChallengeExamResult(String id) {
    DocumentReference challengeExamResultRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges").doc(id);


    return challengeExamResultRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        ChallengeExam challengeExamResult = ChallengeExam.fromJson(snapshot.data());
        challengeExamResult.id = snapshot.id;

        return APIResponse<ChallengeExam>(data: challengeExamResult);
      } else {
        return APIResponse<ChallengeExam>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<ChallengeExam>(error: true, errorMessage: "An Error Occurred");
    });
  }
  
  //get Challenges
  static Stream<APIResponse<List<ChallengeExam>>> getChallenges(int limit) {
    CollectionReference challengesRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges");

    return challengesRef.where("participants",arrayContains: CurrentUserProvider().getUser().uid).orderBy('dateTime',descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot) {
      List<ChallengeExam> challenges=[];

      challenges.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){

        ChallengeExam challengeExam =  ChallengeExam.fromJson(documentSnapshot.data());
        challengeExam.id = documentSnapshot.id;

        return challengeExam;
      }).toList());

      return APIResponse<List<ChallengeExam>>(data: challenges);

    }).handleError((onError) {
      print("onError");
      return APIResponse<List<ChallengeExam>>(error: true, errorMessage: "An Error Occurred");
    });

  }

  //get Challenges
  static Stream<APIResponse<List<ChallengeExam>>> getNotAcceptedChallenges() {
    CollectionReference challengesRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges");

    return challengesRef.where("participant2.uid",isEqualTo: CurrentUserProvider().getUser().uid).where("isAccepted",isEqualTo: false).where("isDenied",isEqualTo: false).orderBy('dateTime',descending: true).limit(5).snapshots().map((QuerySnapshot querySnapshot) {
      List<ChallengeExam> challenges=[];

      challenges.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){

        ChallengeExam challengeExam =  ChallengeExam.fromJson(documentSnapshot.data());
        challengeExam.id = documentSnapshot.id;

        return challengeExam;
      }).toList());

      return APIResponse<List<ChallengeExam>>(data: challenges);

    }).handleError((onError) {
      print("onError");
      return APIResponse<List<ChallengeExam>>(error: true, errorMessage: "An Error Occurred");
    });

  }

  //challenge denied
  static Future<bool> challengeDenied(String id){
    return FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Challenges").doc(id).update({
      "isDenied":true,
    }).then((value) => true).catchError((onError)=>false);
  }

}