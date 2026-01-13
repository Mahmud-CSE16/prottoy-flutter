import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/course_content.dart';
import 'package:prottoy/models/course_register_user.dart';
import 'package:prottoy/models/crash_course.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class CrashCourseServices{

  //get CrashCourse
  static Stream<APIResponse<CrashCourse>> getCrashCourse(String id) {
    DocumentReference monthlyUserRankRef = FirebaseInstance().firestore.doc("Courses/SpecialCourses/CrashCourses/$id");


    return monthlyUserRankRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        CrashCourse course = CrashCourse.fromJson(snapshot.data());
        course.id = snapshot.id;

        return APIResponse<CrashCourse>(data: course);
      } else {
        return APIResponse<CrashCourse>(error: true, errorMessage: "This course is not exist");
      }
    }).handleError((Object onError) {
      return APIResponse<CrashCourse>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get CrashCourses
  static Stream<APIResponse<List<CrashCourse>>> getCrashCourses() {
    CollectionReference crashCoursesRef = FirebaseInstance().firestore.collection("Courses/SpecialCourses/CrashCourses");


    return crashCoursesRef.where("isPublished",isEqualTo: true).snapshots().map((QuerySnapshot querySnapshot) {
      List<CrashCourse> crashCourses=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<CrashCourse>>(error: true, errorMessage: "An Error Occurred");
      }

      crashCourses.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        CrashCourse course =  CrashCourse.fromJson(documentSnapshot.data());
        course.id = documentSnapshot.id;
        return course;
      }).toList());

      return APIResponse<List<CrashCourse>>(data: crashCourses);

    }).handleError((onError) {
      return APIResponse<List<CrashCourse>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //get Course Contents
  static Stream<APIResponse<List<CourseContent>>> getCourseContents(String id) {
    CollectionReference courseContentsRef = FirebaseInstance().firestore.collection("Courses/SpecialCourses/CrashCourses/$id/courseContents");


    return courseContentsRef.where("isPublished",isEqualTo: true).orderBy("serialNumber").snapshots().map((QuerySnapshot querySnapshot) {
      List<CourseContent> contents=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<CourseContent>>(error: true, errorMessage: "An Error Occurred");
      }

      contents.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        CourseContent course =  CourseContent.fromJson(documentSnapshot.data());
        course.id = documentSnapshot.id;
        return course;
      }).toList());

      return APIResponse<List<CourseContent>>(data: contents);

    }).handleError((onError) {
      return APIResponse<List<CourseContent>>(error: true, errorMessage: "An Error Occurred");
    });
  }

  //get courseRegister
  static Future<bool> courseRegister(String courseId,CourseRegisterUser registerUser) {
    DocumentReference monthlyUserRankRef = FirebaseInstance().firestore.doc("Courses/SpecialCourses/CrashCourses/$courseId/registeredUsers/${registerUser.uid}");

    return monthlyUserRankRef.set(registerUser.toJson()).then((value){
      return true;
    }).catchError((onError){
      return false;
    });
  }


  //get getRegisterUser
  static Stream<APIResponse<CourseRegisterUser>> getRegisteredUser(String id) {
    DocumentReference monthlyUserRankRef = FirebaseInstance().firestore.doc("Courses/SpecialCourses/CrashCourses/$id/registeredUsers/${CurrentUserProvider().getUser().uid}");

    return monthlyUserRankRef.snapshots().map((DocumentSnapshot snapshot) {
      if (snapshot.exists) {
        CourseRegisterUser course = CourseRegisterUser.fromJson(snapshot.data());

        return APIResponse<CourseRegisterUser>(data: course);
      } else {
        return APIResponse<CourseRegisterUser>(error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((Object onError) {
      return APIResponse<CourseRegisterUser>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get isRegistered
  static Future<bool> courseSubscribe(String courseId,CourseRegisterUser registerUser) {
    DocumentReference monthlyUserRankRef = FirebaseInstance().firestore.doc("Courses/SpecialCourses/CrashCourses/$courseId/registeredUsers/${registerUser.uid}");

    return monthlyUserRankRef.update(registerUser.toJson()).then((value){

      //balance update
      FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").update({
        "amount":FieldValue.increment(-registerUser.amount),
      }).catchError((onError){
        //set balance
        /*if(onError.code == "not-found"){
          FirebaseInstance().firestore.doc("Payment/Payment/Users/${CurrentUserProvider().getUser().uid}").set({
            "amount":0,
            "expiryDate": DateTime.now(),
          });
        }*/
      });

      return true;
    }).catchError((onError){
      return false;
    });
  }

}