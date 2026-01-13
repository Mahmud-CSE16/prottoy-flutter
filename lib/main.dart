import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as pathProvider;
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/downloader/video_downloader.dart';
import 'package:prottoy/common/firebase_notification_handler.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/screens/Courses/crashCourse/crash_course_page.dart';
import 'package:prottoy/screens/Courses/math_solve_chapter_page.dart';
import 'package:prottoy/screens/Courses/math_solve_course_page.dart';
import 'package:prottoy/screens/Courses/video_player/comment_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_solution_page.dart';
import 'package:prottoy/screens/Login/reset_password_screen.dart';
import 'package:prottoy/screens/QuestionBank/written_question_bank/written_questions_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/course_details_page.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:prottoy/singleton/balance_singleton.dart';
import 'package:prottoy/singleton/course_important_singleton.dart';
import 'package:prottoy/singleton/monthly_provider.dart';
import 'package:prottoy/singleton/result_provider.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/screens/Badges/badges_page.dart';
import 'package:prottoy/screens/ContactUs/contact_us_page.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_adimission_course_subjects_page.dart';
import 'package:prottoy/screens/Courses/collegeAdmission/college_admission_course_page.dart';
import 'package:prottoy/screens/Courses/course_chapter_page.dart';
import 'package:prottoy/screens/Courses/course_page.dart';
import 'package:prottoy/screens/Courses/course_subjects_page.dart';
import 'package:prottoy/screens/Courses/video_player/review_page.dart';
import 'package:prottoy/screens/Courses/video_player/video_player_page.dart';
import 'package:prottoy/screens/Exam/challenge/challage_exam_bloc/challenge_exam_bloc.dart';
import 'package:prottoy/screens/Exam/challenge/challenge_exam_page.dart';
import 'package:prottoy/screens/Exam/challenge/challenge_page.dart';
import 'package:prottoy/screens/Exam/challenge/user_list_page.dart';
import 'package:prottoy/screens/Exam/course_practice/course_practice_exam_bloc/course_practice_exam_bloc.dart';
import 'package:prottoy/screens/Exam/exam_bloc/exam_bloc.dart';
import 'package:prottoy/screens/Exam/live/live_exam_bloc/live_exam_bloc.dart';
import 'package:prottoy/screens/Exam/live/live_exam_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_pre_page.dart';
import 'package:prottoy/screens/Exam/live/live_exam_videos_page.dart';
import 'package:prottoy/screens/Exam/live_exam_list_page.dart';
import 'package:prottoy/screens/Exam/practice/practice_exam_bloc/practice_exam_bloc.dart';
import 'package:prottoy/screens/FollowUs/follow_us_page.dart';
import 'package:prottoy/screens/LeaderBoard/leaderboard_page.dart';
import 'package:prottoy/screens/LeaderBoard/live_exam_leaderboard_page.dart';
import 'package:prottoy/screens/LeaderBoard/premium_leaderboard_page.dart';
import 'package:prottoy/screens/Login/login_bloc/login_bloc.dart';
import 'package:prottoy/screens/Login/registraion_page.dart';
import 'package:prottoy/screens/Login/splash_screen.dart';
import 'package:prottoy/screens/Main/AskQuestion/live_chat_page.dart';
import 'package:prottoy/screens/Main/Profile/edit_profile_page.dart';
import 'package:prottoy/screens/Main/Progress/daily_page.dart';
import 'package:prottoy/screens/Main/Recent/challenges_page.dart';
import 'package:prottoy/screens/Main/Recent/live_exam_results_page.dart';
import 'package:prottoy/screens/Main/Recent/practice_exam_results_page.dart';
import 'package:prottoy/screens/Main/Recent/recent_watched_videos_page.dart';
import 'package:prottoy/screens/Main/main_bloc/main_bloc.dart';
import 'package:prottoy/screens/Subscription/my_courses_page.dart';
import 'package:prottoy/screens/Subscription/renew_page.dart';
import 'package:prottoy/screens/Subscription/subscribe_page.dart';
import 'package:prottoy/screens/Subscription/subscription_history_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/Subscription/thank_you_page.dart';
import 'package:prottoy/screens/MyRoutine/my_routine_page.dart';
import 'package:prottoy/screens/Notification/notifications_page.dart';
import 'package:prottoy/screens/OnlineTutor/online_tutor_page.dart';
import 'package:prottoy/screens/Payment/add_balance_page.dart';
import 'package:prottoy/screens/Payment/balance_page.dart';
import 'package:prottoy/screens/Payment/congratulation_page.dart';
import 'package:prottoy/screens/Payment/payment_history_page.dart';
import 'package:prottoy/screens/Payment/voucher_page.dart';
import 'package:prottoy/screens/PublicProfile/public_profile_page.dart';
import 'package:prottoy/screens/QuestionBank/mcq_question_bank/mcq_questions_bloc/mcq_questions_bloc.dart';
import 'package:prottoy/screens/QuestionBank/mcq_question_bank/mcq_questions_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_chapters_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_level_page.dart';
import 'package:prottoy/screens/QuestionBank/question_bank_subject_page.dart';
import 'package:prottoy/screens/QuestionBank/written_question_bank/written_questions_bloc/written_questions_bloc.dart';
import 'package:prottoy/screens/CollegeAdmission/collage_admission_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_activities_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_player_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_playlist_page.dart';
import 'package:prottoy/screens/screens.dart';
import 'package:provider/provider.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Bloc.observer = AppBlocObserver();
  //firebase init
  await Firebase.initializeApp();
  FlutterError.onError = FirebaseInstance().crashlytics.recordFlutterError;
  FirebaseMessaging.onBackgroundMessage(_backgroundHandler);

  await FlutterDownloader.initialize(debug: true,ignoreSsl: true);

  bool isLightTheme = false;
  ThemeProvider themeProvider = ThemeProvider();

  try {
    final appDocumentDirectory = await pathProvider.getApplicationDocumentsDirectory();
    Hive.init(appDocumentDirectory.path);
    Hive.registerAdapter(SavedVideoAdapter());

    final settings = await Hive.openBox('settings');
    var brightness = SchedulerBinding.instance.window.platformBrightness;
    bool isLightModeOn = brightness == Brightness.light;
    isLightTheme = settings.get('isLightTheme') ?? isLightModeOn;
    themeProvider.setTheme(isLightTheme);
  }catch(e){
    print(e.message);
  }

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => themeProvider,),
      ChangeNotifierProvider(create: (_) => CurrentUserProvider(),),
      ChangeNotifierProvider(create: (_) => BalanceProvider(),),
      ChangeNotifierProvider(create: (_) => SubscriptionProvider(),),
      ChangeNotifierProvider(create: (_) => SubscriptionPlanProvider(),),
      ChangeNotifierProvider(create: (_) => ResultProvider(),),
      ChangeNotifierProvider(create: (_) => CommonProvider(),),
      ChangeNotifierProvider(create: (_) => MonthlyProvider(),),
    ],
    child: AppStart(),
  ));
}

