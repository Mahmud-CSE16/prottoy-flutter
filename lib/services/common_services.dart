import 'package:firebase_database/firebase_database.dart';
import 'package:prottoy/models/app_settings.dart';
import 'package:prottoy/models/carousel_image.dart';
import 'package:prottoy/models/models.dart';
import 'package:prottoy/singleton/singletons.dart';

class CommonServices {

  //get Carousel Images
  static Stream<APIResponse<List<CarouselImage>>> getCarouselImages() {
    DatabaseReference carouselSliderRef = FirebaseInstance().databaseRef.child("carouselSlider");

      return carouselSliderRef.onValue.map((DatabaseEvent event) {
        List<CarouselImage> carouselImages = [];

        //print(event.snapshot.value);
        Map<String, dynamic> values =  new Map<String, dynamic>.from(event.snapshot.value);


       values.forEach((key, value) {
         CarouselImage carouselImage = CarouselImage.fromJson(new Map<String, dynamic>.from(value));

         //print(value);

         carouselImages.add(carouselImage);
       });

      return APIResponse<List<CarouselImage>>(data: carouselImages);

    }).handleError((handleError){
      print("Error $handleError");
      return APIResponse<List<CarouselImage>>(error: true, errorMessage: "An Error Occurred");
    });
  }


  //get App Settings
  static Stream<APIResponse<AppSettings>> getAppSettings() {
    DatabaseReference carouselSliderRef = FirebaseInstance().databaseRef.child("appSettings");

    return carouselSliderRef.onValue.map((DatabaseEvent event) {

      Map<String, dynamic> value =  new Map<String, dynamic>.from(event.snapshot.value);

      AppSettings appSettings = AppSettings.fromJson(value);

      return APIResponse<AppSettings>(data: appSettings);

    }).handleError((handleError){
      print("Error $handleError");
      return APIResponse<AppSettings>(error: true, errorMessage: "An Error Occurred");
    });
  }
}