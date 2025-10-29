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

  /// No description provided for @sign_out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get sign_out;

  /// No description provided for @my_account.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get my_account;

  /// No description provided for @select_all.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get select_all;

  /// No description provided for @minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'{value} minutes ago'**
  String minutes_ago(int value);

  /// No description provided for @hours_ago.
  ///
  /// In en, this message translates to:
  /// **'{value} hours ago'**
  String hours_ago(int value);

  /// No description provided for @days_ago.
  ///
  /// In en, this message translates to:
  /// **'{value} days ago'**
  String days_ago(int value);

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

  /// No description provided for @go_on.
  ///
  /// In en, this message translates to:
  /// **'Go On'**
  String get go_on;

  /// No description provided for @visitor.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get visitor;

  /// No description provided for @bonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get bonus;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @feedback_tip1.
  ///
  /// In en, this message translates to:
  /// **'WE WANT TO HEAR\nFROM YOU!!!'**
  String get feedback_tip1;

  /// No description provided for @feedback_tip2.
  ///
  /// In en, this message translates to:
  /// **'If you have any questions or comments\n about our app, please write to us at'**
  String get feedback_tip2;

  /// No description provided for @feedback_tip3.
  ///
  /// In en, this message translates to:
  /// **'We will respond as soon as possible.'**
  String get feedback_tip3;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @delete_account_count.
  ///
  /// In en, this message translates to:
  /// **'Delete Account ({count}s)'**
  String delete_account_count(int count);

  /// No description provided for @enable_push_notifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Push Notifications'**
  String get enable_push_notifications;

  /// No description provided for @my_plan.
  ///
  /// In en, this message translates to:
  /// **'My Play'**
  String get my_plan;

  /// No description provided for @store_tip1.
  ///
  /// In en, this message translates to:
  /// **'Unlock All Series!'**
  String get store_tip1;

  /// No description provided for @store_tip2.
  ///
  /// In en, this message translates to:
  /// **'Find Your Perfect Plan'**
  String get store_tip2;

  /// No description provided for @store_tip3.
  ///
  /// In en, this message translates to:
  /// **'Auto renew, Cancel anytime'**
  String get store_tip3;

  /// No description provided for @store_tip4.
  ///
  /// In en, this message translates to:
  /// **'To change plans, cancel your current subscription in the Google Play first.'**
  String get store_tip4;

  /// No description provided for @store_tip5.
  ///
  /// In en, this message translates to:
  /// **'To change plans, cancel your current subscription in the Apple Store first.'**
  String get store_tip5;

  /// No description provided for @store_tip6.
  ///
  /// In en, this message translates to:
  /// **'Unlock unlimited episodes'**
  String get store_tip6;

  /// No description provided for @store_tip7.
  ///
  /// In en, this message translates to:
  /// **'The current device does not support purchase'**
  String get store_tip7;

  /// No description provided for @store_tip8.
  ///
  /// In en, this message translates to:
  /// **'No such product found'**
  String get store_tip8;

  /// No description provided for @weekly_pass.
  ///
  /// In en, this message translates to:
  /// **'Weekly Pass'**
  String get weekly_pass;

  /// No description provided for @monthly_pass.
  ///
  /// In en, this message translates to:
  /// **'Monthly Pass'**
  String get monthly_pass;

  /// No description provided for @annual_pass.
  ///
  /// In en, this message translates to:
  /// **'Annual Pass'**
  String get annual_pass;

  /// No description provided for @renewal_data_at.
  ///
  /// In en, this message translates to:
  /// **'Renewal Date'**
  String get renewal_data_at;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @subscription_success_tip.
  ///
  /// In en, this message translates to:
  /// **'You successfully purchased the {name}.\n\nThe renewal date will be on'**
  String subscription_success_tip(String name);

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @episodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// No description provided for @watch_all_n_episodes.
  ///
  /// In en, this message translates to:
  /// **'Watch All {count} episodes'**
  String watch_all_n_episodes(int count);

  /// No description provided for @more_like_this.
  ///
  /// In en, this message translates to:
  /// **'More Like This'**
  String get more_like_this;

  /// No description provided for @episode_n_unlock_price.
  ///
  /// In en, this message translates to:
  /// **'Episode {count} unlock price'**
  String episode_n_unlock_price(int count);

  /// No description provided for @your_bonus.
  ///
  /// In en, this message translates to:
  /// **'Your Bonus'**
  String get your_bonus;

  /// No description provided for @unlock_now.
  ///
  /// In en, this message translates to:
  /// **'Unlock Now'**
  String get unlock_now;

  /// No description provided for @unlock_episode_tip1.
  ///
  /// In en, this message translates to:
  /// **'Dashflix will prioritize using bonuses to unlock episodes.'**
  String get unlock_episode_tip1;

  /// No description provided for @unlock_episode_tip2.
  ///
  /// In en, this message translates to:
  /// **'Unlock the next episode automatically'**
  String get unlock_episode_tip2;

  /// No description provided for @unlock_episode_tip3.
  ///
  /// In en, this message translates to:
  /// **'Watch {ad_count} Ads and unlock {unlock_count} Episodes'**
  String unlock_episode_tip3(int ad_count, int unlock_count);

  /// No description provided for @search_tip.
  ///
  /// In en, this message translates to:
  /// **'Search Drama, Actor...'**
  String get search_tip;

  /// No description provided for @activation_code.
  ///
  /// In en, this message translates to:
  /// **'Activation Code'**
  String get activation_code;

  /// No description provided for @activation_code_tip.
  ///
  /// In en, this message translates to:
  /// **'Please enter the activation code'**
  String get activation_code_tip;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @quit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get quit;

  /// No description provided for @upgrade_tip1.
  ///
  /// In en, this message translates to:
  /// **'New Version{split}Available'**
  String upgrade_tip1(String split);

  /// No description provided for @upgrade_tip2.
  ///
  /// In en, this message translates to:
  /// **'Your Dashflix is the latest version'**
  String get upgrade_tip2;

  /// No description provided for @upgrade_now.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get upgrade_now;

  /// No description provided for @continue_with_facebook.
  ///
  /// In en, this message translates to:
  /// **'Continue With Facebook'**
  String get continue_with_facebook;

  /// No description provided for @continue_with_apple.
  ///
  /// In en, this message translates to:
  /// **'Continue With Apple'**
  String get continue_with_apple;

  /// No description provided for @continue_with_google.
  ///
  /// In en, this message translates to:
  /// **'Continue With Google'**
  String get continue_with_google;

  /// No description provided for @pull_down_refresh.
  ///
  /// In en, this message translates to:
  /// **'Pull Down Refresh'**
  String get pull_down_refresh;

  /// No description provided for @refreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing'**
  String get refreshing;

  /// No description provided for @release_to_refresh.
  ///
  /// In en, this message translates to:
  /// **'Release To Refresh'**
  String get release_to_refresh;

  /// No description provided for @refresh_completed.
  ///
  /// In en, this message translates to:
  /// **'Refresh Completed!'**
  String get refresh_completed;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @delete_account_tip.
  ///
  /// In en, this message translates to:
  /// **'Consent Agreement'**
  String get delete_account_tip;

  /// No description provided for @top_up_history.
  ///
  /// In en, this message translates to:
  /// **'Top-up History'**
  String get top_up_history;

  /// No description provided for @auto_unlock_history.
  ///
  /// In en, this message translates to:
  /// **'Auto Unlock History'**
  String get auto_unlock_history;

  /// No description provided for @bonus_acquisition_history.
  ///
  /// In en, this message translates to:
  /// **'Bonus Acquisition History'**
  String get bonus_acquisition_history;

  /// No description provided for @no_data.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get no_data;

  /// No description provided for @clear_cache.
  ///
  /// In en, this message translates to:
  /// **'Clear Cache'**
  String get clear_cache;

  /// No description provided for @just.
  ///
  /// In en, this message translates to:
  /// **'Just'**
  String get just;

  /// No description provided for @update_now.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get update_now;

  /// No description provided for @unlock_tip.
  ///
  /// In en, this message translates to:
  /// **'The in-between stories are fascinating. Don\'t miss them!'**
  String get unlock_tip;

  /// No description provided for @one_day_pass.
  ///
  /// In en, this message translates to:
  /// **'1 DAY PASS'**
  String get one_day_pass;

  /// No description provided for @dashflix_pass.
  ///
  /// In en, this message translates to:
  /// **'DASHFLIX PASS'**
  String get dashflix_pass;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'{value} sec'**
  String seconds(int value);

  /// No description provided for @incorrect_link.
  ///
  /// In en, this message translates to:
  /// **'Incorrect link: {value}'**
  String incorrect_link(String value);

  /// No description provided for @ad_tip1.
  ///
  /// In en, this message translates to:
  /// **'Play failed, please try again later.'**
  String get ad_tip1;

  /// No description provided for @search_history.
  ///
  /// In en, this message translates to:
  /// **'Search history'**
  String get search_history;

  /// No description provided for @dramas_on_trend.
  ///
  /// In en, this message translates to:
  /// **'Dramas on trend'**
  String get dramas_on_trend;

  /// No description provided for @add_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Add To Favorites'**
  String get add_to_favorites;

  /// No description provided for @unfavorite.
  ///
  /// In en, this message translates to:
  /// **'Unfavorite'**
  String get unfavorite;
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
