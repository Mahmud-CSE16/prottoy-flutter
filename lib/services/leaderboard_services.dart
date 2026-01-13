import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_monthly.dart';
import 'package:prottoy/singleton/singletons.dart';

class MonthlyServices {


  //get User Monthly Rank
  static Stream<APIResponse<UserMonthly>> getUserMonthly(DateTime dateTime,{String monthlyPath="Monthly"}) {
    DocumentReference monthlyUserRankRef = FirebaseInstance().firestore.doc("ExamOrQuiz/Results/$monthlyPath/${DateFormat("MM-yyyy").format(dateTime)}/Rank/${CurrentUserProvider().getUser().uid}");


    return monthlyUserRankRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        UserMonthly userRank = UserMonthly.fromJson(snapshot.data());
        userRank.uid = snapshot.id;

        return APIResponse<UserMonthly>(data: userRank);
      } else {
        return APIResponse<UserMonthly>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<UserMonthly>(error: true, errorMessage: "An Error Occurred");
    });
  }


//FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Monthly/${DateFormat("MM-yyyy").format(DateTime.now())}/Rank/${CurrentUserProvider().getUser().uid}")
  //get Monthly Ranks
  static Stream<APIResponse<List<UserMonthly>>> getMonthlyRanks(DateTime month,int limit,{String monthlyPath}) {
    CollectionReference monthlyRankRef = FirebaseInstance().firestore.collection("ExamOrQuiz/Results/$monthlyPath/${DateFormat("MM-yyyy").format(month)}/Rank");


    return monthlyRankRef.orderBy("points",descending: true).limit(limit).snapshots().map((QuerySnapshot querySnapshot){
      List<UserMonthly> monthlyRanks =[];

      monthlyRanks.addAll(querySnapshot.docs.map((documentSnapshot) {
        UserMonthly monthlyRank = UserMonthly.fromJson(documentSnapshot.data());
        monthlyRank.uid = documentSnapshot.id;
        return monthlyRank;
      }).toList());

      return APIResponse<List<UserMonthly>>(data: monthlyRanks);

    }).handleError((onError){
      return APIResponse<List<UserMonthly>>(error: true, errorMessage: "An Error Occurred");
    });
  }


}