import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:prottoy/common/commons.dart';
import 'package:prottoy/common/components/components.dart';
import 'package:prottoy/common/providers/providers.dart';
import 'package:prottoy/singleton/singletons.dart';
import 'package:prottoy/services/services.dart';
import 'package:provider/provider.dart';

class EditProfilePage extends StatefulWidget {
  static const String routeName = "edit_profile_page";
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {

  ThemeProvider themeProvider;
  final _formKey = GlobalKey<FormState>();
  bool isUpdating = false;

  TextEditingController nameController = TextEditingController(text: CurrentUserProvider().getUser().name);
  TextEditingController birthDateController = TextEditingController(text: CurrentUserProvider().getUser().birthDate != null? DateFormat("dd MMM, yyyy").format(CurrentUserProvider().getUser().birthDate):null);
  TextEditingController addressController = TextEditingController(text: CurrentUserProvider().getUser().address);
  TextEditingController quoteController = TextEditingController(text: CurrentUserProvider().getUser().quote);

  TextEditingController schoolController = TextEditingController(text: CurrentUserProvider().getUser().institutes != null? CurrentUserProvider().getUser().institutes["School"]:null);
  TextEditingController collegeController = TextEditingController(text: CurrentUserProvider().getUser().institutes != null? CurrentUserProvider().getUser().institutes["College"]:null);
  TextEditingController varsityController = TextEditingController(text: CurrentUserProvider().getUser().institutes != null? CurrentUserProvider().getUser().institutes["Varsity"]:null);

  String selectedLevel=CurrentUserProvider().getUser().level;
  String selectedDistrict = CurrentUserProvider().getUser().district;
  String selectedGender = CurrentUserProvider().getUser().gender;
  DateTime birthDate = CurrentUserProvider().getUser().birthDate;

  @override
  Widget build(BuildContext context) {

    themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 110,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Image.asset(ScreenTopRightBG.getPath("editProfile"),height: 110, fit: BoxFit.fitHeight,),
                  ),
                  Positioned(
                    top: 35,
                    left: 15,
                    child: LeftArrowWidget(
                      gradient: AppGradient.getColorGradient("default"),
                      onTap: (){
                        Navigator.of(context).pop();
                      },
                    ),
                  )
                ],
              ),
            ),
            SvgPicture.asset(AppSvg.getPath("logo"),height: 60,),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Update Profile",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20),),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: nameController,
                      validator: (value){
                        if(value.isEmpty){
                          return "Name field can't be empty";
                        }
                        return null;
                      },
                      themeProvider: themeProvider,
                      labelAndHintText: 'Name',
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("user")),
                      ),
                      onChanged: (value){},
                    ),
                    SizedBox(height: 10,),
                    CustomDropDownFromField(
                      themeProvider: themeProvider,
                      validator: (value){
                        if(value == null){
                          return "Please select your level";
                        }
                        return null;
                      },
                      items: getLevels().map((String level) {
                          return new DropdownMenuItem(
                              value: level,
                              child: Text(level, style: TextStyle(fontSize: 15.0),)
                          );
                        }).toList(),
                      prefixIcon : Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("level")),
                      ),
                      labelAndHintText: "Level",
                      selectedValue: selectedLevel,
                      onChanged: (value){
                        setState(() {
                          FocusScope.of(context).requestFocus(FocusNode());
                            selectedLevel = value;
                        });
                      },),
                    SizedBox(height: 10,),
                    CustomDropDownFromField(
                      themeProvider: themeProvider,
                      validator: (value){
                        if(value == null){
                          return "Please select district";
                        }
                        return null;
                      },
                      items: getDistrict().map((String district) {
                        return new DropdownMenuItem(
                            value: district,
                            child: Text(district, style: TextStyle(fontSize: 15.0),)
                        );
                      }).toList(),
                      prefixIcon : Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("district")),
                      ),
                      labelAndHintText: "District",
                      selectedValue: selectedDistrict,
                      onChanged: (value){
                        setState(() {
                          FocusScope.of(context).requestFocus(FocusNode());
                          selectedDistrict = value;
                        });
                      },),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: addressController,
                      themeProvider: themeProvider,
                      validator: (value){
                        // if(value.isEmpty){
                        //   return "Address field can't be empty";
                        // }
                        return null;
                      },
                      labelAndHintText: 'Address',
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("location")),
                      ),
                      onChanged: (value){}
                    ),
                    SizedBox(height: 10,),
                    CustomDropDownFromField(
                      themeProvider: themeProvider,
                      validator: (value){
                        if(value == null){
                          return "Please select gender";
                        }
                        return null;
                      },
                      items: ["Male","Female","Other"].map((String district) {
                        return new DropdownMenuItem(
                            value: district,
                            child: Text(district, style: TextStyle(fontSize: 15.0),)
                        );
                      }).toList(),
                      prefixIcon : Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("gender")),
                      ),
                      labelAndHintText: "Gender",
                      selectedValue: selectedGender,
                      onChanged: (value){
                        setState(() {
                          FocusScope.of(context).requestFocus(FocusNode());
                          selectedGender = value;
                        });
                      },),
                    SizedBox(height: 10,),
                    InkWell(
                      onTap: () async{
                       birthDate = await showDatePicker(
                          initialEntryMode: DatePickerEntryMode.calendar,
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateFormat("dd-MM-yyyy").parse("01-01-1971"),
                          lastDate: DateTime.now(),
                          currentDate: birthDate == null? DateTime.now() : birthDate,
                          builder: (BuildContext context, Widget child) {
                            return Theme(
                              data: ThemeData.light().copyWith(
                                colorScheme: ColorScheme.light(primary: AppColor.defaultColor),
                                buttonTheme: ButtonThemeData(
                                    textTheme: ButtonTextTheme.primary
                                ),
                              ),
                              child: child,
                            );
                           },
                        );
                       if(birthDate!=null) birthDateController.text = DateFormat("dd MMM, yyyy").format(birthDate);
                      },
                      child: CustomTextFormField(
                        controller: birthDateController,
                        themeProvider: themeProvider,
                        enabled: false,
                        validator: (value){
                          // if(value.isEmpty){
                          //   return "Birth Date field can't be empty";
                          // }
                          return null;
                        },
                        labelAndHintText: 'Date of Birth',
                        keyboardType:TextInputType.name,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(13.0),
                          child: SvgPicture.asset(AppSvg.getPath("cake")),
                        ),
                        onChanged: (value){}
                      ),
                    ),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: quoteController,
                      themeProvider: themeProvider,
                      labelAndHintText: 'Quote',
                      validator: (value){
                        // if(value.isEmpty){
                        //   return "Quote field can't be empty";
                        // }
                        return null;
                      },
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("quote")),
                      ),
                      onChanged: (value){}
                    ),
                    SizedBox(height: 20,),
                    Text("Institutes",style: TextStyle(color: themeProvider.themeColor().textColor,fontSize: 20),),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: schoolController,
                      themeProvider: themeProvider,
                      validator: null,
                      labelAndHintText: 'School',
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("institute")),
                      ),
                      onChanged: (value){},
                    ),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: collegeController,
                      themeProvider: themeProvider,
                      labelAndHintText: 'College',
                      validator: null,
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("institute")),
                      ),
                      onChanged: (value){},
                    ),
                    SizedBox(height: 10,),
                    CustomTextFormField(
                      controller: varsityController,
                      themeProvider: themeProvider,
                      labelAndHintText: 'Varsity',
                      validator: null,
                      keyboardType:TextInputType.name,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: SvgPicture.asset(AppSvg.getPath("institute")),
                      ),
                      onChanged: (value){},
                    ),

                    SizedBox(height: 25,),
                    !isUpdating? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          child: DefaultButton(
                            onPressed: () async{
                              if(_formKey.currentState.validate()){
                                setState(() {
                                  isUpdating = true;
                                });
                                CurrentUserProvider().getUser().name = nameController.text;
                                CurrentUserProvider().getUser().nameUppercase = nameController.text.toUpperCase();
                                CurrentUserProvider().getUser().level = selectedLevel;
                                CurrentUserProvider().getUser().district =  selectedDistrict;
                                CurrentUserProvider().getUser().address =  addressController.text;
                                CurrentUserProvider().getUser().gender =  selectedGender;
                                CurrentUserProvider().getUser().birthDate = birthDate;
                                CurrentUserProvider().getUser().quote = quoteController.text;

                                //institutes
                                Map<String,String> institutes = {
                                  "School": schoolController.text,
                                  "College": collegeController.text,
                                  "Varsity":varsityController.text,
                                };

                                CurrentUserProvider().getUser().institutes = institutes;

                                await UserServices.updateUser(CurrentUserProvider().getUser());
                                setState(() {
                                  isUpdating = false;
                                });
                                Fluttertoast.showToast(msg: "Profile Saved");
                                Navigator.of(context).pop();
                              }
                            },
                            buttonText: "Update"
                          ),
                        )
                      ],
                    ):SpinKitCircle(
                      color: themeProvider.themeColor().defaultColor,
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 75,),
          ],
        ),
      ),
    );
  }
}
