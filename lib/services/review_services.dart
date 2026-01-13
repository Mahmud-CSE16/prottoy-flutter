import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/review.dart';
import 'package:prottoy/models/review_reply.dart';


class ReviewServices {

  static Stream<APIResponse<List<Review>>> getReviews(String videoId,{int limit = 10}) {
    CollectionReference reviewsRef = FirebaseFirestore.instance.collection("Courses/Videos/reviews");

    return reviewsRef.where("videoID",isEqualTo: videoId).orderBy('timestamp',descending: true).snapshots().map((QuerySnapshot querySnapshot) {
      List<Review> reviews=[];

      reviews.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        Review review =  Review.fromJson(documentSnapshot.data());
        review.id = documentSnapshot.id;
        return review;
      }).toList());

      return APIResponse<List<Review>>(data: reviews);

    }).handleError((onError) {
      return APIResponse<List<Review>>(error: true, errorMessage: "An Error Occurred");
    });

  }


 static Stream<APIResponse<List<ReviewReply>>> getReplies(reviewId) {
   CollectionReference repliesRef = FirebaseFirestore.instance.collection("Courses/Videos/reviewReplies");

    return repliesRef.where("reviewId",isEqualTo:reviewId).orderBy('timestamp').snapshots().map((QuerySnapshot querySnapshot) {
      List<ReviewReply> replies=[];

      replies.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        ReviewReply reply =  ReviewReply.fromJson(documentSnapshot.data());
        return reply;
      }).toList());

      return APIResponse<List<ReviewReply>>(data: replies);

    }).handleError((onError) {
      return APIResponse<List<ReviewReply>>(error: true, errorMessage: "An Error Occurred");
    });

  }
}