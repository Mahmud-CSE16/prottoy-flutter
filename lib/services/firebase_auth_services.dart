import 'package:firebase_auth/firebase_auth.dart' as firebaseAuth;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/data_connection_check.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class FirebaseAuthServices{
  static firebaseAuth.FirebaseAuth _auth = firebaseAuth.FirebaseAuth.instance;
  static get auth => _auth;

  /// APIResponse<bool> isNewUser(true/false)
  /*static Future<APIResponse<bool>> loginWithFacebook() async{
    //redirect to facebook
    final FacebookLogin facebookLogin = FacebookLogin();
    final FacebookLoginResult facebookLoginResult = await facebookLogin.logIn(['email','public_profile']);

    if(facebookLoginResult.status == FacebookLoginStatus.loggedIn) {
      FacebookAccessToken facebookAccessToken = facebookLoginResult.accessToken;
      AuthCredential authCredential = FacebookAuthProvider.getCredential(accessToken: facebookAccessToken.token);
      AuthResult authResult = await FirebaseInstance().firebaseAuth.signInWithCredential(authCredential);
      FirebaseUser authUser = authResult.user;
      //get posts
      AuthUser().setUser(authUser);
      if(authResult.additionalUserInfo.isNewUser) {
        return APIResponse<bool>(data: true);
      }else{
        return APIResponse<bool>(data: false);
      }
    }else{
      print(facebookLoginResult.status);
      return APIResponse<bool>(error: true,errorMessage: "An Error Occured ${facebookLoginResult.status}");
    }
  }*/


  static Future<APIResponse<bool>> createAccountWithEmailAndPassword(String name, String email, String password) async {

    if( !await isInternetConnected() ){
      return APIResponse<bool>(error: true,errorMessage: "Please choose an Account");
    }

    try {
      firebaseAuth.UserCredential _authResult = await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password);
      await _authResult.user?.updateDisplayName(name);

      AuthUser().currentUser = _authResult.user;

      _authResult.user?.sendEmailVerification();

      return APIResponse<bool>(data: true);

    } on firebaseAuth.FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return APIResponse<bool>(error: true,errorMessage: "The password provided is too weak.");
      } else if (e.code == 'email-already-in-use') {
        return APIResponse<bool>(error: true,errorMessage: "The account already exists for that email.");
      } else if (e.code == 'invalid-email') {
        return APIResponse<bool>(error: true,errorMessage: "The email address is badly formatted.");
      }else{
        return APIResponse<bool>(error: true,errorMessage: "An error occurred.");
      }
    } catch (e) {
      return APIResponse<bool>(error: true,errorMessage: "An error occurred.");
    }

  }

  static Future<APIResponse<bool>> loginWithEmailAndPassword(String email, String password) async {

    if( !await isInternetConnected() ){
      return APIResponse<bool>(error: true,errorMessage: "Please choose an Account");
    }

    try {
      var _authResult = await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
      //if (_authResult.user!.emailVerified) {

      AuthUser().currentUser = _authResult.user;

      print(AuthUser().currentUser.phoneNumber);

      return APIResponse<bool>(data: true);

      // }else{
      //   Get.snackbar("Login Failed", "Please verify the email ${_authResult.user!.email}",backgroundColor: Colors.red,snackPosition: SnackPosition.BOTTOM,mainButton: TextButton(onPressed: (){ _authResult.user?.sendEmailVerification();}, child: const Text("Verify")));
      // }
    } on firebaseAuth.FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return APIResponse<bool>(error: true,errorMessage: "No user found for that email.");
      } else if (e.code == 'wrong-password') {
        return APIResponse<bool>(error: true,errorMessage: "Wrong password provided for that user.");
      }else if (e.code == 'invalid-email') {
        return APIResponse<bool>(error: true,errorMessage: "The email address is badly formatted.");
      }else{
        return APIResponse<bool>(error: true,errorMessage: "An error occurred.");
      }
    } catch (e) {
      return APIResponse<bool>(error: true,errorMessage: "An error occurred.");
    }
  }

  static Future<APIResponse<bool>> loginWithGoogleIsNew() async{
    //redirect to google

    final GoogleSignIn _googleSignIn = GoogleSignIn();
    GoogleSignInAccount googleSignInAccount = await _googleSignIn.signIn();

    if(googleSignInAccount == null){
      return APIResponse<bool>(error: true,errorMessage: "Please choose an Account");
    }

    GoogleSignInAuthentication googleSignInAuthentication =  await googleSignInAccount.authentication;


    final firebaseAuth.AuthCredential credential = firebaseAuth.GoogleAuthProvider.credential(
        idToken: googleSignInAuthentication.idToken,
        accessToken: googleSignInAuthentication.accessToken);



    final firebaseAuth.UserCredential authResult = await _auth.signInWithCredential(credential);
    final firebaseAuth.User authUser = authResult.user;


    /*print(googleSignInAccount.email);
    print(googleSignInAccount.displayName);*/

    //get posts
    AuthUser().currentUser = authUser;
    AuthUser().googleSignInAccount = googleSignInAccount;

    if(authResult.additionalUserInfo.isNewUser) {
      return APIResponse<bool>(data: true);
    }else{
      return APIResponse<bool>(data: false);
    }
  }


}