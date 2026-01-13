import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/arguments/question_bank_arguments.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/previous_year.dart';
import 'package:prottoy/singleton/singletons.dart';

class QuestionBankServices {

  //get Levels
  static Stream<APIResponse<List<PreviousYear>>> getPreviousYears(String level) {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("ExamOrQuiz/PreviousYear/$level");


    return subjectRef.snapshots().map((QuerySnapshot querySnapshot) {
      List<PreviousYear> previousYears=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<PreviousYear>>(error: true, errorMessage: "An Error Occurred");
      }

      previousYears.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        PreviousYear previousYear =  PreviousYear.fromJson(documentSnapshot.data());
        previousYear.id = documentSnapshot.id;
        return previousYear;
      }).toList());

      return APIResponse<List<PreviousYear>>(data: previousYears);

    }).handleError((onError) {
      return APIResponse<List<PreviousYear>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get Challenge Exam Questions
  static Stream<APIResponse<List<MCQQuestion>>> getMCQQuestions(QuestionBankArguments arguments)async*{

    CollectionReference collectionReference = FirebaseInstance().firestore.collection('ExamOrQuiz/Question/MCQ');

    if(arguments.chapter!=null){
      //chapter

      // await for (var stream in getPreviousYears(arguments.level).map((apiResponse){
      //   List<PreviousYear> previousYears = apiResponse.data;
      //
      //   List<Stream<QuerySnapshot>> streams = [];
      //
      //   previousYears.forEach((previousYear) {
      //     Stream<QuerySnapshot> stream = collectionReference
      //         .where("subject",isEqualTo: arguments.subject.id)
      //         .where("chapter",isEqualTo: arguments.chapter)
      //         .where("previousYears",arrayContains: previousYear.id)
      //         .snapshots();
      //
      //     streams.add(stream);
      //   });
      //
      //   StreamZip streamZip = StreamZip(streams);
      //
      //
      //
      //    return streamZip.map((querySnapshots) {
      //
      //     querySnapshots.forEach((element) {
      //       QuerySnapshot querySnapshot = element;
      //
      //       questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
      //         MCQQuestion question =  MCQQuestion.fromJson(documentSnapshot.data());
      //         question.id = documentSnapshot.id;
      //         return question;
      //       }).toList());
      //     });
      //
      //     return APIResponse<List<MCQQuestion>>(data: questions);
      //   });
      //
      // }).handleError((onError){
      //   return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
      // })) yield* stream;

      yield* collectionReference
          .where("subject",isEqualTo: arguments.subject.subjectId)
          .where("chapter",isEqualTo: arguments.chapter)
          .where("levels",arrayContains: arguments.level)
          .snapshots()
          .map((querySnapshot){

        List<MCQQuestion> questions = [];

        questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
            MCQQuestion question =  MCQQuestion.fromJson(documentSnapshot.data());
            question.id = documentSnapshot.id;
            return question;
          }).toList());

          return APIResponse<List<MCQQuestion>>(data: questions);
      }).handleError((onError){
        print("Error");
      });
    }else{

      //previous year
       yield* collectionReference
          .where("subject",isEqualTo: arguments.subject.subjectId)
          .where("previousYears",arrayContains: arguments.previousYear.id)
          .snapshots()
          .map((querySnapshot){
         List<MCQQuestion> questions = [];

         questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
              MCQQuestion question =  MCQQuestion.fromJson(documentSnapshot.data());
              question.id = documentSnapshot.id;
              return question;
            }).toList());

            return APIResponse<List<MCQQuestion>>(data: questions);

      }).handleError((onError){
        return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
      });
    }
  }


  //get Challenge Exam Written
  static Stream<APIResponse<List<WrittenQuestion>>> getWrittenQuestions(QuestionBankArguments arguments)async*{

    CollectionReference collectionReference = FirebaseInstance().firestore.collection('ExamOrQuiz/Question/Written');

    if(arguments.chapter!=null){
      //chapter

      // await for (var stream in getPreviousYears(arguments.level).map((apiResponse){
      //   List<PreviousYear> previousYears = apiResponse.data;
      //
      //   List<Stream<QuerySnapshot>> streams = [];
      //
      //   previousYears.forEach((previousYear) {
      //     Stream<QuerySnapshot> stream = collectionReference
      //         .where("subject",isEqualTo: arguments.subject.id)
      //         .where("chapter",isEqualTo: arguments.chapter)
      //         .where("previousYears",arrayContains: previousYear.id)
      //         .snapshots();
      //
      //     streams.add(stream);
      //   });
      //
      //   StreamZip streamZip = StreamZip(streams);
      //
      //
      //
      //    return streamZip.map((querySnapshots) {
      //
      //     querySnapshots.forEach((element) {
      //       QuerySnapshot querySnapshot = element;
      //
      //       questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
      //         WrittenQuestion question =  WrittenQuestion.fromJson(documentSnapshot.data());
      //         question.id = documentSnapshot.id;
      //         return question;
      //       }).toList());
      //     });
      //
      //     return APIResponse<List<WrittenQuestion>>(data: questions);
      //   });
      //
      // }).handleError((onError){
      //   return APIResponse<List<WrittenQuestion>>(error: true, errorMessage: "An Error Occurred");
      // })) yield* stream;

      yield* collectionReference
          .where("subject",isEqualTo: arguments.subject.subjectId)
          .where("chapter",isEqualTo: arguments.chapter)
          .where("levels",arrayContains: arguments.level)
          .snapshots()
          .map((querySnapshot){

        List<WrittenQuestion> questions = [];

        questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
          WrittenQuestion question =  WrittenQuestion.fromJson(documentSnapshot.data());
          question.id = documentSnapshot.id;
          return question;
        }).toList());

        return APIResponse<List<WrittenQuestion>>(data: questions);
      }).handleError((onError){
        print("Error");
      });

    }else{

      //previous year
       yield* collectionReference
          .where("subject",isEqualTo: arguments.subject.subjectId)
          .where("previousYears",arrayContains: arguments.previousYear.id)
          .snapshots()
          .map((querySnapshot){
         List<WrittenQuestion> questions = [];

         questions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
              WrittenQuestion question =  WrittenQuestion.fromJson(documentSnapshot.data());
              question.id = documentSnapshot.id;
              return question;
            }).toList());

            return APIResponse<List<WrittenQuestion>>(data: questions);

      }).handleError((onError){
        return APIResponse<List<WrittenQuestion>>(error: true, errorMessage: "An Error Occurred");
      });
    }
  }


  static Future<bool> updateReportToMCQ(String documentID,bool isReported){
    return FirebaseInstance().firestore.collection('ExamOrQuiz/Question/MCQ').doc(documentID).update(
        {
          "isReported":isReported,
        }
    ).then((value)=>true)
     .onError((error, stackTrace) => false)
      .catchError((onError)=>false);
  }

  static Future<bool> updateReportToWritten(String documentID,bool isReported){
    return FirebaseInstance().firestore.collection('ExamOrQuiz/Question/Written').doc(documentID).update(
        {
          "isReported":isReported,
        }
    ).then((value)=>true)
        .onError((error, stackTrace) => false)
        .catchError((onError)=>false);
  }
}