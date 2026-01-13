import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebaseAuth;
import 'package:firebase_storage/firebase_storage.dart';
//Firebase Instance
class FirebaseInstance{
  FirebaseAnalytics analytics;
  FirebaseAnalyticsObserver observer;
  firebaseAuth.FirebaseAuth auth;
  DatabaseReference databaseRef;
  FirebaseFirestore firestore;
  FirebaseStorage storage;
  FirebaseCrashlytics crashlytics;
  

  //singleton
  static final _instance = FirebaseInstance._internal();

  factory FirebaseInstance(){
    return _instance;
  }

  FirebaseInstance._internal(){
    analytics = FirebaseAnalytics.instance;
    observer = FirebaseAnalyticsObserver(analytics: analytics);
    auth = firebaseAuth.FirebaseAuth.instance;
    firestore = FirebaseFirestore.instance;
    storage = FirebaseStorage.instance;
    crashlytics = FirebaseCrashlytics.instance;
    FirebaseDatabase firebaseDatabase = FirebaseDatabase.instance;
    firebaseDatabase.setPersistenceEnabled(true);
    firebaseDatabase.setPersistenceCacheSizeBytes(100000000);
    databaseRef = firebaseDatabase.reference();
    databaseRef.keepSynced(true);
  }
}