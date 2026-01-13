import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/config/size_config.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/arguments/youtube_playlist_arguments.dart';
import 'package:prottoy/screens/Download/video_download_screen.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/screens/Badges/badges_page.dart';
import 'package:prottoy/screens/ContactUs/contact_us_page.dart';
import 'package:prottoy/screens/FollowUs/follow_us_page.dart';
import 'package:prottoy/screens/Main/Profile/edit_profile_page.dart';
import 'package:prottoy/screens/Subscription/my_courses_page.dart';
import 'package:prottoy/screens/Subscription/subscription_plan/subscription_plan_page.dart';
import 'package:prottoy/screens/MyRoutine/my_routine_page.dart';
import 'package:prottoy/screens/Payment/balance_page.dart';
import 'package:prottoy/screens/YoutubeActivity/youtube_playlist_page.dart';
import 'package:prottoy/services/common_services.dart';
import 'package:provider/provider.dart';
import 'package:share/share.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({
    Key key,
  }) : super(key: key);

  @override
  _HomeDrawerState createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {

  ThemeProvider themeProvider;
  CurrentUserProvider currentUserProvider;

  bool isUpdate = false;


  @override
  void didChangeDependencies() async{
    super.didChangeDependencies();

    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    //String appName = packageInfo.appName;
    //String packageName = packageInfo.packageName;
    //String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;

    print(buildNumber);


    CommonServices.getAppSettings().listen((apiResponse) {
      if(apiResponse.data != null && mounted) {
        if (buildNumber.compareTo(apiResponse.data.android.versionCode) >= 0) {
          setState(() {
            isUpdate = false;
          });
        } else {
          setState(() {
            isUpdate = true;
          });
        }
      }
    },onError: (onError){
      print("onError: $onError");
    });
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);

    return Drawer(
      child: Container(
        child: Stack(
          children: [
            Container(
              height: SizeConfig.screenHeight,
              margin: EdgeInsets.only(top: 140),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if(isUpdate)InkWell(
                      onTap: () async{
                        const url = 'https://play.google.com/store/apps/details?id=bd.com.prottoy';
                        if (await canLaunch(url)) {
                          await launch(url);
                        } else {
                          //throw 'Could not launch $url';
                        }
                      },
                      child: Row(
                        children: [
                          DrawerItem(
                            themeProvider: themeProvider,
                            title: "Update",
                            iconPath: DrawerSvg.getPath("update"),
                            onTap: null,
                          ),
                          Container(
                            margin: EdgeInsets.only(top:3),
                            padding: EdgeInsets.all(3.5),
                            decoration: BoxDecoration(
                                color: AppColor.blue,
                                shape: BoxShape.circle,
                                boxShadow: [BoxShadow(color: AppColor.examScreenColor,blurRadius: 3)]
                            ),
                          ),
                        ],
                      ),
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "My Wallet",
                      iconPath: DrawerSvg.getPath("purse"),
                      onTap: (){
                        Navigator.of(context).pushNamed(BalancePage.routeName);
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "My Courses",
                      iconPath: DrawerSvg.getPath("myCourses"),
                      onTap: (){
                        Navigator.pushNamed(context, MyCoursesPage.routeName);
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Offline Videos",
                      iconPath: DrawerSvg.getPath("download"),
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>VideoDownloadScreen(title: "Video Download", platform: Theme.of(context).platform)));
                        // Navigator.push(context, MaterialPageRoute(builder: (context)=>VideoDownloadScreenEncrypted()));
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "My Routine",
                      iconPath: DrawerSvg.getPath("myRoutine"),
                      onTap: (){
                        Navigator.pushNamed(context, MyRoutinePage.routeName);
                      },
                    ),
                    // SizedBox(height: 10,),
                    // DrawerItem(
                    //   themeProvider: themeProvider,
                    //   title: "Learning Analytics",
                    //   iconPath: DrawerSvg.getPath("learning-analytics"),
                    //   onTap: (){
                    //     Navigator.of(context).pushNamed(MainPage.routeName,arguments: );
                    //   },
                    // ),
                    // SizedBox(height: 10,),
                    // DrawerItem(
                    //   themeProvider: themeProvider,
                    //   title: "Bookmarks",
                    //   iconPath: DrawerSvg.getPath("bookmark"),
                    //   onTap: (){
                    //
                    //   },
                    // ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Badges",
                      iconPath: DrawerSvg.getPath("badge"),
                      onTap: (){
                        Navigator.of(context).pushNamed(BadgesPage.routeName);
                      },
                    ),
                    // SizedBox(height: 10,),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Learn With Fun",
                      iconPath: DrawerSvg.getPath("game"),
                      onTap: (){
                        Navigator.of(context).pushNamed(YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "Learn With Fun",playListId: "PLRodLxZ-JRYHW5-wegvdJ13sJdlB2YonM"));
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Visit Our Website",
                      iconPath: DrawerSvg.getPath("website"),
                      onTap: ()async{
                        const url = 'https://prottoy.com.bd/';
                        if (await canLaunch(url)) {
                        await launch(url);
                        } else {
                        //throw 'Could not launch $url';
                        }
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Contact Us",
                      iconPath: DrawerSvg.getPath("contact"),
                      onTap: (){
                        Navigator.of(context).pushNamed(ContactUsPage.routeName);
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Follow Us",
                      iconPath: DrawerSvg.getPath("follow"),
                      onTap: (){
                        Navigator.of(context).pushNamed(FollowUsPage.routeName);
                      },
                    ),
                    // SizedBox(height: 10,),
                    // DrawerItem(
                    //   themeProvider: themeProvider,
                    //   title: "Redeem Voucher",
                    //   iconPath: DrawerSvg.getPath("voucher"),
                    //   onTap: (){
                    //
                    //   },
                    // ),
                    // SizedBox(height: 10,),
                    InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(YoutubePlaylistPage.routeName,arguments: YoutubePlaylistArguments(playListTitle: "How to Use",playListId: "PLRodLxZ-JRYH5W6kqMq4im6TsXIY1hxtr"));
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DrawerItem(
                            themeProvider: themeProvider,
                            title: "How to Use",
                            iconPath: DrawerSvg.getPath("howTo"),
                            onTap: null,
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 20),
                            padding: EdgeInsets.symmetric(horizontal: 8,vertical: 3),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: AppGradient.getColorGradient("default"),
                              //border: Border.all(color: AppColor.defaultColorLight,width: 1),
                            ),
                            child: Text("Tutorial",style: TextStyle(fontSize: 7,color: themeProvider.isLightTheme? Colors.white:Colors.black,fontWeight: FontWeight.w500),),
                          )
                        ],
                      ),
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Toggle Theme",
                      iconPath: DrawerSvg.getPath("theme"),
                      onTap: (){
                        themeProvider.toggleThemeData();
                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Share the App",
                      iconPath: DrawerSvg.getPath("share"),
                      onTap: () async{
                        //https://play.google.com/store/apps/details?id=bd.com.prottoy
                        //"Interactive Learning Platform\nCLICK | LEARN | EXCEL\n\nDownload App: https://play.google.com/store/apps/details?id=bd.com.prottoy\n\nVisit our website: https://prottoy.com.bd/";


                        final RenderBox box = context.findRenderObject();
                        await Share.share("An Ed-Tech Platform where learning is made easier\n\nCLICK | LEARN | EXCEL\n\nDownload App: https://play.google.com/store/apps/details?id=bd.com.prottoy\n\nVisit our website: https://prottoy.com.bd/\n\nSubscribe Our Channel: https://www.youtube.com/channel/UCCWGGrud9kDnF9U73frAK5g",
                            subject: "Prottoy App",
                            sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);

                      },
                    ),
                    DrawerItem(
                      themeProvider: themeProvider,
                      title: "Rate Us",
                      iconPath: DrawerSvg.getPath("rate"),
                      onTap: () async{
                        const url = 'https://play.google.com/store/apps/details?id=bd.com.prottoy';
                        if (await canLaunch(url)) {
                        await launch(url);
                        } else {
                        //throw 'Could not launch $url';
                        }
                      },
                    ),

                    SizedBox(height: 30,),

                    InkWell(
                      onTap: (){
                        Navigator.of(context).pushNamed(SubscriptionPlanPage.routeName);
                      },
                      child: Container(
                        width: 200,
                        height: 40,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: LinearGradient(
                                begin: Alignment.bottomLeft,
                                end: Alignment.topRight,
                                colors: [
                                  AppColor.defaultColor,
                                  AppColor.defaultColor.withOpacity(.6)
                                ]
                            )
                        ),
                        child: Center(child: Text("Purchase Now",style: TextStyle(color: Colors.white, fontSize: 15,fontWeight: FontWeight.w500),)),
                      ),
                    ),
                    SizedBox(height: 90,),
                  ],
                ),
              ),
            ),
            Container(
              height: SizeConfig.screenHeight,
              child: Stack(
                children: [
                  Image.asset(DrawerImage.getPath("drawerTopBg"),fit: BoxFit.fitWidth,width: double.infinity,),
                  Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 35,
                          horizontal: 10
                      ),
                      child: InkWell(
                        onTap: (){
                          Navigator.of(context).pushNamed(EditProfilePage.routeName);
                          //Navigator.of(context).pushNamed(PublicProfilePage.routeName,arguments: currentUserProvider.getUser());
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  ClipOval(child: CachedNetworkImage(imageUrl: currentUserProvider.getUser().photoUrl,placeholder: (context,url) => Image.asset(AppImage.getPath("defaultProfile")),height: 60,width:60,fit: BoxFit.cover,errorWidget: (context,url,error) => Image.asset(AppImage.getPath("defaultProfile")) ,),),
                                  SizedBox(width: 5,),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(currentUserProvider.getUser().name,softWrap: true,maxLines: 1,overflow: TextOverflow.clip, style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 17, fontWeight: FontWeight.w500),),
                                        SizedBox(height: 7,),
                                        Text(currentUserProvider.getUser().level == null || currentUserProvider.getUser().level == ""? "Please complete profile" : currentUserProvider.getUser().level , style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 13),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            RightArrowWidget()
                          ],
                        ),
                      ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
