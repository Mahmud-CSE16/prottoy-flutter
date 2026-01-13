import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:prottoy/common/config/configs.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/theme_provider.dart';
import 'package:prottoy/models/arguments/course_arguments.dart';
import 'package:prottoy/models/math_solve_book.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/subscription_singleton.dart';
import 'package:prottoy/singleton/user.dart';
import 'package:prottoy/screens/Courses/components/math_solve_book_widget.dart';
import 'package:prottoy/services/course_services.dart';
import 'package:provider/provider.dart';

class MathSolveTab extends StatefulWidget {

  final CourseArguments arguments;

  MathSolveTab({@required this.arguments});

  @override
  _MathSolveTabState createState() => _MathSolveTabState();
}

class _MathSolveTabState extends State<MathSolveTab> with AutomaticKeepAliveClientMixin {

  ThemeProvider themeProvider;
  SubscriptionProvider subscriptionProvider;
  CurrentUserProvider currentUserProvider;


  MathSolveBook selectedBook;
  Lesson selectedLesson;

  List<MathSolveBook> books;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // print(widget.arguments.chapter.name);

    themeProvider = Provider.of<ThemeProvider>(context);
    subscriptionProvider = Provider.of<SubscriptionProvider>(context);
    currentUserProvider = Provider.of<CurrentUserProvider>(context);

    return Scaffold(
      body: Builder(
        builder: (context){

          return StreamBuilder(
            stream: CourseServices.getAllMathSolves(widget.arguments),
            builder: (context,snapshot){
              APIResponse<List<MathSolveBook>> apiResponse = snapshot.data;

              if(!snapshot.hasError && apiResponse != null) {
                books = apiResponse.data;

                if (books != null){

                  List<Widget> bookWidgets = [];

                  for(int i =0;i<books.length;i++){
                    bookWidgets.add(MathSolveBookWidget(themeProvider: themeProvider, index: i, mathSolveBook: books[i],subject: widget.arguments.subject,));
                  }

                  return SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.only(left: 0,right: 0,bottom: 30),
                      child: Column(
                        children: bookWidgets,
                      ),
                    ),
                  );

                }else{
                  return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvg.getPath("empty"),width: SizeConfig.screenWidth*.5,),
                          SizedBox(height: 10,),
                          Text("",style: TextStyle(fontSize: 16),),
                          SizedBox(height: 150,),
                        ],
                      )
                  );
                }

              }else{
                return Center(child: SpinKitCircle(color: themeProvider.themeColor().defaultColor,));
              }
            },
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

}



