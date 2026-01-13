import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/user_daily.dart';

class DailyServices {


  // //get Challenge Exam Questions
  // static Stream<APIResponse<List<MCQQuestion>>> getChallengeExamQuestions(List<String> questionList) {
  //
  //   CollectionReference collectionReference = FirebaseInstance().firestore.collection('ExamOrQuiz/Question/MCQ');
  //
  //   List<Stream<DocumentSnapshot>> streams = [];
  //
  //
  //   questionList.forEach((id) {
  //     Stream<DocumentSnapshot> stream = collectionReference.doc(id).snapshots();
  //     streams.add(stream);
  //   });
  //
  //
  //   StreamZip streamZip = StreamZip(streams);
  //
  //
  //
  //   return streamZip.map((snapshot) {
  //
  //     List<MCQQuestion> questions = [];
  //
  //     snapshot.forEach((element) {
  //       DocumentSnapshot documentSnapshot = element;
  //
  //       MCQQuestion question = MCQQuestion.fromJson(documentSnapshot.data());
  //       question.id = documentSnapshot.id;
  //
  //       questions.add(question);
  //
  //     });
  //
  //     questions.shuffle();
  //
  //     return APIResponse<List<MCQQuestion>>(data: questions);
  //   }).handleError((onError){
  //     return APIResponse<List<MCQQuestion>>(error: true, errorMessage: "An Error Occurred");
  //   });
  // }

  //get Challenges
  static Stream<APIResponse<List<UserDaily>>> getUserDailies(int limit) {
    CollectionReference userDailyRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily");

    return userDailyRef.orderBy('date',descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot) {
      List<UserDaily> dailies=[]; 

      dailies.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){

        UserDaily daily =  UserDaily.fromJson(documentSnapshot.data());

        return daily;
      }).toList());

      return APIResponse<List<UserDaily>>(data: dailies);

    }).handleError((onError) {
      print(onError);
      return APIResponse<List<UserDaily>>(error: true, errorMessage: "An Error Occurred");
    });

  }

}