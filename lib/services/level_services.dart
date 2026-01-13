import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/models/level.dart';
import 'package:prottoy/singleton/singletons.dart';

class LevelServices {

  //get Levels
  static Stream<APIResponse<List<Level>>> getLevels() {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("Levels");


    return subjectRef.snapshots().map((QuerySnapshot querySnapshot) {
      List<Level> levels=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<Level>>(error: true, errorMessage: "An Error Occurred");
      }

      levels.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        print(documentSnapshot.data());
        Level level =  Level.fromJson(documentSnapshot.data());
        return level;
      }).toList());

      return APIResponse<List<Level>>(data: levels);

    }).handleError((onError) {
      return APIResponse<List<Level>>(error: true, errorMessage: "An Error Occurred");
    });
  }
}