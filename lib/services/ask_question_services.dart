import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/ask_question.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class AskQuestionServices {


  static Stream<APIResponse<AskQuestion>> getSingleAskQuestion(String id) {
    DocumentReference askQuestionDocument = FirebaseInstance().firestore.doc("AskQuestions/userQuestions/userQuestions/$id");

    return askQuestionDocument.snapshots().map((DocumentSnapshot snapshot){
      if (snapshot.exists) {
        AskQuestion askQuestion = AskQuestion.fromJson(snapshot.data());
        askQuestion.id = snapshot.id;

        return APIResponse<AskQuestion>(data: askQuestion);
      }else{
        return APIResponse<AskQuestion>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError){
      return APIResponse<AskQuestion>(error: true, errorMessage: "An Error Occurred");
    });
  }


  static Future<APIResponse<bool>> createAskQuestion(AskQuestion askQuestion) {

    DocumentReference askQuestionDocument = FirebaseInstance().firestore.doc("AskQuestions/userQuestions/userQuestions/${askQuestion.id}");

    return askQuestionDocument.set(askQuestion.toJson()).then((value){
      return APIResponse(data: true);
    }).catchError((onError){
      print("onError $onError");
      return APIResponse(data: false,error: true,errorMessage: "An Error Occurred");
    });
  }

  // static Future<APIResponse<bool>> updateUser(AppUser user) {
  //   DocumentReference userRef = FirebaseInstance().firestore.doc("metadata/userMetadata/userInfo/"+user.uid);
  //
  //   return userRef.update(user.toJson()).then((value){
  //     return APIResponse(data: true);
  //   }).catchError((onError){
  //     print("onError $onError");
  //     return APIResponse(data: false,error: true,errorMessage: "An Error Occurred");
  //   });
  // }


  static Stream<APIResponse<List<AskQuestion>>> getAskQuestions({String questionType,int limit = 15}) {

    CollectionReference askQuestionCollection = FirebaseInstance().firestore.collection("AskQuestions/userQuestions/userQuestions");

    Query query;
    if(questionType != null) {
      query = askQuestionCollection.where("questionType", isEqualTo: questionType).where("questionBy",isEqualTo: CurrentUserProvider().getUser().uid).orderBy("updatedAt",descending: true).limit(limit);
    }else{
      query = askQuestionCollection.where("questionBy",isEqualTo: CurrentUserProvider().getUser().uid).orderBy("updatedAt",descending: true).limit(limit);
    }
    return query.snapshots().map((QuerySnapshot querySnapshot) {
      List<AskQuestion> askQuestions=[];

      askQuestions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        AskQuestion askQuestion =  AskQuestion.fromJson(documentSnapshot.data());
        askQuestion.id = documentSnapshot.id;
        return askQuestion;
      }).toList());

      return APIResponse<List<AskQuestion>>(data: askQuestions);

    }).handleError((onError) {
      return APIResponse<List<AskQuestion>>(error: true, errorMessage: "An Error Occurred");
    });

  }


  //get latest Questions
  static Stream<APIResponse<List<AskQuestion>>> getLatestAskQuestions(DateTime dateTime, {String questionType,int limit = 1}) {

    CollectionReference askQuestionCollection = FirebaseInstance().firestore.collection("AskQuestions/userQuestions/userQuestions");

    Query query;
    if(questionType != null) {
      query = askQuestionCollection.where("questionType", isEqualTo: questionType).where("questionBy",isEqualTo: CurrentUserProvider().getUser().uid).where("updatedAt",isGreaterThanOrEqualTo: dateTime).orderBy("updatedAt",descending: true).limit(limit);
    }else{
      query = askQuestionCollection.where("questionBy",isEqualTo: CurrentUserProvider().getUser().uid).where("updatedAt",isGreaterThanOrEqualTo: dateTime).orderBy("updatedAt",descending: true).limit(limit);
    }
    return query.snapshots().map((QuerySnapshot querySnapshot) {
      List<AskQuestion> askQuestions=[];

      askQuestions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        AskQuestion askQuestion =  AskQuestion.fromJson(documentSnapshot.data());
        askQuestion.id = documentSnapshot.id;
        return askQuestion;
      }).toList());

      return APIResponse<List<AskQuestion>>(data: askQuestions);

    }).handleError((onError) {
      return APIResponse<List<AskQuestion>>(error: true, errorMessage: "An Error Occurred");
    });

  }



  //update AskQuestionSeenAt
  static Future<bool> updateResultAskQuestionSeenAt(){
    
    //update to user
    return FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update({
      "askQuestionSeenAt": DateTime.now(), //1 to 5
    }).then((value) => true).catchError((onError){

      return false;

      /*//set Results user
      if(onError.code == "not-found"){
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set({
          "askQuestionSeenAt": DateTime.now(), //1 to 5
        }).then((value) => true).catchError(()=>false);
      }else{
        return false;
      }*/
    });

  }


  //update AskQuestionSeenAt
  static Future<bool> updateAskQuestionSeenAt(String askQuestionId){


    DocumentReference askQuestionDocument = FirebaseInstance().firestore.doc("AskQuestions/userQuestions/userQuestions/$askQuestionId");

    return askQuestionDocument.update({
      "userSeenAt": DateTime.now()
    }).then((value) => true).catchError((onError){

      return false;

    });

  }



  /// Previous
  static Stream<APIResponse<List<QuestionReply>>> getPreviousAskQuestions({int limit = 15}) {

    CollectionReference userChatRef = FirebaseFirestore.instance.collection("AskQuestions").doc("users").collection(CurrentUserProvider().getUser().uid);


    Query query = userChatRef.limit(limit).orderBy('timestamp',descending: true);

    return query.snapshots().map((QuerySnapshot querySnapshot) {
      List<QuestionReply> askQuestions=[];

      askQuestions.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        QuestionReply askQuestion =  QuestionReply.fromJson(documentSnapshot.data());
        return askQuestion;
      }).toList());

      return APIResponse<List<QuestionReply>>(data: askQuestions);

    }).handleError((onError) {
      return APIResponse<List<QuestionReply>>(error: true, errorMessage: "An Error Occurred");
    });

  }
}