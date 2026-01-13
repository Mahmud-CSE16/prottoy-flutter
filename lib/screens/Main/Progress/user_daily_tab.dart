import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:prottoy/common/components/daily_widget.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/models/user_daily.dart';
import 'package:prottoy/services/daily_services.dart';
import 'package:provider/provider.dart';

class UserDailyTab extends StatefulWidget {
  @override
  _UserDailyTabState createState() => _UserDailyTabState();
}

class _UserDailyTabState extends State<UserDailyTab> with AutomaticKeepAliveClientMixin {
  ThemeProvider themeProvider;

  int limit = 10;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);

    return StreamBuilder(
      stream: DailyServices.getUserDailies(limit),
      builder: (context,snapshot){

        APIResponse<List<UserDaily>> apiResponse = snapshot.data;

        if(!snapshot.hasError && apiResponse != null) {
          List<UserDaily> userDailies = apiResponse.data;

          if(userDailies!=null){

            return ListView.builder(
              padding: EdgeInsets.only(top: 5,bottom: 80,left: 15,right: 15),
              itemCount: userDailies.length,
              itemBuilder: (context,index){

                WidgetsBinding.instance.addPostFrameCallback((_){

                  if(limit<=userDailies.length && index==(limit-1)){
                    if(mounted){
                      setState(() {
                        limit+=10;
                      });
                    }
                  }

                });

                return DailyWidget(themeProvider: themeProvider,userDaily: userDailies[index],);
              },
            );

          }else{
            return SizedBox();
          }

        }else{
          return SpinKitCircle(color: themeProvider.themeColor().defaultColor,);
        }
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}

