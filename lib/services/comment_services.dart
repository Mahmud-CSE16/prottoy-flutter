import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/comment.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/comment_reply.dart';


class CommentServices {

  static Stream<APIResponse<List<Comment>>> getComments(String videoId,{int limit = 10}) {
    CollectionReference commentsRef = FirebaseFirestore.instance.collection("Courses/Videos/comments");

    return commentsRef.where("videoID",isEqualTo: videoId).limit(limit).orderBy('timestamp',descending: true).snapshots().map((QuerySnapshot querySnapshot) {
      List<Comment> comments=[];

      comments.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        Comment comment =  Comment.fromJson(documentSnapshot.data());
        comment.id = documentSnapshot.id;
        return comment;
      }).toList());

      return APIResponse<List<Comment>>(data: comments);

    }).handleError((onError) {
      return APIResponse<List<Comment>>(error: true, errorMessage: "An Error Occurred");
    });

  }

 static Stream<APIResponse<List<CommentReply>>> getReplies(commentId) {
   CollectionReference repliesRef = FirebaseFirestore.instance.collection("Courses/Videos/commentReplies");

    return repliesRef.where("commentId",isEqualTo:commentId).orderBy('timestamp').snapshots().map((QuerySnapshot querySnapshot) {
      List<CommentReply> replies=[];

      replies.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        CommentReply reply =  CommentReply.fromJson(documentSnapshot.data());
        return reply;
      }).toList());

      return APIResponse<List<CommentReply>>(data: replies);

    }).handleError((onError) {
      return APIResponse<List<CommentReply>>(error: true, errorMessage: "An Error Occurred");
    });

  }
}