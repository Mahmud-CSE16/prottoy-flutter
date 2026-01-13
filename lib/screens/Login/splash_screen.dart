import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/screens/Login/login_page.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = "SplashScreen";
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  int pageIndex = 0;
  PageController _pageController = PageController();
  
  ThemeProvider themeProvider;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 2),(){

      setState(() {
        isLoading = false;
      });

    });
  }

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      body: isLoading? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            SvgPicture.asset(
              AppSvg.getPath("logo"),
              width: 200,
              height: 200,
              fit: BoxFit.fitHeight,
            ),
            Shimmer.fromColors(
              baseColor: themeProvider.themeColor().defaultColor.withOpacity(.2),
              highlightColor: themeProvider.themeColor().defaultColor.withOpacity(.4),
              direction: ShimmerDirection.ltr,
              enabled: true,
              child: Text("PROTTOY",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w500))
            ),
          ],
        ),
      ) : Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (value){
              setState(() {
                pageIndex = value;
              });
            },
            children: [
              Container(
                child: Column(
                  children: [
                    SizedBox(height: 50,),
                    Expanded(child: SvgPicture.asset(AppSvg.getPath("click"))),
                    SizedBox(height: 40,),
                    Text("CLICK",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 30,fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal:20.0),
                      child: Text("Interactive video lessons that make\nlearning simple and fun",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 15),),
                    ),
                    SizedBox(height: 40,),
                    SizedBox(width: 170,height: 40,child: DefaultButton(onPressed: (){
                      _pageController.animateToPage(1, duration: Duration(milliseconds:300), curve: Curves.easeIn);
                    }, buttonText: "◄  Next  ►")),
                    SizedBox(height: 40,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),

              Container(
                child: Column(
                  children: [
                    SizedBox(height: 50,),
                    Expanded(child: SvgPicture.asset(AppSvg.getPath("learn"))),
                    SizedBox(height: 40,),
                    Text("LEARN",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 30,fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal:20.0),
                      child: Text("Practice as you go to make your\nlearning permanent",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 15),),
                    ),
                    SizedBox(height: 40,),
                    SizedBox(width: 170,height: 40,child: DefaultButton(onPressed: (){
                      _pageController.animateToPage(2, duration: Duration(milliseconds:300), curve: Curves.easeIn);
                    }, buttonText: "◄  Next  ►")),
                    SizedBox(height: 40,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),

              Container(
                child: Column(
                  children: [
                    SizedBox(height: 50,),
                    Expanded(child: SvgPicture.asset(AppSvg.getPath("excel"))),
                    SizedBox(height: 40,),
                    Text("EXCEL",style: TextStyle(color: themeProvider.themeColor().defaultColor,fontSize: 30,fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal:20.0),
                      child: Text("Accelerate your academic career with\nour learning assistance",textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor.withOpacity(.7),fontSize: 15),),
                    ),
                    SizedBox(height: 40,),
                    SizedBox(width: 170,height: 40,child: DefaultButton(onPressed:(){
                      Navigator.of(context).pushReplacementNamed(LoginPage.routeName);
                    }, buttonText: "◄  Get Started  ►")),
                    SizedBox(height: 40,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor.withOpacity(.6),
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: themeProvider.themeColor().defaultColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 40,
            right: 25,
            child:  InkWell(
                onTap: (){
                  Navigator.of(context).pushReplacementNamed(LoginPage.routeName);
                },
                child: Text("SKIP",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),)),
          )
        ],
      ),
    );
  }
}