class AppStart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return MyApp(
      themeProvider: themeProvider,
    );
  }
}


class MyApp extends StatefulWidget {
  static GlobalKey<NavigatorState> navKey = new GlobalKey<NavigatorState>();

  // This widget is the root of your application.
  final ThemeProvider themeProvider;

  const MyApp({Key key, @required this.themeProvider}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  FirebaseNotifications firebaseNotifications = FirebaseNotifications();

  @override
  void initState() {
    //NotificationHelper.showDailyNotification();
    //NotificationHelper.showIconNotification(title: "Prottoy", body: "Welcome to our learning platform");

    //firebaseNotifications SetUp
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      firebaseNotifications.setupFirebase(context);
    });

    super.initState();
  }


  @override
  Widget build(BuildContext context) {

    widget.themeProvider.getCurrentStatusNavigationBarColor();

    return LayoutBuilder(
      builder: (context,constraints){
        return OrientationBuilder(
          builder: (context, orientation){

            //init SizeConfig
            SizeConfig().init(constraints, orientation);

            return MaterialApp(
              title: 'Prottoy',
              navigatorKey: MyApp.navKey,
              debugShowCheckedModeBanner: false,
              theme: widget.themeProvider.themeData(),
              navigatorObservers: [
                FirebaseInstance().observer,
              ],
              initialRoute: FirebaseInstance().auth.currentUser != null? LoginPage.routeName : SplashScreen.routeName,
              routes: {
                SplashScreen.routeName : (context)=>SplashScreen(),
                LoginPage.routeName : (context)=>BlocProvider(
                  create: (context) => LoginBloc(),
                  child: LoginPage(),
                ),
                RegistrationPage.routeName : (context)=>RegistrationPage(),
                ResetPasswordScreen.routeName : (context)=>ResetPasswordScreen(),
                PublicProfilePage.routeName : (context)=>PublicProfilePage(user: ModalRoute.of(context).settings.arguments,),
                MainPage.routeName : (context)=>BlocProvider(
                  create: (context) => MainBloc()..add(MainNavBarTabChangeEvent(index: 2)),
                  child: MainPage(),
                ),
                CourseSubjectsPage.routeName : (context)=>CourseSubjectsPage(courseLevel: ModalRoute.of(context).settings.arguments,),
                CourseChaptersPage.routeName : (context)=>CourseChaptersPage(subject: ModalRoute.of(context).settings.arguments,),
                MathSolveChaptersPage.routeName : (context)=>MathSolveChaptersPage(subject: ModalRoute.of(context).settings.arguments,),
                CoursePage.routeName : (context)=>ChangeNotifierProvider(
                    create:(context) =>CourseIsImportantProvider(isImportant: false),
                    child: CoursePage(arguments: ModalRoute.of(context).settings.arguments,)),
                MathSolveCoursePage.routeName : (context)=>ChangeNotifierProvider(
                    create:(context) =>CourseIsImportantProvider(isImportant: false),
                    child: MathSolveCoursePage(arguments: ModalRoute.of(context).settings.arguments,)),
                // CollegeAdmissionCourseSubjectsPage.routeName : (context)=>CollegeAdmissionCourseSubjectsPage(),
                CollegeAdmissionCoursePage.routeName : (context)=>ChangeNotifierProvider(
                    create:(context) =>CourseIsImportantProvider(isImportant: false),
                    child: CollegeAdmissionCoursePage(subject: ModalRoute.of(context).settings.arguments,)),
                VideoPlayerPage.routeName : (context)=>VideoPlayerPage(arguments: ModalRoute.of(context).settings.arguments,),
                CommentPage.routeName : (context)=>CommentPage(comment: ModalRoute.of(context).settings.arguments,),
                ReviewPage.routeName : (context)=>ReviewPage(review: ModalRoute.of(context).settings.arguments,),
                ExamPage.routeName : (context)=>BlocProvider(
                        create: (context)=>ExamBloc(),
                        child: ExamPage(examLevel: ModalRoute.of(context).settings.arguments,),
                    ),
                ExamChaptersPage.routeName : (context)=>BlocProvider(
                        create: (context)=>ExamBloc(),
                        child: ExamChaptersPage(subject: ModalRoute.of(context).settings.arguments,),
                    ),
                PracticeExamPage.routeName : (context)=>BlocProvider<PracticeExamBloc>(
                        create: (context)=>PracticeExamBloc(),
                        child: PracticeExamPage(arguments: ModalRoute.of(context).settings.arguments,),
                    ),
                CoursePracticeExamPage.routeName : (context)=>BlocProvider<CoursePracticeExamBloc>(
                  create: (context)=>CoursePracticeExamBloc(),
                  child: CoursePracticeExamPage(arguments: ModalRoute.of(context).settings.arguments,),
                ),
                ChallengePage.routeName : (context)=>BlocProvider(
                      create: (context)=>ChallengeExamBloc(),
                      child: ChallengePage(arguments: ModalRoute.of(context).settings.arguments,)
                    ),
                UserListPage.routeName : (context)=>UserListPage(),
                ChallengeExamPage.routeName : (context)=>BlocProvider(
                      create: (context)=>ChallengeExamBloc(),
                      child: ChallengeExamPage(challengeExam:ModalRoute.of(context).settings.arguments)
                    ),
                LiveExamPrePage.routeName : (context)=>LiveExamPrePage(liveExam: ModalRoute.of(context).settings.arguments),
                LiveExamVideosPage.routeName : (context)=>LiveExamVideosPage(liveExam: ModalRoute.of(context).settings.arguments),
                LiveExamSolutionPage.routeName : (context)=>BlocProvider(
                       create: (context)=>LiveExamBloc(),
                       child: LiveExamSolutionPage(liveExam: ModalRoute.of(context).settings.arguments,)
                    ),
                LiveExamPage.routeName : (context)=>BlocProvider(
                    create: (context)=>LiveExamBloc(),
                    child: LiveExamPage(liveExam: ModalRoute.of(context).settings.arguments,)
                ),
                QuestionBankLevelPage.routeName : (context)=>QuestionBankLevelPage(subject: ModalRoute.of(context).settings.arguments,),
                QuestionBankSubjectPage.routeName : (context)=>QuestionBankSubjectPage(level: ModalRoute.of(context).settings.arguments,),
                QuestionBankChaptersPage.routeName : (context)=>QuestionBankChaptersPage(arguments: ModalRoute.of(context).settings.arguments,),
                MCQQuestionsPage.routeName : (context)=>BlocProvider(
                  create:(context)=> MCQQuestionsBloc(),
                  child: MCQQuestionsPage(arguments: ModalRoute.of(context).settings.arguments,),
                ),
                WrittenQuestionsPage.routeName : (context)=>BlocProvider(
                  create:(context)=> WrittenQuestionsBloc(),
                  child: WrittenQuestionsPage(arguments: ModalRoute.of(context).settings.arguments,),
                ),
                EditProfilePage.routeName : (context)=>EditProfilePage(),
                MyRoutinePage.routeName : (context)=>MyRoutinePage(),
                ChallengesPage.routeName : (context)=>ChallengesPage(),
                LiveExamListPage.routeName : (context)=>LiveExamListPage(level: ModalRoute.of(context).settings.arguments,),
                LiveExamResultsPage.routeName : (context)=>LiveExamResultsPage(),
                PracticeExamResultsPage.routeName : (context)=>PracticeExamResultsPage(),
                OnlineTutorPage.routeName : (context)=>OnlineTutorPage(),
                DailyPage.routeName : (context)=>DailyPage(userDaily: ModalRoute.of(context).settings.arguments,),
                ContactUsPage.routeName : (context)=>ContactUsPage(),
                FollowUsPage.routeName : (context)=>FollowUsPage(),
                LeaderBoardPage.routeName : (context)=>LeaderBoardPage(),
                PremiumLeaderBoardPage.routeName : (context)=>PremiumLeaderBoardPage(),
                LiveExamLeaderBoardPage.routeName : (context)=>LiveExamLeaderBoardPage(liveExamResult: ModalRoute.of(context).settings.arguments),
                YoutubePlayerPage.routeName : (context)=>YoutubePlayerPage(youtubeActivity: ModalRoute.of(context).settings.arguments,),
                YoutubeActivitiesPage.routeName : (context)=>YoutubeActivitiesPage(),
                YoutubePlaylistPage.routeName : (context)=>YoutubePlaylistPage(arguments: ModalRoute.of(context).settings.arguments,),
                NotificationsPage.routeName : (context)=>NotificationsPage(),
                BadgesPage.routeName : (context)=>BadgesPage(),
                BalancePage.routeName : (context)=>BalancePage(),
                AddBalancePage.routeName : (context)=>AddBalancePage(),
                PaymentHistoryPage.routeName : (context)=>PaymentHistoryPage(),
                VoucherPage.routeName : (context)=>VoucherPage(),
                MyCoursesPage.routeName : (context)=>MyCoursesPage(),
                SubscriptionPlanPage.routeName : (context)=>SubscriptionPlanPage(),
                CourseDetailsPage.routeName : (context)=>CourseDetailsPage(courseId: ModalRoute.of(context).settings.arguments,),
                // SubscribePage.routeName : (context)=>SubscribePage(course: ModalRoute.of(context).settings.arguments,),
                // RenewPage.routeName : (context)=>RenewPage(course: ModalRoute.of(context).settings.arguments,),
                SubscriptionHistoryPage.routeName : (context)=>SubscriptionHistoryPage(),
                ThankYouPage.routeName : (context)=>ThankYouPage(text: ModalRoute.of(context).settings.arguments),
                CongratulationPage.routeName : (context)=>CongratulationPage(text: ModalRoute.of(context).settings.arguments),
                CollageAdmissionPage.routeName : (context)=>CollageAdmissionPage(),
                CrashCoursePage.routeName : (context)=>CrashCoursePage(course: ModalRoute.of(context).settings.arguments,),
                RecentWatchedVideosPage.routeName : (context)=>RecentWatchedVideosPage(),
                LiveChatPage.routeName : (context)=>LiveChatPage()
              },
            );
          },
        );
      },
    );
  }
}


Future<void> _backgroundHandler(RemoteMessage message) async{
  await Firebase.initializeApp();
  print('Handle background service $message');

  dynamic data = message.data['data'];

  //if(!kIsWeb) FirebaseNotifications.showNotification(data['title'], data['body']);
}
