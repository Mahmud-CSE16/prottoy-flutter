
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/firebase_messaging_services.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/facebook_app_events_Instance.dart';
import 'package:prottoy/singleton/monthly_provider.dart';
import 'package:prottoy/singleton/result_provider.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/models/user_daily.dart';
import 'package:prottoy/screens/Main/AskQuestion/ask_question_page.dart';
import 'package:prottoy/screens/Main/Home/home_page.dart';
import 'package:prottoy/screens/Main/Profile/profile_page.dart';
import 'package:prottoy/screens/Main/Progress/progress_page.dart';
import 'package:prottoy/screens/Main/Recent/recent_page.dart';
import 'package:prottoy/services/common_services.dart';
import 'package:prottoy/services/leaderboard_services.dart';
import 'package:prottoy/services/payment_services.dart';
import 'package:prottoy/services/services.dart';
import 'package:prottoy/services/subscription_services.dart';
import 'package:prottoy/services/user_results_services.dart';
import 'package:provider/provider.dart';

import 'main_bloc/main_bloc.dart';


class MainPage extends StatefulWidget {
  static const String routeName = "main_page";

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with WidgetsBindingObserver {
  int _tabIndex=2;

  Size screenSize;
  PageController _pageController;
  
  ThemeProvider themeProvider;

  //time spent variable
  DateTime startAt;
  DateTime endAt;

  List<Widget> _pages = [
    AskQuestionPage(),
    ProgressPage(),
    HomePage(),
    RecentPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();

    //get App Settings Provider
    CommonServices.getAppSettings().listen((event) {
      if(event.data != null){
        print(event.data);
        CommonProvider().setAppSettings(event.data);
      }
    });

    //get User
    UserServices.getUser(AuthUser().currentUser.uid).listen((event) {
      if(event.data != null){
        print(event.data);
        CurrentUserProvider().setUser(event.data);

        //Subscribe to User level
        FirebaseMessagingServices().firebaseMessaging.subscribeToTopic(CurrentUserProvider().getUser().level);
        //Subscribe to User type
        FirebaseMessagingServices().firebaseMessaging.subscribeToTopic(CurrentUserProvider().getUser().userType);
        //send token to db
        FirebaseMessagingServices().saveDeviceToken();

        FacebookAppEventsInstance().logAppOpen();
      }
    });

    //get Balance
    PaymentServices.getBalance().listen((event) {
     if(event.data != null){
       print(event.data);
       BalanceProvider().setBalance(event.data);
     }
    });

    //get User Result
    UserResultServices.getUserResult().listen((event) {
      if(event.data != null){
        print(event.data);
        ResultProvider().setResult(event.data);
      }
    });

    //get User Subscription
    SubscriptionServices.getUserSubscription().listen((event) {
      if(event.data != null){
        print(event.data);
        SubscriptionProvider().setUserSubscription(event.data);
      }
    });

    //get SubscriptionPlan
    SubscriptionServices.getSubscriptionPlan().listen((event) {
      if(event.data != null){
        print(event.data);
        SubscriptionPlanProvider().setSubscriptionPlan(event.data);
      }
    });

    //get User Monthly
    MonthlyServices.getUserMonthly(DateTime.now()).listen((event) {
      if(event.data != null){
        print(event.data);
        MonthlyProvider().setUserMonthly(event.data);
      }
    });

    WidgetsBinding.instance.addObserver(this);
    _pageController = PageController(initialPage: _tabIndex);


    print("MainPage init state");
    startAt = DateTime.now();

   // throw FlutterError("Test Error!!");
  }

  @override
  void dispose() {

    print("MainPage dispose state");

    WidgetsBinding.instance.removeObserver(this);
    super.dispose();

  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch(state){
      case AppLifecycleState.paused:
        print("MainPage paused state");
        endAt = DateTime.now();

        print(startAt);
        print(endAt);

        int diff = endAt.difference(startAt).inSeconds;


        //timeSpends update to daily
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").update(
            {
              "timeSpent":FieldValue.increment(diff),
              "timeSpends":FieldValue.arrayUnion([TimeSpend(startAt, endAt).toJson()]),
            }
        ).catchError((onError){
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}/Daily/${DateFormat("dd-MM-yyyy").format(DateTime.now())}").set(
                {
                  "timeSpent":FieldValue.increment(diff),
                  "timeSpends":FieldValue.arrayUnion([TimeSpend(startAt, endAt).toJson()]),
                  "date": DateTime.now(),
                }
            );
          }
        });

        //timeSpends update to user
        FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").update(
            {
              "timeSpent":FieldValue.increment(diff),
            }
        ).catchError((onError){
          if(onError.code == "not-found"){
            FirebaseInstance().firestore.doc("ExamOrQuiz/Results/Users/${CurrentUserProvider().getUser().uid}").set(
                {
                  "timeSpent":FieldValue.increment(diff),
                }
            );
          }
        });
        break;
      case AppLifecycleState.resumed:
        print("MainPage resumed state");
        startAt = DateTime.now();
        break;
      case AppLifecycleState.inactive:
        print("MainPage inactive state");

        break;
      case AppLifecycleState.detached:
        print("MainPage detached state");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {

    screenSize = MediaQuery.of(context).size;

    themeProvider = Provider.of<ThemeProvider>(context);

    return SafeArea(
      top: false,
      child: Scaffold(
        body: WillPopScope(
          onWillPop: ()async{
            if(_tabIndex == 2){
              return true;
            }else {
              _pageController.jumpToPage(2);
            }
            return false;
          },
          child: Column(
            children: [

              //Balance listener
              // StreamBuilder(
              //   stream: PaymentServices.getBalance(),
              //   builder: (context,snapshot){
              //
              //     if(snapshot.data != null) {
              //       print(snapshot.data.data);
              //     }
              //
              //     return SizedBox();
              //   },
              // ),

              //Result listener
              // StreamBuilder(
              //   stream: UserResultServices.getUserResult(),
              //   builder: (context,snapshot){
              //
              //     if(snapshot.data != null && snapshot.data.data != null) {
              //       print(snapshot.data.data);
              //       resultProvider.setResult(snapshot.data.data);
              //     }
              //
              //     return SizedBox();
              //   },
              // ),

              //Subscription listener
              // StreamBuilder(
              //   stream: SubscriptionServices.getUserSubscription(),
              //   builder: (context,snapshot){
              //
              //     if(snapshot.data != null) {
              //       print(snapshot.data.data);
              //     }
              //
              //     return SizedBox();
              //   },
              // ),


              Expanded(
                child: Container(
                  child: Stack(
                    children: [
                      PageView(
                        children: _pages,
                        onPageChanged: (index){
                          if(_tabIndex != index){
                            _tabIndex = index;
                            BlocProvider.of<MainBloc>(context).add(MainNavBarTabChangeEvent(index: index));
                          }
                        },
                        controller: _pageController,
                      ),
                      Positioned(
                        bottom: 0,
                        child: getBNB(),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getBNB() {
    return BlocBuilder<MainBloc,MainState>(
      buildWhen: (previous , current) => current is MainNavBarTabChangeState ? true: false,
      builder: (context, state) {
        //animate to page view
        if(state is MainNavBarTabChangeState){
         /* _pageController.animateToPage(
              state.index, duration: Duration(milliseconds: 200),
              curve: Curves.linear);*/

          _tabIndex = state.index;
          _pageController.jumpToPage(state.index);

          return Container(
            width: screenSize.width,
            child: Stack(
              children: [
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 54,
                    decoration: BoxDecoration(
                      color: themeProvider
                          .bottomNavTheme()
                          .color,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15)),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BottomNavTabItem(onTap: () {
                      if(state.index != 0) BlocProvider.of<MainBloc>(context).add(
                          MainNavBarTabChangeEvent(index: 0));
                    },
                      title: "Ask",
                      iconPath: BottomNavItemIcon.getPath("Ask"),
                      isTaped: state.index == 0,),
                    BottomNavTabItem(onTap: () {
                      if(state.index != 1) BlocProvider.of<MainBloc>(context).add(
                          MainNavBarTabChangeEvent(index: 1));
                    },
                      title: "Progress",
                      iconPath: BottomNavItemIcon.getPath("Progress"),
                      isTaped: state.index == 1,),
                    BottomNavTabItem(onTap: () {
                      if(state.index != 2) BlocProvider.of<MainBloc>(context).add(
                          MainNavBarTabChangeEvent(index: 2));
                    },
                      title: "Home",
                      iconPath: BottomNavItemIcon.getPath("Home"),
                      isTaped: state.index == 2,),
                    BottomNavTabItem(onTap: () {
                      if(state.index != 3) BlocProvider.of<MainBloc>(context).add(
                          MainNavBarTabChangeEvent(index: 3));
                    },
                      title: "Recent",
                      iconPath: BottomNavItemIcon.getPath("Recent"),
                      isTaped: state.index == 3,),

                    BottomNavProfileItem(onTap: () {
                      if(state.index != 4) BlocProvider.of<MainBloc>(context).add(
                          MainNavBarTabChangeEvent(index: 4));
                    },
                      isTaped: state.index == 4,),


                  ],
                ),

              ],
            ),
          );
        }else{
          return SizedBox();
        }
      }
    );
  }
}
