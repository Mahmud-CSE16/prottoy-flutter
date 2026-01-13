import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/api_response.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/subject.dart';

class SubjectServices {


  //get Chapters
  static Stream<APIResponse<List<String>>> getChapters(String subjectId) {
    DocumentReference subjectRef = FirebaseInstance().firestore.doc(
        "Subjects/$subjectId");


    return subjectRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {
        List<String> chapters = List<String>.from(documentSnapshot["chapters"].map((chapter) => chapter));

        return APIResponse<List<String>>(data: chapters);
      } else {
        return APIResponse<List<String>>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<List<String>>(
          error: true, errorMessage: "An Error Occurred");
    });
  }


  //get Subjects
  static Stream<APIResponse<List<SubjectCourse>>> getSubjects() {
    CollectionReference subjectsRef = FirebaseInstance().firestore.collection("Subjects");

    return subjectsRef.snapshots().map((QuerySnapshot querySnapshot) {
      List<SubjectCourse> subjects=[];

      subjects.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        SubjectCourse subject =  SubjectCourse.fromJson(documentSnapshot.data());
        subject.id = documentSnapshot.id;
        return subject;
      }).toList());

      return APIResponse<List<SubjectCourse>>(data: subjects);

    }).handleError((onError) {
      return APIResponse<List<SubjectCourse>>(error: true, errorMessage: "An Error Occurred");
    });

  }
}
