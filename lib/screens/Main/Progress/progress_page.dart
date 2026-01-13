import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Main/Home/home_drawer.dart';
import 'package:prottoy/screens/Main/Progress/life_time_tab.dart';
import 'package:prottoy/screens/Main/Progress/user_daily_tab.dart';
import 'package:provider/provider.dart';

class ProgressPage extends StatefulWidget {
  @override
  _ProgressPageState createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> with  AutomaticKeepAliveClientMixin{

  int pageIndex = 0;

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  PageController _pageController;

  ThemeProvider themeProvider;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void initState() {
    super.initState();

    _pageController = PageController(initialPage: pageIndex);
  }



  @override
  Widget build(BuildContext context) {
    super.build(context);
    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: HomeDrawer(),
      body: Column(
        children: [
          Container(
            height: 110,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(ScreenTopRightBG.getPath("progress"),height: 110, fit: BoxFit.fitHeight,),
                ),
                Positioned(
                  top: 35,
                  left: 15,
                  child: Container(
                    height: 65,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                              onTap:() => _scaffoldKey.currentState.openDrawer(),
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color:  themeProvider.themeColor().defaultColor,
                                  gradient: AppGradient.getColorGradient("default")
                                ),
                                child: SvgPicture.asset(AppSvg.getPath("drawerIcon"),color: Colors.white,width: 17,height: 15,),
                              )
                          ),
                          SizedBox(height: 10,),
                          Text("Learning Progress", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 18, fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical:5.0,horizontal: 15),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: (){
                      _pageController.animateToPage(0, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 500),
                      padding: EdgeInsets.symmetric(vertical: 7,horizontal: 10),
                      decoration: BoxDecoration(
                          color: pageIndex == 0? Colors.grey:Colors.grey.withOpacity(.4),
                          gradient: AppGradient.getColorGradient("default"),
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Center(child: Text("Lifetime", style: TextStyle(color:pageIndex == 0? Colors.white: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w600),)),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: InkWell(
                    onTap: (){
                      _pageController.animateToPage(1, duration: Duration(milliseconds: 100), curve: Curves.easeIn);
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 500),
                      padding: EdgeInsets.symmetric(vertical: 7,horizontal: 10),
                      decoration: BoxDecoration(
                          color: pageIndex == 1? Colors.grey:Colors.grey.withOpacity(.4),
                          gradient: AppGradient.getColorGradient("default"),
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Center(child: Text("Daily", maxLines: 2,softWrap: false, overflow: TextOverflow.fade, style: TextStyle(color:pageIndex == 1? Colors.white: themeProvider.themeColor().textColor, fontSize: 14, fontWeight: FontWeight.w600),)),
                    ),
                  ),
                )
              ],
            ),
          ),
          Expanded(
              child: Container(
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  onPageChanged: (value){
                    setState(() {
                      pageIndex = value;
                    });
                  },
                  children: [
                    //life time
                    LifeTimeTab(),

                    //daily
                    UserDailyTab(),
                  ],
                ),
              )
          )
        ],
      )
    );
  }

  @override
  bool get wantKeepAlive => true;
}
