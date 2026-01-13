import 'package:prottoy/models/badge.dart';
import 'package:prottoy/models/subject.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/monthly_provider.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/user_subscription.dart';


String defaultPhotoLink = "https://firebasestorage.googleapis.com/v0/b/prottoy-16bf0.appspot.com/o/userMetadata%2Fdefault-profile.webp?alt=media&token=fd04b03a-f2ae-46ea-a312-89859016ca4e";


List<String> getLevels(){
  List<String> kLevels = ['SSC','CollegeAdmission','HSC','Admission','Varsity'];
  return kLevels;
}

List<String> getActiveLevels(){
  List<String> kLevels = ['CollegeAdmission','HSC'];
  return kLevels;
}

List<String> getDistrict(){
  List<String> kDistricts = ["Barguna",  "Barishal", "Bhola", "Jhalokati", "Patuakhali", "Pirojpur",
    "Bandarban","Brahmanbaria",   "Chandpur", "Chattogram", "Cumilla",    "Cox's Bazar","Feni",  "Khagrachhari","Lakshmipur", "Noakhali", "Rangamati",
    "Dhaka",    "Faridpur",       "Gazipur",  "Gopalganj",  "Kishoreganj","Madaripur",  "Manikganj","Munshiganj",  "Narayanganj","Narsingdi","Rajbari","Shariatpur","Tangail",
    "Bagerhat", "Chuadanga",      "Jashore",  "Jhenaidah",  "Khulna",     "Kushtia",    "Magura",   "Meherpur",    "Narail",     "Satkhira",
    "Jamalpur", "Mymensingh",     "Netrakona","Sherpur",
    "Bogura",    "Chapainawabganj","Joypurhat","Naogaon",    "Natore",     "Pabna",      "Rajshahi", "Sirajganj",
    "Dinajpur", "Gaibandha",      "Kurigram", "Lalmonirhat","Nilphamari", "Panchagarh", "Rangpur",  "Thakurgaon",
    "Habiganj", "Moulvibazar",    "Sunamganj","Sylhet"
  ];

  kDistricts.sort();

  return kDistricts;
}

String getResultGreeting(double percentage){
  String greeting;
  if(percentage>=80){
    greeting = "Outstanding";
  }else if(percentage>=70){
    greeting = "Brilliant";
  }else if(percentage>=60){
    greeting = "Superb";
  }else if(percentage>=50){
    greeting = "Excellent";
  }else if(percentage>=40){
    greeting = "Good";
  }else{
    greeting = "Keep Practicing";
  }

  return greeting;
}


String getResultGreetingText(String grating) {
  switch (grating) {
    case "Outstanding":
    case "Brilliant":
    case "Superb":{
      return "You have an amazing grasp of the topic. But don't stop here, practice more to further polish your skills.";
    }
    case "Excellent":
    case "Good":{
      return "You are almost there, but there is still room for growth. Practice to reach the pinnacle.";
    }
    case "Keep Practicing":{
      return "You have the basic understanding, but you are from perfecting the topic. Watch more classes to perfect your learning.";
    }
    default:{
      return null;
    }
  }
}



String getTimeGreeting(){
  String greeting = "";

  int hour = DateTime.now().hour;

  print(hour);

  if(hour>= 12 && hour < 17){
    greeting = "Good Afternoon";
  } else if(hour >= 17 && hour < 21){
    greeting = "Good Evening";
  } else if(hour >= 21 && hour < 24){
    greeting = "Good Night";
  } else {
    greeting = "Good Morning";
  }

  return greeting;
}



String secondToString(int seconds) {
  final int hour = seconds ~/ (60*60);
  final int minutes = (seconds % (60*60)) ~/ 60;
  final int secondss = (seconds % (60*60)) % 60;
  return '${hour==0? "":"${hour}h:"}${minutes==0? "":"${minutes}m:"}${secondss==0? "0s":"${secondss}s"}';
}


Badge getCurrentBadge(double points){
  if(points>=10000){
    return Badge.getBadge("Wizard");
  }else if(points>=5000){
    return Badge.getBadge("Expert");
  }else if(points>=2000){
    return Badge.getBadge("Genius");
  }else if(points>=1000){
    return Badge.getBadge("Scholar");
  }else {
    return Badge.getBadge("Prodigy");
  }
}

