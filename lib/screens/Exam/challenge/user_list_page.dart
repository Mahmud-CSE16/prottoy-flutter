import 'package:flutter/material.dart';
import 'package:prottoy/common/colors.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/images.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class UserListPage extends StatefulWidget {
  static const String routeName = "user_list_page";

  @override
  _UserListPageState createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {

  ThemeProvider themeProvider;

  String userName = "";


  @override
  Widget build(BuildContext context) {
    //init theme provider
    themeProvider = Provider.of<ThemeProvider>(context);


    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 110,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("Exam"),height: 110, fit: BoxFit.fitHeight,),
                  ),
                  Positioned(
                    top: 35,
                    left: 15,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LeftArrowWidget(
                          gradient: AppGradient.getColorGradient("exam"),
                          onTap: (){
                            Navigator.of(context).pop();
                          },
                        ),
                        SizedBox(height: 15,),
                        Text("Choose Friend", style: TextStyle(color: themeProvider.themeColor().textColor, fontSize: 19, fontWeight: FontWeight.w600),)
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
              child: TextFormField(
                maxLines: 1,
                style: TextStyle(fontWeight: FontWeight.w500,color: themeProvider.themeColor().textColor),
                onChanged: (value){
                  setState(() {
                    userName = value;
                  });
                },
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(top: 10,bottom: 10,left: 12,right: 12),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  prefixIcon: Icon(Icons.search,color: themeProvider.themeColor().defaultColor,),
                  //suffixIcon: suffixIcon,
                  //fillColor: Colors.black,
                  //focusColor: Colors.black,
                  //labelText: labelAndHintText,
                  hintText: "Search by name",
                  //labelStyle: TextStyle(color: Colors.black)
                ),
              ),
            ),

            Expanded(
              child: StreamBuilder(
                stream: UserServices.getUsers(userName),
                builder: (context,snapshot){
                  if(snapshot.data == null){
                    return Text("Error");
                  }
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: snapshot.data.data.length,
                    itemBuilder: (context,index){
                      return UserListItemWidget(
                        themeProvider: themeProvider,
                        user: snapshot.data.data[index],
                        onTap: (){
                          if(snapshot.data.data[index].uid != CurrentUserProvider().getUser().uid)
                                                                        Navigator.pop(context,snapshot.data.data[index]);
                        }
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}