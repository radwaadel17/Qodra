// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(date) => "Oil change due in ${date}";

  static String m1(seconds) => "Press resend code after ${seconds} seconds";

  static String m2(num) => "Number of visits ${num}";

  static String m3(num) => "Visit Number ${num}";

  static String m4(name) => "Welcome ${name}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "AppBarLogin": MessageLookupByLibrary.simpleMessage("Login"),
    "CarDetailsScreenTitle": MessageLookupByLibrary.simpleMessage(
      "Car Details",
    ),
    "EGP": MessageLookupByLibrary.simpleMessage(" EGP"),
    "LatestServices": MessageLookupByLibrary.simpleMessage("Latest Services"),
    "NotificationSettings": MessageLookupByLibrary.simpleMessage(
      "Notification Settings",
    ),
    "Password": MessageLookupByLibrary.simpleMessage("Password"),
    "ServiceHistory": MessageLookupByLibrary.simpleMessage("Service History"),
    "ViewAll": MessageLookupByLibrary.simpleMessage("View All"),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "alerts": MessageLookupByLibrary.simpleMessage("Alerts"),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "app_notifications": MessageLookupByLibrary.simpleMessage(
      "App Notifications",
    ),
    "atLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters",
    ),
    "atLeastOneNumber": MessageLookupByLibrary.simpleMessage(
      "At least one number",
    ),
    "atLeastOneSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "At least one special character",
    ),
    "atLeastOneUppercase": MessageLookupByLibrary.simpleMessage(
      "At least one uppercase letter",
    ),
    "availableServices": MessageLookupByLibrary.simpleMessage(
      "Available Services",
    ),
    "call": MessageLookupByLibrary.simpleMessage("Call"),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "closedNow": MessageLookupByLibrary.simpleMessage("Closed Now"),
    "confirm": MessageLookupByLibrary.simpleMessage(
      "Confirm verification code",
    ),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("Confirm Password"),
    "currentKilometers": MessageLookupByLibrary.simpleMessage(
      "Current Kilometers",
    ),
    "details": MessageLookupByLibrary.simpleMessage("Details"),
    "enterCode": MessageLookupByLibrary.simpleMessage("Enter Code"),
    "enterPhoneToSendCode": MessageLookupByLibrary.simpleMessage(
      "Enter your phone number to send a verification code",
    ),
    "enterVerificationCode": MessageLookupByLibrary.simpleMessage(
      "Enter the verification code",
    ),
    "forgetPassword": MessageLookupByLibrary.simpleMessage(
      "Forgot your password?",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "kilometersCount": MessageLookupByLibrary.simpleMessage("Kilometers Count"),
    "lastOilChange": MessageLookupByLibrary.simpleMessage("Last Oil Change"),
    "levelBronze": MessageLookupByLibrary.simpleMessage("Bronze"),
    "levelCopper": MessageLookupByLibrary.simpleMessage("Copper"),
    "levelGold": MessageLookupByLibrary.simpleMessage("Gold"),
    "levelNormal": MessageLookupByLibrary.simpleMessage("Normal Level"),
    "levelSilver": MessageLookupByLibrary.simpleMessage("Silver"),
    "loginButton": MessageLookupByLibrary.simpleMessage("Login"),
    "maintenance_reminder_desc": MessageLookupByLibrary.simpleMessage(
      "Notifications reminding you of oil change appointments",
    ),
    "model": MessageLookupByLibrary.simpleMessage("Model"),
    "news": MessageLookupByLibrary.simpleMessage("News"),
    "news_desc": MessageLookupByLibrary.simpleMessage("Receive daily news"),
    "nextChangeAfter": MessageLookupByLibrary.simpleMessage(
      "Next Change After",
    ),
    "noAccountAction": MessageLookupByLibrary.simpleMessage(
      "Contact the workshop to register you in the system",
    ),
    "noAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Don’t have an account? ",
    ),
    "notification_sound": MessageLookupByLibrary.simpleMessage(
      "Maintenance Reminders",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "offers": MessageLookupByLibrary.simpleMessage("Offers"),
    "oilReminderDate": m0,
    "oilStatus": MessageLookupByLibrary.simpleMessage("Oil Status"),
    "oilType": MessageLookupByLibrary.simpleMessage("Oil Type"),
    "openNow": MessageLookupByLibrary.simpleMessage("Open Now"),
    "passwordRules": MessageLookupByLibrary.simpleMessage("Password Rules"),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "plateNumber": MessageLookupByLibrary.simpleMessage("Plate Number"),
    "reenterCode": MessageLookupByLibrary.simpleMessage("Re-Send Code"),
    "requiredField": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "resendCodeAfter40Seconds": m1,
    "resetPassword": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "sendCode": MessageLookupByLibrary.simpleMessage("Send Code"),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "smartAssistant": MessageLookupByLibrary.simpleMessage("Smart Assistant"),
    "special_offers": MessageLookupByLibrary.simpleMessage(
      "Special Offers & Discounts",
    ),
    "special_offers_desc": MessageLookupByLibrary.simpleMessage(
      "Notifications about special offers",
    ),
    "tips": MessageLookupByLibrary.simpleMessage("Tips"),
    "usedOil": MessageLookupByLibrary.simpleMessage("Used Oil"),
    "viewMaintenanceHistory": MessageLookupByLibrary.simpleMessage(
      "عرض سجل الصيانة",
    ),
    "visitCount": m2,
    "visitNumber": m3,
    "waitUntilTimerEnds": MessageLookupByLibrary.simpleMessage(
      "Please wait until the timer ends",
    ),
    "welcomeHomeAppBar": m4,
    "whatsapp": MessageLookupByLibrary.simpleMessage("WhatsApp"),
    "workingHours": MessageLookupByLibrary.simpleMessage("Working Hours"),
    "workshopDetails": MessageLookupByLibrary.simpleMessage("Workshop Details"),
  };
}
