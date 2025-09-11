import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @shorts.
  ///
  /// In en, this message translates to:
  /// **'Shorts'**
  String get shorts;

  /// No description provided for @reward.
  ///
  /// In en, this message translates to:
  /// **'Reward'**
  String get reward;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @user_agreement.
  ///
  /// In en, this message translates to:
  /// **'User Agreement'**
  String get user_agreement;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @user_agreement_tip1.
  ///
  /// In en, this message translates to:
  /// **'If you continue, we will assume you have read and agreed to the User Agreement and Privacy Policy'**
  String get user_agreement_tip1;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @unlock_episode.
  ///
  /// In en, this message translates to:
  /// **'Unlock Episode'**
  String get unlock_episode;

  /// No description provided for @watch_history.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get watch_history;

  /// No description provided for @my_list.
  ///
  /// In en, this message translates to:
  /// **'My List'**
  String get my_list;

  /// No description provided for @ep_unlock_history.
  ///
  /// In en, this message translates to:
  /// **'EP Unlock History'**
  String get ep_unlock_history;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @inbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inbox;

  /// No description provided for @version_info.
  ///
  /// In en, this message translates to:
  /// **'Version Info'**
  String get version_info;

  /// No description provided for @top_up.
  ///
  /// In en, this message translates to:
  /// **'TOP UP'**
  String get top_up;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// No description provided for @my_account.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get my_account;

  /// No description provided for @unlock_all_series.
  ///
  /// In en, this message translates to:
  /// **'Unlock All Series'**
  String get unlock_all_series;

  /// No description provided for @find_your_perfect_plan.
  ///
  /// In en, this message translates to:
  /// **'Find Your Perfect Plan'**
  String get find_your_perfect_plan;

  /// No description provided for @auto_renew_cancel_anytime.
  ///
  /// In en, this message translates to:
  /// **'Auto renew. Cancel anytime'**
  String get auto_renew_cancel_anytime;

  /// No description provided for @remark_general.
  ///
  /// In en, this message translates to:
  /// **'這是註解: 通用套餐相關'**
  String get remark_general;

  /// No description provided for @remark_home.
  ///
  /// In en, this message translates to:
  /// **'這是註解: 以下為首頁相關'**
  String get remark_home;

  /// No description provided for @package_tip1.
  ///
  /// In en, this message translates to:
  /// **'To secure your digital assets on Dashflix, we advise purchasing coins while logged in with your FB or Google account.'**
  String get package_tip1;

  /// No description provided for @package_tip2.
  ///
  /// In en, this message translates to:
  /// **'After successful subscription, you can watch all episodes for free during the subscription period.'**
  String get package_tip2;

  /// No description provided for @package_tip3.
  ///
  /// In en, this message translates to:
  /// **'During the subscription period, you will have unlimited access to all the series on Dashflix.'**
  String get package_tip3;

  /// No description provided for @package_tip4.
  ///
  /// In en, this message translates to:
  /// **'The subscription fee will be automatically deducted from the selected payment channel at the beginning of each subscription period, Your subscription will automatically renew for the same plan at the same priceuntil you cancel it in the Apple store.'**
  String get package_tip4;

  /// No description provided for @package_tip5.
  ///
  /// In en, this message translates to:
  /// **'If you need to cancel your subscription, please go to[Apple store]/[Account]/[Payment &Subscription]/[Subscription] to cancel your subscription at least 24 hours before the end of the current subscription period.'**
  String get package_tip5;

  /// No description provided for @package_tip6.
  ///
  /// In en, this message translates to:
  /// **'If you have any other questions, please go to[Profile]/[Feedback] to get relevant help'**
  String get package_tip6;

  /// No description provided for @select_all.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get select_all;

  /// No description provided for @minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'minutes ago'**
  String get minutes_ago;

  /// No description provided for @hours_ago.
  ///
  /// In en, this message translates to:
  /// **'hours ago'**
  String get hours_ago;

  /// No description provided for @days_ago.
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get days_ago;

  /// No description provided for @continue_watching.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continue_watching;

  /// No description provided for @latest_series.
  ///
  /// In en, this message translates to:
  /// **'Latest Series'**
  String get latest_series;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @all_rights_reserved.
  ///
  /// In en, this message translates to:
  /// **'all rights reserved'**
  String get all_rights_reserved;

  /// No description provided for @update_tip1.
  ///
  /// In en, this message translates to:
  /// **'Your Dashflix is the latest version'**
  String get update_tip1;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
