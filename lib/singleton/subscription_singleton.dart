//Current User
import 'package:flutter/material.dart';
import 'package:prottoy/models/subscription_plan.dart';
import 'package:prottoy/models/user_subscription.dart';


class SubscriptionProvider extends ChangeNotifier{
  UserSubscription userSubscription;

  void setUserSubscription(UserSubscription userSubscription){
    this.userSubscription = userSubscription;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  UserSubscription getUserSubscription(){
    return userSubscription??UserSubscription(isFreeSubscriptionUsed: false);
  }

  //singleton
  static final _currentBalance = SubscriptionProvider._internal();
  factory SubscriptionProvider(){
    return _currentBalance;
  }
  SubscriptionProvider._internal();
}


class SubscriptionPlanProvider extends ChangeNotifier{
  SubscriptionPlan subscriptionPlan;

  void setSubscriptionPlan(SubscriptionPlan subscriptionPlan){
    this.subscriptionPlan = subscriptionPlan;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      notifyListeners();
    });
  }

  SubscriptionPlan getSubscriptionPlan(){
    return subscriptionPlan??SubscriptionPlan();
  }

  //singleton
  static final _currentBalance = SubscriptionPlanProvider._internal();
  factory SubscriptionPlanProvider(){
    return _currentBalance;
  }
  SubscriptionPlanProvider._internal();
}