import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/UserOfflineCenter.dart';
import 'package:prottoy/models/college_admission_course.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/outline.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/theory_topic.dart';

class CollegeAdmissionCourseServices{
  //get CourseChapters
  static Stream<APIResponse<List<CollegeAdmissionCourse>>> getCollegeAdmissionCourseSubjects() {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("Courses/SpecialCourses/CollegeAdmission");


    return subjectRef.where("isPublished",isEqualTo: true).orderBy("serialNumber").snapshots().map((QuerySnapshot querySnapshot) {
      List<CollegeAdmissionCourse> courses=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<CollegeAdmissionCourse>>(error: true, errorMessage: "An Error Occurred");
      }

      courses.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        CollegeAdmissionCourse course =  CollegeAdmissionCourse.fromJson(documentSnapshot.data());
        course.id = documentSnapshot.id;
        return course;
      }).toList());

      return APIResponse<List<CollegeAdmissionCourse>>(data: courses);

    }).handleError((onError) {
      return APIResponse<List<CollegeAdmissionCourse>>(error: true, errorMessage: "An Error Occurred");
    });
  }

  ///CollegeAdmission
  //get Outline
  static Stream<APIResponse<Outline>> getCollegeAdmissionOutline(SubjectCourse subject) {
    DocumentReference outlineRef = FirebaseInstance().firestore.doc("Courses/SpecialCourses/CollegeAdmission/${subject.id}/Outline/outline");


    return outlineRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        Outline outline = Outline.fromJson(documentSnapshot.data());

        print(outline.videoId);

        return APIResponse<Outline>(data: outline);
      } else {
        return APIResponse<Outline>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<Outline>(
          error: true, errorMessage: "An Error Occurred");
    });
  }



  //get Theory
  static Stream<APIResponse<List<TheoryTopic>>> getCollegeAdmissionTheory(SubjectCourse subject) {
    CollectionReference theoryRef = FirebaseInstance().firestore.collection("Courses/SpecialCourses/CollegeAdmission/${subject.id}/Theory");


    return theoryRef.orderBy("serialNumber").snapshots().map((QuerySnapshot querySnapshot) {
      List<TheoryTopic> topics=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<TheoryTopic>>(error: true, errorMessage: "An Error Occurred");
      }

      topics.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        TheoryTopic topic =  TheoryTopic.fromJson(documentSnapshot.data());
        topic.id = documentSnapshot.id;
        return topic;
      }).toList());

      return APIResponse<List<TheoryTopic>>(data: topics);

    }).handleError((onError) {
      return APIResponse<List<TheoryTopic>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //getCollegeAdmissionOfflineCenter
  static Stream<APIResponse<UserOfflineCenter>> getCollegeAdmissionOfflineCenter(String userId) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("/Courses/SpecialCourses/CourseData/CollegeAdmission/UserOfflineCenter/$userId");

    return subscriptionRef.snapshots().map((DocumentSnapshot snapshot){

      if (snapshot.exists) {

        UserOfflineCenter course = UserOfflineCenter.fromJson(snapshot.data());
        course.id = snapshot.id;

        return APIResponse<UserOfflineCenter>(data: course);
      }else{
        return APIResponse<UserOfflineCenter>(error: true, errorMessage: "Is Not Exist!");
      }
    }).handleError((Object onError){
      return APIResponse<UserOfflineCenter>(error: true, errorMessage: "An Error Occurred");
    });

  }


  //add User Offline Center
  static Future<bool> addOfflineCenter(String userId,UserOfflineCenter userOfflineCenter) {
    DocumentReference subscriptionRef = FirebaseInstance().firestore.doc("/Courses/SpecialCourses/CourseData/CollegeAdmission/UserOfflineCenter/$userId");

    return subscriptionRef.set(userOfflineCenter.toJson()).then((value) => true).onError((error, stackTrace) => false);
  }


}