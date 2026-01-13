import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/models/arguments/exam_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class PracticeExamServices {

  //get Practice Exam Questions
  static Stream<APIResponse<List<MCQQuestion>>> getExamQuestions(ExamArguments practiceExamArguments) {

    CollectionReference collectionReference = FirebaseInstance().firestore.collection('ExamOrQuiz/Question/MCQ');

    List<Stream<QuerySnapshot>> streams = [];
    
    int limit = (practiceExamArguments.level.numberOfQuestions/practiceExamArguments.selectedChapters.length).ceil();

    practiceExamArguments.selectedChapters.forEach((chapter) {
      String id = collectionReference.id;
      Stream<QuerySnapshot> stream = collectionReference
          .where(FieldPath.documentId,isGreaterThan: id)
          .where("subject",isEqualTo: practiceExamArguments.subject.subjectId)
          .where("levels",arrayContains: practiceExamArguments.level.name)
          .where('chapter',isEqualTo: chapter)
          .limit(limit)
          .snapshots();

      streams.add(stream);

      Stream<QuerySnapshot> stream1 = collectionReference
          .where(FieldPath.documentId,isLessThanOrEqualTo: id)
          .where("subject",isEqualTo: practiceExamArguments.subject.subjectId)
          .where("levels",arrayContains: practiceExamArguments.level.name)
          .where('chapter',isEqualTo: chapter)
          .limit(limit)
          .snapshots();

      streams.add(stream1);

    });
    

    StreamZip streamZip = StreamZip(streams);



    return streamZip.map((querySnapshots) {

      List<MCQQuestion> questions = [];

      querySnapshots.forEach((element) {
        QuerySnapshot querySnapshot = element;

        questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
          MCQQuestion question =  MCQQuestion.fromJson(documentSnapshot.data());
          question.id = documentSnapshot.id;
          return question;
        }).toList());

      });

      questions.shuffle();


      return APIResponse<List<MCQQuestion>>(data: questions.sublist(0,practiceExamArguments.level.numberOfQuestions));
    }).handleError((onError){
      return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //set Practice Exam Result to db
  static void practiceExamResultSentToDB(PracticeExamResult practiceExamResult){
    //add practice exam result
    FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/PracticeExams")
        .add(practiceExamResult.toJson()).then((documentReference){

      double points = (practiceExamResult.gotNumber/(practiceExamResult.totalNumber))*5; // 1 to 5
        //update to Results user
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
          "correctAns":FieldValue.increment(practiceExamResult.correctAnswered),
          "wrongAns":FieldValue.increment(practiceExamResult.totalAnswered-practiceExamResult.correctAnswered),
          "totalQuestion":FieldValue.increment(practiceExamResult.totalQuestion),
          "points":FieldValue.increment(points),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
              "correctAns":FieldValue.increment(practiceExamResult.correctAnswered),
              "wrongAns":FieldValue.increment(practiceExamResult.totalAnswered-practiceExamResult.correctAnswered),
              "totalQuestion":FieldValue.increment(practiceExamResult.totalQuestion),
              "points":FieldValue.increment(points),
            });
          }
        });


        //update to daily
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update({
          "correctAns":FieldValue.increment(practiceExamResult.correctAnswered),
          "wrongAns":FieldValue.increment(practiceExamResult.totalAnswered-practiceExamResult.correctAnswered),
          "totalQuestion":FieldValue.increment(practiceExamResult.totalQuestion),
          "points":FieldValue.increment(points),
          "practiceExams":FieldValue.arrayUnion([documentReference.id]),
        }).catchError((onError){

          //set Results user
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set({
              "correctAns":FieldValue.increment(practiceExamResult.correctAnswered),
              "wrongAns":FieldValue.increment(practiceExamResult.totalAnswered-practiceExamResult.correctAnswered),
              "totalQuestion":FieldValue.increment(practiceExamResult.totalQuestion),
              "points":FieldValue.increment(points),
              "practiceExams":FieldValue.arrayUnion([documentReference.id]),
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

    }).catchError((onError){

    });
  }




  //get Practice Exam Result
  static Stream<APIResponse<PracticeExamResult>> getPracticeExamResult(String id) {
    DocumentReference practiceExamResultRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/PracticeExams").doc(id);


    return practiceExamResultRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        PracticeExamResult practiceExamResult = PracticeExamResult.fromJson(snapshot.data());
        practiceExamResult.id = snapshot.id;

        return APIResponse<PracticeExamResult>(data: practiceExamResult);
      } else {
        return APIResponse<PracticeExamResult>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<PracticeExamResult>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get live Exam Results
  static Stream<APIResponse<List<PracticeExamResult>>> getPracticeExamResults(int limit) {
    CollectionReference practiceExamResultsRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/PracticeExams");


    return practiceExamResultsRef.orderBy("dateTime",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<PracticeExamResult> practiceExamResults =[];

      practiceExamResults.addAll(querySnapshot.docs.map((documentSnapshot) {
        PracticeExamResult practiceExamResult = PracticeExamResult.fromJson(documentSnapshot.data());
        practiceExamResult.id = documentSnapshot.id;
        return practiceExamResult;
      }).toList());

      return APIResponse<List<PracticeExamResult>>(data: practiceExamResults);

    }).handleError((onError){
      return APIResponse<List<PracticeExamResult>>(error: true, errorMessage: "An Error Occurred");
    });
  }


}