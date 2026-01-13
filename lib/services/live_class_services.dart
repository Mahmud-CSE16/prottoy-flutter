import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/live_class.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';


class LiveClassServices {

  //get Live Class
  static Stream<APIResponse<LiveClass>> getLiveClass(String liveClassId) {
    DocumentReference liveExamRef = FirebaseInstance().firestore.doc("OnlineTutor/LiveClass/liveClasses/$liveClassId");


    return liveExamRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        LiveClass liveClass = LiveClass.fromJson(snapshot.data());
        liveClass.id = snapshot.id;

        return APIResponse<LiveClass>(data: liveClass);
      } else {
        return APIResponse<LiveClass>(error: true, errorMessage: "This course is not exist");
      }
    }).handleError((Object onError) {
      return APIResponse<LiveClass>(error: true, errorMessage: "An Error Occurred");
    });
  }

  // get live Classes
 static Stream<APIResponse<List<LiveClass>>> getClasses() {
   CollectionReference repliesRef = FirebaseFirestore.instance.collection("OnlineTutor/LiveClass/liveClasses");

    return repliesRef.where("isPublished",isEqualTo:true).where("isFinished",isEqualTo: false).orderBy('startAt').snapshots().map((QuerySnapshot querySnapshot) {
      List<LiveClass> liveClasses=[];

      liveClasses.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        LiveClass liveClass =  LiveClass.fromJson(documentSnapshot.data());
        liveClass.id = documentSnapshot.id;
        return liveClass;
      }).toList());

      return APIResponse<List<LiveClass>>(data: liveClasses);

    }).handleError((onError) {
      return APIResponse<List<LiveClass>>(error: true, errorMessage: "An Error Occurred");
    });

  }


 //add student to live class
 static Future<bool> addStudentToLiveClass(String liveClassId){

   //update to user
   return FirebaseInstance().firestore.doc("OnlineTutor/LiveClass/liveClasses/$liveClassId").update({
     "students": FieldValue.arrayUnion([CurrentUserProvider().getUser().uid]), //1 to 5
   }).then((value) => true).catchError((onError){

     return false;
   });

 }
}