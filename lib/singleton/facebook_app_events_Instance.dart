import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:prottoy/singleton/singletons.dart';

class FacebookAppEventsInstance{

  FacebookAppEvents facebookAppEvents;

  String applicationID;
  //singleton
  static final _facebookAppEventsInstance = FacebookAppEventsInstance._internal();
  factory FacebookAppEventsInstance(){
    return _facebookAppEventsInstance;
  }
  FacebookAppEventsInstance._internal(){
    facebookAppEvents = FacebookAppEvents();
    //setupEvents();
  }

  void setupEvents() async{
    await facebookAppEvents.setAdvertiserTracking(enabled: true);
    await facebookAppEvents.setAutoLogAppEventsEnabled(true);
    await facebookAppEvents.getAnonymousId().then((anonymousID) {
      print(anonymousID);
    });
    applicationID = await facebookAppEvents.getApplicationId();
  }

  Future<void> logAppOpen() async{

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String deviceName;
    if(Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
      print('Running on $deviceName'); // e.g. "Moto G (4)"
    }else{
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      print('Running on ${iosInfo.utsname.machine}');
    }

    await facebookAppEvents.setUserID(CurrentUserProvider().getUser().uid);
    await facebookAppEvents.logEvent(name:"APP_OPEN",parameters:{
        "uid": CurrentUserProvider().getUser().uid,
        "email": CurrentUserProvider().getUser().email,
        "phone": CurrentUserProvider().getUser().phone,
        "name": CurrentUserProvider().getUser().name,
        "deviceName": deviceName,
        "district": CurrentUserProvider().getUser().district,
        "country": "Bangladesh"});
  }


  Future<void> logAppRegister() async{

    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    String deviceName;
    if(Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = androidInfo.model;
      print('Running on $deviceName'); // e.g. "Moto G (4)"
    }else{
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.utsname.machine;
      print('Running on ${iosInfo.utsname.machine}');
    }

    await facebookAppEvents.setUserID(CurrentUserProvider().getUser().uid);
    await facebookAppEvents.logEvent(name:"APP_REGISTER",parameters:{
      "uid": CurrentUserProvider().getUser().uid,
      "email": CurrentUserProvider().getUser().email,
      "phone": CurrentUserProvider().getUser().phone,
      "name": CurrentUserProvider().getUser().name,
      "deviceName": deviceName,
      "district": CurrentUserProvider().getUser().district,
      "country": "Bangladesh"});
  }

  // Future<void> logUserUpdateProfile() async{
  //   List<String> name = Helper.getFirstLastNameFromName(UserRepository.currentUser.value.name);
  //   facebookAppEvents.updateUserProperties(applicationId: applicationID, parameters: {
  //     'email': UserRepository.currentUser.value.email,
  //     'phone': UserRepository.currentUser.value.phone,
  //     'firstName': name.elementAt(0),
  //     'lastName': name.elementAt(1),
  //   });
  //   print("$analyticsName User profile update event logged.");
  // }

  // Future<void> logUserUpdateLocation(Address address) async{
  //
  //   var addressMap = new Map<String, dynamic>();
  //   addressMap['street_address'] = address.streetAddress;
  //   addressMap['zip'] = address.postalCode;
  //   addressMap['city'] = address.city;
  //   addressMap['state'] = address.province;
  //   facebookAppEvents.updateUserProperties(applicationId: applicationID, parameters: addressMap);
  //   addressMap['id'] = address.id;
  //   addressMap['userId'] = UserRepository.currentUser.value.id;
  //   addressMap['additional_information'] = address.additionalInformation;
  //   addressMap['delivery_instruction'] = address.deliveryInstruction;
  //   facebookAppEvents.logEvent(name: EVENT_NAME_DELIVERY_ADDRESS,parameters: addressMap);
  //   print("$analyticsName User address update event logged.");
  // }

  Future<void> logUserLogout() async{
    await facebookAppEvents.clearUserID();
    await facebookAppEvents.clearUserData();
    print("Logged out, User data cleared.");
  }
  Future<void> logUserRegistration(String registrationMethod) async{
    facebookAppEvents.logCompletedRegistration(registrationMethod: registrationMethod);
  }