Badge getNextBadge(String name) {
  switch (name) {
    case "Prodigy":{
      return Badge.getBadge("Scholar");
    }
    case "Scholar":{
      return Badge.getBadge("Genius");
    }
    case "Genius":{
      return Badge.getBadge("Expert");
    }
    case "Expert":{
      return Badge.getBadge("Wizard");
    }
    default:{
      return null;
    }
  }
}


// course subscription
bool isCourseSubscribed(SubjectCourse course){

  if(isInTrail()){
    return true;
  }
  // Access for Admin, Teacher, Support Member, Free User
  else if(CurrentUserProvider().getUser().userType != null && ( CurrentUserProvider().getUser().userType == "Admin" || CurrentUserProvider().getUser().userType == "Teacher" || CurrentUserProvider().getUser().userType == "Support Member" || CurrentUserProvider().getUser().userType == "Free User" || CurrentUserProvider().getUser().userType == "Salesperson")){
    return true;
  }
  // Subscription
  else if(SubscriptionProvider().getUserSubscription()==null){
    return false;
  }
  //App subscription
  else if(SubscriptionProvider().getUserSubscription().app!=null && SubscriptionProvider().getUserSubscription().app.endAt.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))>=0){
    return true;
  }
  //Subject subscription
  else if (SubscriptionProvider().getUserSubscription().courses!=null && SubscriptionProvider().getUserSubscription().courses[course.level]!=null && SubscriptionProvider().getUserSubscription().courses[course.level].endAt.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))>=0){
    return true;
  }
  else if (SubscriptionProvider().getUserSubscription().courses!=null && SubscriptionProvider().getUserSubscription().courses[course.id]!=null && SubscriptionProvider().getUserSubscription().courses[course.id].endAt.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))>=0){
    return true;
  }

  return false;
}


// is paid user
bool isPremiumUser(){

  if(isInTrail()){
    return true;
  }
  // Access for Admin, Teacher, Support Member, Free User
  else if(CurrentUserProvider().getUser().userType != null && ( CurrentUserProvider().getUser().userType == "Admin" || CurrentUserProvider().getUser().userType == "Teacher" || CurrentUserProvider().getUser().userType == "Support Member" || CurrentUserProvider().getUser().userType == "Free User" || CurrentUserProvider().getUser().userType == "Salesperson")){
    return true;
  }
  // Subscription
  else if(SubscriptionProvider().getUserSubscription()==null){
    return false;
  }
  //App subscription
  else if(SubscriptionProvider().getUserSubscription().app!=null && SubscriptionProvider().getUserSubscription().app.endAt.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))>=0){
    return true;
  }
  //Subject subscription
  else if (SubscriptionProvider().getUserSubscription().courses!=null){

    List<UserSubscriptionCourse> subjects = SubscriptionProvider().getUserSubscription().courses.values.toList();

    bool isPaid=false;

    subjects.forEach((subject) {
     if(subject.endAt.compareTo(DateTime(DateTime.now().year,DateTime.now().month,DateTime.now().day))>=0){
       isPaid = true;
     }
    });

    return isPaid;

  }

  return false;
}


// isCrossedLimit
bool isCrossedWatchLimit(){

  // if(MonthlyProvider().getUserMonthly().watchedVideos != null && (MonthlyProvider().getUserMonthly().watchedVideos.length >= AppSettingsProvider().appSettings.freeMonthlyVideoLimit??30)){
  //   return true;
  // }

  // return false;

  return true;
}


// isCrossedLimit
bool isWatchedWithinMonth(String videId){

  // if(MonthlyProvider().getUserMonthly().watchedVideos != null && MonthlyProvider().getUserMonthly().watchedVideos.containsKey(videId)){
  //   return true;
  // }

  return false;
}


// is In Trail
bool isInTrail(){
  // if(SubscriptionProvider().userSubscription==null && DateTime.now().difference(CurrentUserProvider().getUser().createdAt).abs() <= Duration(days: SubscriptionPlanProvider().getSubscriptionPlan().appTrial != null? SubscriptionPlanProvider().getSubscriptionPlan().appTrial.days : 7)){
  //   return true;
  // }

  return false;
}