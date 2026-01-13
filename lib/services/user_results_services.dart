import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/user_result.dart';

class UserResultServices {

  //get user Result
  static Stream<APIResponse<UserResult>> getUserResult({uid}) {

    //User Result
    DocumentReference userResultRef = FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${ uid==null ? CurrentUserProvider().getUser().uid : uid}");


    return userResultRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        UserResult userResult = UserResult.fromJson(documentSnapshot.data());

        return APIResponse<UserResult>(data: userResult);
      } else {
        return APIResponse<UserResult>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<UserResult>(
          error: true, errorMessage: "An Error Occurred");
    });
  }

  //get user Results
  static Stream<APIResponse<List<UserResult>>> getUserResults(int limit) {
    CollectionReference monthlyRankRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/Users");


    return monthlyRankRef.orderBy("points",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<UserResult> userResults =[];

      userResults.addAll(querySnapshot.docs.map((documentSnapshot) {
        UserResult userResult = UserResult.fromJson(documentSnapshot.data());
        userResult.uid = documentSnapshot.id;
        return userResult;
      }).toList());

      return APIResponse<List<UserResult>>(data: userResults);

    }).handleError((onError){
      return APIResponse<List<UserResult>>(error: true, errorMessage: "An Error Occurred");
    });
  }
}