  // Future<void> logProductViewed(Product product) async {
  //   facebookAppEvents.logViewContent(type: product.category.name,
  //       id: product.productCode,
  //       currency: "CAD",
  //       price: product.hasDiscount()?product.userDiscountPrice:product.userPrice,
  //       content: {
  //     EVENT_PARAM_DESCRIPTION: product.name
  //       });
  //   print("$analyticsName ${product.name} view event logged.");
  // }
  // Future<void> logProductAddToWishList(Product product) async {
  //   facebookAppEvents.logAddToWishlist(
  //       id: product.productCode,
  //       type: product.category.name,
  //       currency: "CAD",
  //       price: product.hasDiscount()?product.userDiscountPrice:product.userPrice,
  //       content: {
  //         EVENT_PARAM_DESCRIPTION: product.name
  //       });
  //   print("$analyticsName ${product.name} add to wish list event logged.");
  // }
  //
  // Future<void> logProductAddToCart(Cart cart) async {
  //   facebookAppEvents.logAddToCart(
  //       id: cart.product.productCode,
  //       type: cart.product.category.name,
  //       currency: "CAD",
  //       price: cart.product.hasDiscount()?cart.product.userDiscountPrice:cart.product.userPrice,
  //       content: {
  //         EVENT_PARAM_DESCRIPTION: cart.product.name,
  //         FacebookAppEvents.paramNameNumItems: cart.quantity.toInt().toString()
  //       });
  //   print("$analyticsName ${cart.product.name} add to cart event logged.");
  // }
  //
  // Future<void> logInitiatedCheckout(double price, int numberOfItems, bool hasPaymentInfo) async {
  //   facebookAppEvents.logInitiatedCheckout(totalPrice: price,
  //     currency: "CAD",
  //     contentId: UserRepository.currentUser.value.id,
  //     numItems: numberOfItems,
  //     contentType: numberOfItems>1?"product_group":"product",
  //     paymentInfoAvailable: hasPaymentInfo,
  //   );
  //   print("$analyticsName checkout method initiate event logged.");
  // }
  //
  // Future<void> logAddedPaymentInfo(CustomerCard customerCard) async {
  //   var customerCardMap = customerCard.toJson();
  //   customerCardMap['userId'] = UserRepository.currentUser.value.id;
  //   customerCardMap[EVENT_PARAM_SUCCESS] = customerCard != null? FacebookAppEvents.paramValueYes:FacebookAppEvents.paramValueNo;
  //   facebookAppEvents.logEvent(name: EVENT_NAME_ADDED_PAYMENT_INFO,
  //       parameters: customerCardMap);
  //   print("$analyticsName add payment method event logged.");
  // }
  //
  // Future<void> logPurchased(Order order) async {
  //   facebookAppEvents.logPurchase(amount: Helper.getTotalOrdersPrice(order),
  //     currency: "CAD",
  //     parameters: {
  //       'userId': UserRepository.currentUser.value.id,
  //       "user": UserRepository.currentUser.value.name ?? "no_name",
  //       FacebookAppEvents.paramNameContentId: order.id,
  //       FacebookAppEvents.paramNameNumItems: Helper.calculateNumberOfItem(order),
  //       FacebookAppEvents.paramNameContent: "\$${order.payment.price.toStringAsFixed(2)} " + order.payment.description,
  //       FacebookAppEvents.paramNameContentType: order.payment.method
  //     },
  //   );
  //   print("$analyticsName order placed event logged.");
  // }
  //
  // Future<void> logCouponCode(String couponCode, bool isSuccess) async {
  //   facebookAppEvents.logEvent(name: EVENT_NAME_COUPON_CODE, parameters: {
  //     'userId': UserRepository.currentUser.value.id,
  //     FacebookAppEvents.paramNameContent: couponCode,
  //     EVENT_PARAM_SUCCESS: isSuccess? FacebookAppEvents.paramValueYes:FacebookAppEvents.paramValueNo
  //   });
  //   print("$analyticsName $couponCode coupon event logged.");
  // }
  //
  // Future<void> logProductSearched(String keyword, bool isSuccess) async {
  //   facebookAppEvents.logEvent(name: EVENT_NAME_SEARCHED, parameters: {
  //     EVENT_PARAM_SEARCH_STRING: keyword,
  //     EVENT_PARAM_SUCCESS: isSuccess? FacebookAppEvents.paramValueYes:FacebookAppEvents.paramValueNo
  //   });
  //   print("$analyticsName $keyword search keyword event logged.");
  // }
  //
  // Future<void> logNotificationClicked(Map<String, dynamic> payload) async{
  //   facebookAppEvents.logPushNotificationOpen(payload: payload);
  //   print("$analyticsName Notification clicked event logged.");
  // }
}