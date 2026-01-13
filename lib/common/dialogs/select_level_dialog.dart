import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/constants.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/common_provider.dart';
import 'package:provider/provider.dart';

class SelectLevelDialog{
  BuildContext context;
  SelectLevelDialog({@required this.context});

  ThemeProvider themeProvider;
  CommonProvider commonProvider;

  //showDeleteDialog
  Future<dynamic> showDialog({String title}) {

    themeProvider = Provider.of<ThemeProvider>(context,listen: false);
    commonProvider = Provider.of<CommonProvider>(context,listen: false);

    return showModal(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: themeProvider.themeColor().backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if(title!=null)Column(
                children: [
                  Text(title,textAlign: TextAlign.center,style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 18,fontWeight: FontWeight.w600),),
                  Divider(color: themeProvider.themeColor().defaultColor,height: 20,),
                  Column(
                    children: getActiveLevels().map((level) => Container(
                      margin: EdgeInsets.symmetric(vertical: 3),
                      height: 35,
                      child: DefaultButton(onPressed: () async {

                        try{
                          final settings = await Hive.openBox('settings');
                          settings.put('selectedLevel', level);
                        }catch(e){
                          print(e.message);
                        }

                        commonProvider.setSelectedLevel(level);
                        Navigator.pop(context);
                      }, buttonText: level),
                    ),).toList()
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}