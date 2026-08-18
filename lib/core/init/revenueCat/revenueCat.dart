import 'dart:io' show Platform;
import 'package:flutter/services.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:purchases_flutter/purchases_flutter.dart';


class RevenueCatHelper {

  static final RevenueCatHelper _instance = RevenueCatHelper._internal();
  static RevenueCatHelper get instance => _instance;
  RevenueCatHelper._internal();
  Offerings? offerings;
  CustomerInfo? customerInfo;
  CustomerInfo? purchaserInfo;


  Future<void> initPlatformState() async {
    await Purchases.setDebugLogsEnabled(true);
    PurchasesConfiguration configuration;

    if (Platform.isAndroid) {
      configuration = PurchasesConfiguration("goog_yRGMPqevHFuWIHViPLUiMVVmmIM");
      Purchases.logIn(appUserID)
    } else {
      configuration = PurchasesConfiguration("appl_hbEwNgXkOsMFtviBtGHBqcSFhiy");
    }

    await Purchases.configure(configuration);
    await getCustomerInfo();
    await isSubscribed();
  }

  Future<Offerings?> getOffering() async {
    try {
      offerings = await Purchases.getOfferings();
      if (offerings?.current != null) {
       // log(offerings!.current!.toString());
      }
      return offerings;
    } on PlatformException catch (e) {
      // optional error handling
      print("Error Offerings $e");
    }
  }

  Future<bool?> makeAPurchase(Package package) async {
    try {
       purchaserInfo = await Purchases.purchasePackage(package);
      if (purchaserInfo?.entitlements.all["Premium"]?.isActive == true) {
        print("Abonelik Aktif edildi");
        SettingsService.instance.updateSubscription(true);
        return true;
      }else
        {
          print("Abonelik Aktif Edilmedi");
        }

    } on PlatformException catch (e) {
      var errorCode = PurchasesErrorHelper.getErrorCode(e);
      if (errorCode != PurchasesErrorCode.purchaseCancelledError) {
        print("error $e");
      }

    }


  }

  Future<void> getCustomerInfo() async {
    try {
      customerInfo = await Purchases.getCustomerInfo();
      // access latest customerInfo
    } on PlatformException catch (e) {
      // Error fetching customer info
    }
  }

  Future<bool> restorePurchase() async {
    try {
      customerInfo = await Purchases.restorePurchases();
      bool value = await isSubscribed();
      return value;
    } on PlatformException catch (e) {
      // Error restoring purchases
    }
    return false;
  }




  Future<bool> isSubscribed() async {
    if (customerInfo?.entitlements.active.isNotEmpty == true) {
      print("Abone");
      SettingsService.instance.updateSubscription(true);
      return true;
    }
    print("Abone Değil");
    SettingsService.instance.updateSubscription(false);
    return false;
  }

  Future<bool> isSubscribedMonthly() async {
    if (customerInfo?.entitlements.active.isNotEmpty == true)
    {
      if(customerInfo?.activeSubscriptions.first == "match.monthly" || customerInfo?.activeSubscriptions.first == "premium:monthly")
        {
          return false;
        }
      else
        return true;
    }
    else
      return false;
  }

}
