import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/course_chapter.dart';
import 'package:prottoy/models/math_solve_book.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/outline.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/models/theory_topic.dart';
import 'package:prottoy/models/video.dart';

class CourseServices{
  //get CourseChapters
  static Stream<APIResponse<List<CourseChapter>>> getChapters(String subjectId) {
    CollectionReference subjectRef = FirebaseInstance().firestore.collection("Courses/Subjects/$subjectId");


    return subjectRef.where("isPublished",isEqualTo: true).snapshots().map((QuerySnapshot querySnapshot) {
      List<CourseChapter> chapters=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<CourseChapter>>(error: true, errorMessage: "An Error Occurred");
      }

      chapters.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        CourseChapter chapter =  CourseChapter.fromJson(documentSnapshot.data());
        chapter.id = documentSnapshot.id;
        return chapter;
      }).toList());

      return APIResponse<List<CourseChapter>>(data: chapters);

    }).handleError((onError) {
      return APIResponse<List<CourseChapter>>(error: true, errorMessage: "An Error Occurred");
    });
  }



  //get Video
  static Stream<APIResponse<Video>> getVideo(String videoId) {
    DocumentReference outlineRef = FirebaseInstance().firestore.doc("Courses/Videos/courseVideos/$videoId");


    return outlineRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        Video video = Video.fromJson(documentSnapshot.data());
        video.id = documentSnapshot.id;

        return APIResponse<Video>(data: video);
      } else {
        return APIResponse<Video>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<Video>(
          error: true, errorMessage: "An Error Occurred");
    });
  }



  ///Course
  //get Outline
  static Stream<APIResponse<Outline>> getOutline(CourseArguments arguments) {
    DocumentReference outlineRef = FirebaseInstance().firestore.doc("Courses/Subjects/${arguments.subject.id}/${arguments.chapter.id}/Outline/outline");


    return outlineRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        Outline outline = Outline.fromJson(documentSnapshot.data());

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

  static Stream<APIResponse<List<TheoryTopic>>> getTheory(CourseArguments arguments) {
    CollectionReference theoryRef = FirebaseInstance().firestore.collection("Courses/Subjects/${arguments.subject.id}/${arguments.chapter.id}/Theory");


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


  //get Math Solve
  static Stream<APIResponse<List<MathSolveBook>>> getAllMathSolves(CourseArguments arguments) {
    CollectionReference mathSolveRef = FirebaseInstance().firestore.collection("Courses/Subjects/${arguments.subject.id}/${arguments.chapter.id}/MathSolve");


    return mathSolveRef.orderBy("serialNumber").snapshots().map((QuerySnapshot querySnapshot) {
      List<MathSolveBook> books=[];

      if(querySnapshot.size == 0){
        return APIResponse<List<MathSolveBook>>(error: true, errorMessage: "An Error Occurred");
      }

      books.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        MathSolveBook book =  MathSolveBook.fromJson(documentSnapshot.data());
        book.id = documentSnapshot.id;
        return book;
      }).toList());

      return APIResponse<List<MathSolveBook>>(data: books);

    }).handleError((onError) {
      return APIResponse<List<MathSolveBook>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get Math Solve
  static Stream<APIResponse<MathSolveBook>> getMathSolve(String path,String bookName) {
    CollectionReference mathSolveRef = FirebaseInstance().firestore.collection(path);


    return mathSolveRef.where("name",isEqualTo: bookName).snapshots().map((QuerySnapshot querySnapshot) {
      List<MathSolveBook> books=[];

      if(querySnapshot.size == 0){
        return APIResponse<MathSolveBook>(error: true, errorMessage: "Not found.");
      }

      books.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        MathSolveBook book =  MathSolveBook.fromJson(documentSnapshot.data());
        book.id = documentSnapshot.id;
        return book;
      }).toList());

      return APIResponse<MathSolveBook>(data: books[0]);

    }).handleError((onError) {
      return APIResponse<MathSolveBook>(error: true, errorMessage: "An Error Occurred");
    });
  }




  //get Board Questions
  static Stream<APIResponse<List<String>>> getBoardQuestions(CourseArguments arguments) {
    DocumentReference boardQuestionRef = FirebaseInstance().firestore.doc("Courses/Subjects/${arguments.subject.id}/${arguments.chapter.id}/BoardQuestions/boardQuestions");


    return boardQuestionRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        List<String> videos = List<String>.from(documentSnapshot["videos"].map((chapter) => chapter));

        return APIResponse<List<String>>(data: videos);
      } else {
        return APIResponse<List<String>>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<List<String>>(
          error: true, errorMessage: "An Error Occurred");
    });
  }



  //get Short Technique
  static Stream<APIResponse<List<String>>> getShortTechniques(CourseArguments arguments) {
    DocumentReference shortTechniqueRef = FirebaseInstance().firestore.doc("Courses/Subjects/${arguments.subject.id}/${arguments.chapter.id}/ShortTechnique/shortTechnique");


    return shortTechniqueRef.snapshots().map((DocumentSnapshot documentSnapshot) {
      if (documentSnapshot.exists) {

        List<String> videos = List<String>.from(documentSnapshot["videos"].map((chapter) => chapter));

        return APIResponse<List<String>>(data: videos);
      } else {
        return APIResponse<List<String>>(
            error: true, errorMessage: "An Error Occurred");
      }
    }).handleError((onError) {
      return APIResponse<List<String>>(
          error: true, errorMessage: "An Error Occurred");
    });
  }

}