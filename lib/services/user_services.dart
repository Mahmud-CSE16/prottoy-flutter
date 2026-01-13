import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/facebook_app_events_Instance.dart';
import 'package:prottoy/singleton/singletons.dart';

class UserServices {

  static Stream<APIResponse<AppUser>> getUser(String uid) {
    DocumentReference userRef = FirebaseInstance().firestore.doc("metadata/userMetadata/userInfo/"+uid);



    return userRef.snapshots().map((DocumentSnapshot snapshot){
      if (snapshot.exists) {
        AppUser user = AppUser.fromJson(snapshot.data());

        // if(AuthUser().currentUser.uid == uid){
        //   CurrentUserProvider().setUser(user);
        // }

        return APIResponse<AppUser>(data: user);
      }else{
        return APIResponse<AppUser>(error: true, errorMessage: "No Data Found");
      }
    }).handleError((Object onError){
      return APIResponse<AppUser>(error: true, errorMessage: "Unexpected Error!!");
    });



    // return userRef.get().then((DocumentSnapshot documentSnapshot) {
    //   if (documentSnapshot.exists) {
    //     User user = User.fromJson(documentSnapshot.data());
    //     return APIResponse<User>(data: user);
    //   }else{
    //     return APIResponse<User>(error: true, errorMessage: "An Error Occurred");
    //   }
    // }).catchError((onError){
    //   return APIResponse<User>(error: true, errorMessage: "An Error Occurred");
    // });
  }


  static Future<APIResponse<bool>> setUser(AppUser user) {
    DocumentReference userRef = FirebaseInstance().firestore.doc("metadata/userMetadata/userInfo/"+user.uid);

    CurrentUserProvider().setUser(user);
    FacebookAppEventsInstance().logAppRegister();

    return userRef.set(user.toJson()).then((value){
      return APIResponse(data: true);
    }).catchError((onError){
      print("onError $onError");
      return APIResponse(data: false,error: true,errorMessage: "An Error Occurred");
    });
  }

  static Future<APIResponse<bool>> updateUser(AppUser user) {
    DocumentReference userRef = FirebaseInstance().firestore.doc("metadata/userMetadata/userInfo/"+user.uid);

    return userRef.update(user.toJson()).then((value){
      return APIResponse(data: true);
    }).catchError((onError){
      print("onError $onError");
      return APIResponse(data: false,error: true,errorMessage: "An Error Occurred");
    });
  }


  static Stream<APIResponse<List<AppUser>>> getUsers(String name) {
    CollectionReference userRef = FirebaseInstance().firestore.collection("metadata/userMetadata/userInfo/");

    return userRef.where("nameUppercase",isGreaterThanOrEqualTo: name.toUpperCase()).limit(10).snapshots().map((QuerySnapshot querySnapshot) {
      List<AppUser> users=[];

      users.addAll(querySnapshot.docs.map((QueryDocumentSnapshot documentSnapshot){
        AppUser user =  AppUser.fromJson(documentSnapshot.data());
        return user;
      }).toList());

      return APIResponse<List<AppUser>>(data: users);

    }).handleError((onError) {
      return APIResponse<List<AppUser>>(error: true, errorMessage: "An Error Occurred");
    });

  }
}