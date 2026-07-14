import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_ps.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppL10n
/// returned by `AppL10n.of(context)`.
///
/// Applications need to include `AppL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppL10n.localizationsDelegates,
///   supportedLocales: AppL10n.supportedLocales,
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
/// be consistent with the languages listed in the AppL10n.supportedLocales
/// property.
abstract class AppL10n {
  AppL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppL10n of(BuildContext context) {
    return Localizations.of<AppL10n>(context, AppL10n)!;
  }

  static const LocalizationsDelegate<AppL10n> delegate = _AppL10nDelegate();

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
    Locale('fa'),
    Locale('ps'),
  ];

  /// App title shown in the launcher and app bar.
  ///
  /// In fa, this message translates to:
  /// **'سیستم پشتیبانی تصمیم زراعتی'**
  String get appTitle;

  /// Bottom-nav label for the Today (home) section.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get today;

  /// Bottom-nav label for the Plan (DSS tools) section.
  ///
  /// In fa, this message translates to:
  /// **'پلان'**
  String get plan;

  /// Bottom-nav label for the My Farms section.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه‌ها'**
  String get farms;

  /// Bottom-nav label for the Knowledge section.
  ///
  /// In fa, this message translates to:
  /// **'دانش'**
  String get knowledge;

  /// Bottom-nav label for the Insights section.
  ///
  /// In fa, this message translates to:
  /// **'بررسی‌ها'**
  String get insights;

  /// No description provided for @languagePicker.
  ///
  /// In fa, this message translates to:
  /// **'زبان'**
  String get languagePicker;

  /// No description provided for @languageDari.
  ///
  /// In fa, this message translates to:
  /// **'دری'**
  String get languageDari;

  /// No description provided for @languagePashto.
  ///
  /// In fa, this message translates to:
  /// **'پښتو'**
  String get languagePashto;

  /// No description provided for @languageEnglish.
  ///
  /// In fa, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @helloDss.
  ///
  /// In fa, this message translates to:
  /// **'خوش آمدید به سیستم پشتیبانی تصمیم زراعتی'**
  String get helloDss;

  /// No description provided for @unitJerib.
  ///
  /// In fa, this message translates to:
  /// **'جریب'**
  String get unitJerib;

  /// No description provided for @unitHectare.
  ///
  /// In fa, this message translates to:
  /// **'هکتار'**
  String get unitHectare;

  /// No description provided for @unitKilogram.
  ///
  /// In fa, this message translates to:
  /// **'کیلوگرام'**
  String get unitKilogram;

  /// No description provided for @unitKilogramShort.
  ///
  /// In fa, this message translates to:
  /// **'کگ'**
  String get unitKilogramShort;

  /// No description provided for @unitTon.
  ///
  /// In fa, this message translates to:
  /// **'تن'**
  String get unitTon;

  /// No description provided for @unitTonsPerHectare.
  ///
  /// In fa, this message translates to:
  /// **'تن/هکتار'**
  String get unitTonsPerHectare;

  /// No description provided for @unitKilogramsPerJerib.
  ///
  /// In fa, this message translates to:
  /// **'کگ/جریب'**
  String get unitKilogramsPerJerib;

  /// No description provided for @dateTodayLabel.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get dateTodayLabel;

  /// No description provided for @themeLight.
  ///
  /// In fa, this message translates to:
  /// **'روشن'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fa, this message translates to:
  /// **'تاریک'**
  String get themeDark;

  /// No description provided for @themeHighContrast.
  ///
  /// In fa, this message translates to:
  /// **'تباین بلند'**
  String get themeHighContrast;

  /// No description provided for @themeFollowSystem.
  ///
  /// In fa, this message translates to:
  /// **'پیروی از سیستم'**
  String get themeFollowSystem;

  /// No description provided for @settingsTitle.
  ///
  /// In fa, this message translates to:
  /// **'تنظیمات'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In fa, this message translates to:
  /// **'زبان'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In fa, this message translates to:
  /// **'ظاهر'**
  String get settingsTheme;

  /// No description provided for @settingsLargeText.
  ///
  /// In fa, this message translates to:
  /// **'متن بزرگ'**
  String get settingsLargeText;

  /// No description provided for @settingsAbout.
  ///
  /// In fa, this message translates to:
  /// **'درباره'**
  String get settingsAbout;

  /// Friendly greeting on the Today screen header.
  ///
  /// In fa, this message translates to:
  /// **'سلام'**
  String get todayGreeting;

  /// No description provided for @todayActiveFarmLabel.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه فعال'**
  String get todayActiveFarmLabel;

  /// No description provided for @todaySwitchFarm.
  ///
  /// In fa, this message translates to:
  /// **'تغییر مزرعه'**
  String get todaySwitchFarm;

  /// No description provided for @todayNoActiveFarm.
  ///
  /// In fa, this message translates to:
  /// **'هیچ مزرعه‌ای انتخاب نشده'**
  String get todayNoActiveFarm;

  /// No description provided for @todayEmptyNoFarmsTitle.
  ///
  /// In fa, this message translates to:
  /// **'هیچ مزرعه‌ای ثبت نشده'**
  String get todayEmptyNoFarmsTitle;

  /// No description provided for @todayEmptyNoFarmsBody.
  ///
  /// In fa, this message translates to:
  /// **'برای شروع، مزرعه خود را ثبت کنید.'**
  String get todayEmptyNoFarmsBody;

  /// No description provided for @todayEmptyAddFirstFarmCta.
  ///
  /// In fa, this message translates to:
  /// **'ثبت اولین مزرعه'**
  String get todayEmptyAddFirstFarmCta;

  /// No description provided for @todayAreaLabel.
  ///
  /// In fa, this message translates to:
  /// **'مساحت'**
  String get todayAreaLabel;

  /// No description provided for @todaySoilLabel.
  ///
  /// In fa, this message translates to:
  /// **'خاک'**
  String get todaySoilLabel;

  /// No description provided for @todayNowGrowing.
  ///
  /// In fa, this message translates to:
  /// **'در حال کشت'**
  String get todayNowGrowing;

  /// No description provided for @todayDaysIn.
  ///
  /// In fa, this message translates to:
  /// **'روز کشت شده'**
  String get todayDaysIn;

  /// No description provided for @todaySeeAll.
  ///
  /// In fa, this message translates to:
  /// **'همه'**
  String get todaySeeAll;

  /// No description provided for @todayDays.
  ///
  /// In fa, this message translates to:
  /// **'روز'**
  String get todayDays;

  /// No description provided for @todayClosingSoon.
  ///
  /// In fa, this message translates to:
  /// **'به‌زودی بسته می‌شود'**
  String get todayClosingSoon;

  /// No description provided for @todayWindowOpen.
  ///
  /// In fa, this message translates to:
  /// **'باز برای کشت'**
  String get todayWindowOpen;

  /// No description provided for @seasonSpring.
  ///
  /// In fa, this message translates to:
  /// **'بهار'**
  String get seasonSpring;

  /// No description provided for @seasonSummer.
  ///
  /// In fa, this message translates to:
  /// **'تابستان'**
  String get seasonSummer;

  /// No description provided for @seasonAutumn.
  ///
  /// In fa, this message translates to:
  /// **'پاییز'**
  String get seasonAutumn;

  /// No description provided for @seasonWinter.
  ///
  /// In fa, this message translates to:
  /// **'زمستان'**
  String get seasonWinter;

  /// No description provided for @seasonSowingTag.
  ///
  /// In fa, this message translates to:
  /// **'فصل کشت'**
  String get seasonSowingTag;

  /// No description provided for @todayWhatToPlantThisWeek.
  ///
  /// In fa, this message translates to:
  /// **'این هفته چه چیزی می‌توانم بکارم؟'**
  String get todayWhatToPlantThisWeek;

  /// No description provided for @todayNoOpenWindows.
  ///
  /// In fa, this message translates to:
  /// **'هیچ زراعتی در این هفته باز نیست'**
  String get todayNoOpenWindows;

  /// No description provided for @todayUpcomingEvents.
  ///
  /// In fa, this message translates to:
  /// **'رویدادهای پیش‌رو (۱۴ روز آینده)'**
  String get todayUpcomingEvents;

  /// No description provided for @todayNoUpcoming.
  ///
  /// In fa, this message translates to:
  /// **'هیچ رویداد پیش‌رویی نیست'**
  String get todayNoUpcoming;

  /// No description provided for @todayContinueLastPlan.
  ///
  /// In fa, this message translates to:
  /// **'ادامه آخرین پلان'**
  String get todayContinueLastPlan;

  /// No description provided for @todayQuickNewPlan.
  ///
  /// In fa, this message translates to:
  /// **'پلان جدید'**
  String get todayQuickNewPlan;

  /// No description provided for @todayQuickLogActivity.
  ///
  /// In fa, this message translates to:
  /// **'ثبت فعالیت'**
  String get todayQuickLogActivity;

  /// No description provided for @todayQuickAddFarm.
  ///
  /// In fa, this message translates to:
  /// **'ثبت مزرعه'**
  String get todayQuickAddFarm;

  /// No description provided for @todayTipOfTheDay.
  ///
  /// In fa, this message translates to:
  /// **'نکته روز'**
  String get todayTipOfTheDay;

  /// No description provided for @todaySowOpensInDays.
  ///
  /// In fa, this message translates to:
  /// **'{days} روز تا باز شدن کشت'**
  String todaySowOpensInDays(int days);

  /// No description provided for @todaySowClosesInDays.
  ///
  /// In fa, this message translates to:
  /// **'{days} روز تا بسته شدن کشت'**
  String todaySowClosesInDays(int days);

  /// No description provided for @todayHarvestInDays.
  ///
  /// In fa, this message translates to:
  /// **'{days} روز تا برداشت'**
  String todayHarvestInDays(int days);

  /// No description provided for @todaySowingOpenNow.
  ///
  /// In fa, this message translates to:
  /// **'حالا باز است'**
  String get todaySowingOpenNow;

  /// No description provided for @todaySowingClosing.
  ///
  /// In fa, this message translates to:
  /// **'در حال بسته شدن'**
  String get todaySowingClosing;

  /// No description provided for @tipRotateLegumes.
  ///
  /// In fa, this message translates to:
  /// **'بقولات را پیش از غلات بکارید تا حاصلخیزی خاک بهتر شود.'**
  String get tipRotateLegumes;

  /// No description provided for @tipObserveSoilColor.
  ///
  /// In fa, this message translates to:
  /// **'رنگ خاک نشان‌دهنده مواد آلی است؛ هر چه تیره‌تر، حاصلخیزتر.'**
  String get tipObserveSoilColor;

  /// No description provided for @tipMulchAgainstHeat.
  ///
  /// In fa, this message translates to:
  /// **'در گرما پوشش گیاهی روی خاک بگذارید تا رطوبت حفظ شود.'**
  String get tipMulchAgainstHeat;

  /// No description provided for @tipDeepBeforeShallow.
  ///
  /// In fa, this message translates to:
  /// **'گیاهان عمیق‌ریشه را پیش از کم‌ریشه بکارید.'**
  String get tipDeepBeforeShallow;

  /// No description provided for @tipDoNotPlantSameFamily.
  ///
  /// In fa, this message translates to:
  /// **'از کاشتن دوباره گیاه از یک خانواده روی همان زمین خودداری کنید.'**
  String get tipDoNotPlantSameFamily;

  /// No description provided for @plannerTitle.
  ///
  /// In fa, this message translates to:
  /// **'پلان‌گذار کود'**
  String get plannerTitle;

  /// No description provided for @plannerCropLabel.
  ///
  /// In fa, this message translates to:
  /// **'محصول'**
  String get plannerCropLabel;

  /// No description provided for @plannerCropSearchHint.
  ///
  /// In fa, this message translates to:
  /// **'جستجوی محصول'**
  String get plannerCropSearchHint;

  /// No description provided for @plannerAreaLabel.
  ///
  /// In fa, this message translates to:
  /// **'اندازه زمین'**
  String get plannerAreaLabel;

  /// No description provided for @plannerProvinceLabel.
  ///
  /// In fa, this message translates to:
  /// **'ولایت'**
  String get plannerProvinceLabel;

  /// No description provided for @plannerSoilLabel.
  ///
  /// In fa, this message translates to:
  /// **'نوع خاک'**
  String get plannerSoilLabel;

  /// No description provided for @plannerSoilHelpTitle.
  ///
  /// In fa, this message translates to:
  /// **'تشخیص نوع خاک'**
  String get plannerSoilHelpTitle;

  /// No description provided for @plannerSoilHelpBody.
  ///
  /// In fa, this message translates to:
  /// **'ریگی: زبر، آب به سرعت می‌رود. لومی: تیره، نرم، با فشار شکل می‌گیرد. رسی: چسبنده، در خشکی سخت می‌شود. سیلتی: نرم و لغزنده.'**
  String get plannerSoilHelpBody;

  /// No description provided for @plannerPreviousCropLabel.
  ///
  /// In fa, this message translates to:
  /// **'محصول قبلی (اختیاری)'**
  String get plannerPreviousCropLabel;

  /// No description provided for @plannerPreviousCropNone.
  ///
  /// In fa, this message translates to:
  /// **'هیچ / مطمئن نیستم'**
  String get plannerPreviousCropNone;

  /// No description provided for @plannerYieldGoalLabel.
  ///
  /// In fa, this message translates to:
  /// **'هدف حاصل'**
  String get plannerYieldGoalLabel;

  /// No description provided for @plannerYieldGoalLow.
  ///
  /// In fa, this message translates to:
  /// **'کم'**
  String get plannerYieldGoalLow;

  /// No description provided for @plannerYieldGoalAverage.
  ///
  /// In fa, this message translates to:
  /// **'میانگین ولایتی'**
  String get plannerYieldGoalAverage;

  /// No description provided for @plannerYieldGoalPlus20.
  ///
  /// In fa, this message translates to:
  /// **'+۲۰٪'**
  String get plannerYieldGoalPlus20;

  /// No description provided for @plannerYieldGoalPlus40.
  ///
  /// In fa, this message translates to:
  /// **'+۴۰٪'**
  String get plannerYieldGoalPlus40;

  /// No description provided for @plannerClimateLabel.
  ///
  /// In fa, this message translates to:
  /// **'اقلیم'**
  String get plannerClimateLabel;

  /// No description provided for @plannerClimateCold.
  ///
  /// In fa, this message translates to:
  /// **'سرد'**
  String get plannerClimateCold;

  /// No description provided for @plannerClimateWarm.
  ///
  /// In fa, this message translates to:
  /// **'گرم'**
  String get plannerClimateWarm;

  /// No description provided for @plannerClimateTemperate.
  ///
  /// In fa, this message translates to:
  /// **'معتدل'**
  String get plannerClimateTemperate;

  /// No description provided for @plannerGenerate.
  ///
  /// In fa, this message translates to:
  /// **'تولید پلان'**
  String get plannerGenerate;

  /// No description provided for @plannerNoFarmHint.
  ///
  /// In fa, this message translates to:
  /// **'یا فورم را به‌صورت دستی پر کنید'**
  String get plannerNoFarmHint;

  /// No description provided for @plannerSaved.
  ///
  /// In fa, this message translates to:
  /// **'پلان ذخیره شد'**
  String get plannerSaved;

  /// No description provided for @plannerSaveFailed.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره پلان ناکام شد'**
  String get plannerSaveFailed;

  /// No description provided for @recFertilizerTitle.
  ///
  /// In fa, this message translates to:
  /// **'مقدار کود'**
  String get recFertilizerTitle;

  /// No description provided for @recSeedTitle.
  ///
  /// In fa, this message translates to:
  /// **'میزان تخم'**
  String get recSeedTitle;

  /// No description provided for @recCalendarTitle.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت'**
  String get recCalendarTitle;

  /// No description provided for @recBenchmarkTitle.
  ///
  /// In fa, this message translates to:
  /// **'مقایسه حاصل'**
  String get recBenchmarkTitle;

  /// No description provided for @recRotationTitle.
  ///
  /// In fa, this message translates to:
  /// **'بازخورد تناوب'**
  String get recRotationTitle;

  /// No description provided for @recMarketTitle.
  ///
  /// In fa, this message translates to:
  /// **'وضعیت بازار'**
  String get recMarketTitle;

  /// No description provided for @recWarningsTitle.
  ///
  /// In fa, this message translates to:
  /// **'یادداشت‌ها و هشدارها'**
  String get recWarningsTitle;

  /// No description provided for @recCitationsTitle.
  ///
  /// In fa, this message translates to:
  /// **'منابع'**
  String get recCitationsTitle;

  /// No description provided for @recFertilizerUrea.
  ///
  /// In fa, this message translates to:
  /// **'اوریا'**
  String get recFertilizerUrea;

  /// No description provided for @recFertilizerDap.
  ///
  /// In fa, this message translates to:
  /// **'دی ای پی'**
  String get recFertilizerDap;

  /// No description provided for @recFertilizerOrganic.
  ///
  /// In fa, this message translates to:
  /// **'کود آلی'**
  String get recFertilizerOrganic;

  /// No description provided for @recPerJerib.
  ///
  /// In fa, this message translates to:
  /// **'فی جریب'**
  String get recPerJerib;

  /// No description provided for @recTotal.
  ///
  /// In fa, this message translates to:
  /// **'مجموع'**
  String get recTotal;

  /// No description provided for @recSeedDrill.
  ///
  /// In fa, this message translates to:
  /// **'خط‌کشت'**
  String get recSeedDrill;

  /// No description provided for @recSeedBroadcast.
  ///
  /// In fa, this message translates to:
  /// **'پاش‌کشت'**
  String get recSeedBroadcast;

  /// No description provided for @recCalendarBefore.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت بعداً باز می‌شود'**
  String get recCalendarBefore;

  /// No description provided for @recCalendarOpen.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت باز است'**
  String get recCalendarOpen;

  /// No description provided for @recCalendarClosing.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت در حال بسته شدن است'**
  String get recCalendarClosing;

  /// No description provided for @recCalendarClosed.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت برای امسال بسته شده'**
  String get recCalendarClosed;

  /// No description provided for @recCalendarNoData.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات تقویم برای این محصول موجود نیست'**
  String get recCalendarNoData;

  /// No description provided for @recBenchmarkProvincial.
  ///
  /// In fa, this message translates to:
  /// **'میانگین ولایتی'**
  String get recBenchmarkProvincial;

  /// No description provided for @recBenchmarkNational.
  ///
  /// In fa, this message translates to:
  /// **'میانگین ملی'**
  String get recBenchmarkNational;

  /// No description provided for @recBenchmarkTarget.
  ///
  /// In fa, this message translates to:
  /// **'هدف شما'**
  String get recBenchmarkTarget;

  /// No description provided for @recRotationScore.
  ///
  /// In fa, this message translates to:
  /// **'نمره تناوب: {score}'**
  String recRotationScore(int score);

  /// No description provided for @recMarketBody.
  ///
  /// In fa, this message translates to:
  /// **'اوریا و دی‌ای‌پی بر اساس واردات وزارت زراعت در سال 1{year} در بازار افغانستان به فراوانی موجود بوده‌اند.'**
  String recMarketBody(String year);

  /// No description provided for @actionSavePlan.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره پلان'**
  String get actionSavePlan;

  /// No description provided for @actionExportPdf.
  ///
  /// In fa, this message translates to:
  /// **'صادرات PDF'**
  String get actionExportPdf;

  /// No description provided for @actionScheduleReminders.
  ///
  /// In fa, this message translates to:
  /// **'تنظیم یادآور'**
  String get actionScheduleReminders;

  /// No description provided for @actionShare.
  ///
  /// In fa, this message translates to:
  /// **'اشتراک‌گذاری'**
  String get actionShare;

  /// No description provided for @actionFutureFeature.
  ///
  /// In fa, this message translates to:
  /// **'در فاز بعدی اضافه می‌شود'**
  String get actionFutureFeature;

  /// No description provided for @remindersScheduled.
  ///
  /// In fa, this message translates to:
  /// **'یادآورها برای این پلان تنظیم شد'**
  String get remindersScheduled;

  /// No description provided for @remindersNeedFarm.
  ///
  /// In fa, this message translates to:
  /// **'برای تنظیم یادآور، اول پلان را در یک مزرعه ذخیره کنید'**
  String get remindersNeedFarm;

  /// No description provided for @remindersNoCalendarData.
  ///
  /// In fa, this message translates to:
  /// **'برای این محصول معلومات تقویمی وجود ندارد — یادآور ممکن نیست'**
  String get remindersNoCalendarData;

  /// No description provided for @remindersDisabled.
  ///
  /// In fa, this message translates to:
  /// **'اعلان‌ها در تنظیمات غیرفعال است'**
  String get remindersDisabled;

  /// No description provided for @warningNoAgronomicData.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات اگرانومیکی برای این محصول موجود نیست.'**
  String get warningNoAgronomicData;

  /// No description provided for @warningAboveProvincialP90.
  ///
  /// In fa, this message translates to:
  /// **'هدف شما ({target} تن/هکتار) از مرز p90 ولایتی ({p90} تن/هکتار) بالاتر است.'**
  String warningAboveProvincialP90(String target, String p90);

  /// No description provided for @warningRequiresExpertReview.
  ///
  /// In fa, this message translates to:
  /// **'این قاعده نیاز به بررسی متخصص زراعت دارد.'**
  String get warningRequiresExpertReview;

  /// No description provided for @warningRotationFromHeuristic.
  ///
  /// In fa, this message translates to:
  /// **'قاعدهٔ مشخص یافت نشد — نمره از منطق خانواده محصول گرفته شد.'**
  String get warningRotationFromHeuristic;

  /// No description provided for @warningNoCalendarData.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات تقویم این محصول کامل نیست.'**
  String get warningNoCalendarData;

  /// No description provided for @warningNoTodayProvided.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ امروز تنظیم نشده.'**
  String get warningNoTodayProvided;

  /// No description provided for @warningNoProductionData.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات تولید ولایتی در دسترس نیست.'**
  String get warningNoProductionData;

  /// No description provided for @rotationReasonHeuristicSameFamily.
  ///
  /// In fa, this message translates to:
  /// **'همان خانواده — از کاشت پشت سر هم خودداری کنید.'**
  String get rotationReasonHeuristicSameFamily;

  /// No description provided for @rotationReasonHeuristicNeutral.
  ///
  /// In fa, this message translates to:
  /// **'قاعدهٔ خاصی نیست؛ خنثی در نظر گرفته می‌شود.'**
  String get rotationReasonHeuristicNeutral;

  /// No description provided for @rotationReasonExplicit.
  ///
  /// In fa, this message translates to:
  /// **'قاعدهٔ صریح تناوب اعمال شد.'**
  String get rotationReasonExplicit;

  /// No description provided for @labelFromHeuristic.
  ///
  /// In fa, this message translates to:
  /// **'از منطق خانواده'**
  String get labelFromHeuristic;

  /// No description provided for @planHubTitle.
  ///
  /// In fa, this message translates to:
  /// **'پلان'**
  String get planHubTitle;

  /// No description provided for @planTabFertilizer.
  ///
  /// In fa, this message translates to:
  /// **'کود'**
  String get planTabFertilizer;

  /// No description provided for @planTabRotation.
  ///
  /// In fa, this message translates to:
  /// **'تناوب'**
  String get planTabRotation;

  /// No description provided for @planTabPlantNow.
  ///
  /// In fa, this message translates to:
  /// **'اکنون بکارید'**
  String get planTabPlantNow;

  /// No description provided for @planTabBestForProvince.
  ///
  /// In fa, this message translates to:
  /// **'بهترین برای ولایت'**
  String get planTabBestForProvince;

  /// No description provided for @rotationAdvisorTitle.
  ///
  /// In fa, this message translates to:
  /// **'مشاور تناوب زراعت'**
  String get rotationAdvisorTitle;

  /// No description provided for @rotationAdvisorPreviousLabel.
  ///
  /// In fa, this message translates to:
  /// **'آخرین محصول کاشته شده'**
  String get rotationAdvisorPreviousLabel;

  /// No description provided for @rotationAdvisorEmpty.
  ///
  /// In fa, this message translates to:
  /// **'یک محصول را انتخاب کنید تا جانشینان پیشنهادی نمایش داده شود.'**
  String get rotationAdvisorEmpty;

  /// No description provided for @rotationAdvisorScoreExcellent.
  ///
  /// In fa, this message translates to:
  /// **'تناوب عالی'**
  String get rotationAdvisorScoreExcellent;

  /// No description provided for @rotationAdvisorScoreGood.
  ///
  /// In fa, this message translates to:
  /// **'تناوب خوب'**
  String get rotationAdvisorScoreGood;

  /// No description provided for @rotationAdvisorScoreNeutral.
  ///
  /// In fa, this message translates to:
  /// **'خنثی'**
  String get rotationAdvisorScoreNeutral;

  /// No description provided for @rotationAdvisorScoreCaution.
  ///
  /// In fa, this message translates to:
  /// **'احتیاط'**
  String get rotationAdvisorScoreCaution;

  /// No description provided for @rotationAdvisorScoreAvoid.
  ///
  /// In fa, this message translates to:
  /// **'اجتناب کنید'**
  String get rotationAdvisorScoreAvoid;

  /// No description provided for @plantNowTitle.
  ///
  /// In fa, this message translates to:
  /// **'حالا چه بکارم؟'**
  String get plantNowTitle;

  /// No description provided for @plantNowEmpty.
  ///
  /// In fa, this message translates to:
  /// **'امروز هیچ محصولی پنجره کشت باز ندارد.'**
  String get plantNowEmpty;

  /// No description provided for @plantNowOpenPlanner.
  ///
  /// In fa, this message translates to:
  /// **'گشودن پلان‌گذار'**
  String get plantNowOpenPlanner;

  /// No description provided for @bestForProvinceTitle.
  ///
  /// In fa, this message translates to:
  /// **'بهترین محصولات برای ولایت من'**
  String get bestForProvinceTitle;

  /// No description provided for @bestForProvinceEmpty.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات تولید برای این ولایت موجود نیست.'**
  String get bestForProvinceEmpty;

  /// No description provided for @bestTierExcellent.
  ///
  /// In fa, this message translates to:
  /// **'عالی'**
  String get bestTierExcellent;

  /// No description provided for @bestTierGood.
  ///
  /// In fa, this message translates to:
  /// **'خوب'**
  String get bestTierGood;

  /// No description provided for @bestTierPossible.
  ///
  /// In fa, this message translates to:
  /// **'ممکن'**
  String get bestTierPossible;

  /// No description provided for @bestTierNotRecommended.
  ///
  /// In fa, this message translates to:
  /// **'توصیه نمی‌شود'**
  String get bestTierNotRecommended;

  /// No description provided for @bestProvincialShare.
  ///
  /// In fa, this message translates to:
  /// **'{share}٪ از تولید ولایتی'**
  String bestProvincialShare(String share);

  /// No description provided for @todayEmptySeedDemoFarm.
  ///
  /// In fa, this message translates to:
  /// **'یا یک مزرعه نمایشی اضافه کنید'**
  String get todayEmptySeedDemoFarm;

  /// No description provided for @farmsAddCta.
  ///
  /// In fa, this message translates to:
  /// **'ثبت مزرعه'**
  String get farmsAddCta;

  /// No description provided for @farmsAddFirstCta.
  ///
  /// In fa, this message translates to:
  /// **'ثبت اولین مزرعه'**
  String get farmsAddFirstCta;

  /// No description provided for @farmsEmptyTitle.
  ///
  /// In fa, this message translates to:
  /// **'هنوز مزرعه‌ای ثبت نشده'**
  String get farmsEmptyTitle;

  /// No description provided for @farmsEmptyBody.
  ///
  /// In fa, this message translates to:
  /// **'یک مزرعه اضافه کنید تا پلان‌ها، یادداشت‌ها و حاصل را پیگیری کنید.'**
  String get farmsEmptyBody;

  /// No description provided for @farmEditTitle.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش مزرعه'**
  String get farmEditTitle;

  /// No description provided for @farmNameLabel.
  ///
  /// In fa, this message translates to:
  /// **'نام مزرعه'**
  String get farmNameLabel;

  /// No description provided for @farmNotesLabel.
  ///
  /// In fa, this message translates to:
  /// **'یادداشت (اختیاری)'**
  String get farmNotesLabel;

  /// No description provided for @farmRequired.
  ///
  /// In fa, this message translates to:
  /// **'لازم است'**
  String get farmRequired;

  /// No description provided for @farmAreaInvalid.
  ///
  /// In fa, this message translates to:
  /// **'یک عدد مثبت وارد کنید'**
  String get farmAreaInvalid;

  /// No description provided for @farmSave.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره'**
  String get farmSave;

  /// No description provided for @farmSaved.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه ذخیره شد'**
  String get farmSaved;

  /// No description provided for @farmSaveFailed.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره مزرعه ناکام شد'**
  String get farmSaveFailed;

  /// No description provided for @farmDelete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get farmDelete;

  /// No description provided for @farmDeleteConfirmTitle.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه حذف شود؟'**
  String get farmDeleteConfirmTitle;

  /// No description provided for @farmDeleteConfirmBody.
  ///
  /// In fa, this message translates to:
  /// **'این کار مزرعه، یادداشت‌ها و پلان‌های ذخیره شده آن را حذف می‌کند. قابل بازگشت نیست.'**
  String get farmDeleteConfirmBody;

  /// No description provided for @farmNotFound.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه پیدا نشد'**
  String get farmNotFound;

  /// No description provided for @farmTabOverview.
  ///
  /// In fa, this message translates to:
  /// **'مرور'**
  String get farmTabOverview;

  /// No description provided for @farmTabDiary.
  ///
  /// In fa, this message translates to:
  /// **'دفترچه'**
  String get farmTabDiary;

  /// No description provided for @farmTabPlans.
  ///
  /// In fa, this message translates to:
  /// **'پلان‌ها'**
  String get farmTabPlans;

  /// No description provided for @farmTabNotes.
  ///
  /// In fa, this message translates to:
  /// **'یادداشت‌ها'**
  String get farmTabNotes;

  /// No description provided for @farmStatSavedPlans.
  ///
  /// In fa, this message translates to:
  /// **'پلان‌های ذخیره شده'**
  String get farmStatSavedPlans;

  /// No description provided for @farmStatAvgYield.
  ///
  /// In fa, this message translates to:
  /// **'میانگین حاصل واقعی'**
  String get farmStatAvgYield;

  /// No description provided for @diaryAddTitle.
  ///
  /// In fa, this message translates to:
  /// **'ثبت فعالیت'**
  String get diaryAddTitle;

  /// No description provided for @diaryEditTitle.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش فعالیت'**
  String get diaryEditTitle;

  /// No description provided for @diaryEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هیچ فعالیتی ثبت نشده.'**
  String get diaryEmpty;

  /// No description provided for @diaryPlantedOnLabel.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ کاشت'**
  String get diaryPlantedOnLabel;

  /// No description provided for @diaryExpectedHarvestOnLabel.
  ///
  /// In fa, this message translates to:
  /// **'زمان مورد انتظار برداشت (اختیاری)'**
  String get diaryExpectedHarvestOnLabel;

  /// No description provided for @diaryActualYieldLabel.
  ///
  /// In fa, this message translates to:
  /// **'حاصل واقعی'**
  String get diaryActualYieldLabel;

  /// No description provided for @diaryActualYieldHint.
  ///
  /// In fa, this message translates to:
  /// **'بعد از برداشت پر کنید'**
  String get diaryActualYieldHint;

  /// No description provided for @diaryDatePickHint.
  ///
  /// In fa, this message translates to:
  /// **'برای انتخاب تاریخ ضربه بزنید'**
  String get diaryDatePickHint;

  /// No description provided for @diaryYieldInvalid.
  ///
  /// In fa, this message translates to:
  /// **'صفر یا یک عدد مثبت وارد کنید'**
  String get diaryYieldInvalid;

  /// No description provided for @diarySaved.
  ///
  /// In fa, this message translates to:
  /// **'ثبت شد'**
  String get diarySaved;

  /// No description provided for @diarySaveFailed.
  ///
  /// In fa, this message translates to:
  /// **'ثبت ناکام شد'**
  String get diarySaveFailed;

  /// No description provided for @plansEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هیچ پلانی برای این مزرعه ذخیره نشده.'**
  String get plansEmpty;

  /// No description provided for @notesHint.
  ///
  /// In fa, this message translates to:
  /// **'یادداشت‌های آزاد دربارهٔ این مزرعه — به‌صورت خودکار ذخیره می‌شود.'**
  String get notesHint;

  /// No description provided for @notesSaving.
  ///
  /// In fa, this message translates to:
  /// **'در حال ذخیره...'**
  String get notesSaving;

  /// No description provided for @actionEdit.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get actionEdit;

  /// No description provided for @actionDuplicate.
  ///
  /// In fa, this message translates to:
  /// **'تکرار'**
  String get actionDuplicate;

  /// No description provided for @actionDelete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get actionDelete;

  /// No description provided for @knowledgeCropCatalog.
  ///
  /// In fa, this message translates to:
  /// **'کتابچهٔ محصولات'**
  String get knowledgeCropCatalog;

  /// No description provided for @knowledgeFertilizerGuide.
  ///
  /// In fa, this message translates to:
  /// **'راهنمای کود'**
  String get knowledgeFertilizerGuide;

  /// No description provided for @knowledgeSoilGuide.
  ///
  /// In fa, this message translates to:
  /// **'راهنمای خاک'**
  String get knowledgeSoilGuide;

  /// No description provided for @knowledgeRotationPrinciples.
  ///
  /// In fa, this message translates to:
  /// **'اصول تناوب زراعت'**
  String get knowledgeRotationPrinciples;

  /// No description provided for @knowledgeGlossary.
  ///
  /// In fa, this message translates to:
  /// **'واژه‌نامه'**
  String get knowledgeGlossary;

  /// No description provided for @catalogEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هیچ محصولی با فلترهای شما تطبیق نمی‌کند.'**
  String get catalogEmpty;

  /// No description provided for @catalogCategoryAll.
  ///
  /// In fa, this message translates to:
  /// **'همه'**
  String get catalogCategoryAll;

  /// No description provided for @cropCategoryCereal.
  ///
  /// In fa, this message translates to:
  /// **'غلات'**
  String get cropCategoryCereal;

  /// No description provided for @cropCategoryVegetable.
  ///
  /// In fa, this message translates to:
  /// **'سبزیجات'**
  String get cropCategoryVegetable;

  /// No description provided for @cropCategoryFruit.
  ///
  /// In fa, this message translates to:
  /// **'میوه‌ها'**
  String get cropCategoryFruit;

  /// No description provided for @cropCategoryLegume.
  ///
  /// In fa, this message translates to:
  /// **'حبوبات'**
  String get cropCategoryLegume;

  /// No description provided for @cropCategoryOilseed.
  ///
  /// In fa, this message translates to:
  /// **'دانه‌های روغنی'**
  String get cropCategoryOilseed;

  /// No description provided for @cropCategoryIndustrial.
  ///
  /// In fa, this message translates to:
  /// **'صنعتی'**
  String get cropCategoryIndustrial;

  /// No description provided for @cropCategorySpice.
  ///
  /// In fa, this message translates to:
  /// **'ادویه‌ها'**
  String get cropCategorySpice;

  /// No description provided for @cropDetailCalendarTitle.
  ///
  /// In fa, this message translates to:
  /// **'تقویم'**
  String get cropDetailCalendarTitle;

  /// No description provided for @cropDetailSowStart.
  ///
  /// In fa, this message translates to:
  /// **'آغاز کشت'**
  String get cropDetailSowStart;

  /// No description provided for @cropDetailSowEnd.
  ///
  /// In fa, this message translates to:
  /// **'پایان کشت'**
  String get cropDetailSowEnd;

  /// No description provided for @cropDetailHarvestStart.
  ///
  /// In fa, this message translates to:
  /// **'آغاز برداشت'**
  String get cropDetailHarvestStart;

  /// No description provided for @cropDetailHarvestEnd.
  ///
  /// In fa, this message translates to:
  /// **'پایان برداشت'**
  String get cropDetailHarvestEnd;

  /// No description provided for @cropDetailFertilizerTitle.
  ///
  /// In fa, this message translates to:
  /// **'نگاهی به کود'**
  String get cropDetailFertilizerTitle;

  /// No description provided for @cropDetailSuitabilityTitle.
  ///
  /// In fa, this message translates to:
  /// **'مناسبت برای مزرعهٔ فعال'**
  String get cropDetailSuitabilityTitle;

  /// No description provided for @cropDetailProductionTitle.
  ///
  /// In fa, this message translates to:
  /// **'تولید ولایتی (۱۰ ولایت اول)'**
  String get cropDetailProductionTitle;

  /// No description provided for @cropDetailMoreProvinces.
  ///
  /// In fa, this message translates to:
  /// **'ولایت دیگر'**
  String get cropDetailMoreProvinces;

  /// No description provided for @cropDetailRotationTitle.
  ///
  /// In fa, this message translates to:
  /// **'تناوب'**
  String get cropDetailRotationTitle;

  /// No description provided for @cropDetailBestPredecessors.
  ///
  /// In fa, this message translates to:
  /// **'بهترین محصولات پیشین'**
  String get cropDetailBestPredecessors;

  /// No description provided for @cropDetailBestSuccessors.
  ///
  /// In fa, this message translates to:
  /// **'بهترین محصولات جانشین'**
  String get cropDetailBestSuccessors;

  /// No description provided for @cropDetailNotesTitle.
  ///
  /// In fa, this message translates to:
  /// **'یادداشت‌ها'**
  String get cropDetailNotesTitle;

  /// No description provided for @fertGuideComposition.
  ///
  /// In fa, this message translates to:
  /// **'ترکیب'**
  String get fertGuideComposition;

  /// No description provided for @fertGuideTiming.
  ///
  /// In fa, this message translates to:
  /// **'زمان مصرف'**
  String get fertGuideTiming;

  /// No description provided for @fertGuideMistakes.
  ///
  /// In fa, this message translates to:
  /// **'اشتباهات رایج'**
  String get fertGuideMistakes;

  /// No description provided for @fertGuideMarket.
  ///
  /// In fa, this message translates to:
  /// **'موجودیت بازار'**
  String get fertGuideMarket;

  /// No description provided for @fertGuideUreaComposition.
  ///
  /// In fa, this message translates to:
  /// **'۴۶٪ نایتروجن، دانه‌ای. متمرکزترین منبع نایتروجن در بازار افغانستان.'**
  String get fertGuideUreaComposition;

  /// No description provided for @fertGuideUreaTiming.
  ///
  /// In fa, this message translates to:
  /// **'در دو نوبت بپاشید: حدود یک‌سوم در زمان کشت و دوسوم در مرحلهٔ پنجه‌زنی. درست پیش از باران شدید نپاشید.'**
  String get fertGuideUreaTiming;

  /// No description provided for @fertGuideUreaMistakes.
  ///
  /// In fa, this message translates to:
  /// **'پاشش روی خاک خشک باعث از دست رفتن نایتروجن به‌صورت گاز آمونیاک می‌شود. همیشه با آبیاری همراه کنید یا در خاک ادغام نمایید.'**
  String get fertGuideUreaMistakes;

  /// No description provided for @fertGuideUreaMarket.
  ///
  /// In fa, this message translates to:
  /// **'بر اساس واردات وزارت زراعت ۱۴۰۳ در سراسر بازارها فراوان است.'**
  String get fertGuideUreaMarket;

  /// No description provided for @fertGuideDapComposition.
  ///
  /// In fa, this message translates to:
  /// **'دی‌ای‌پی: ۱۸٪ نایتروجن + ۴۶٪ فاسفورس. بهترین منبع فاسفورس برای اکثر خاک‌های افغانستان.'**
  String get fertGuideDapComposition;

  /// No description provided for @fertGuideDapTiming.
  ///
  /// In fa, this message translates to:
  /// **'صد در صد در زمان کشت، در نوار نزدیک به ردیف بذر، استفاده کنید. فاسفورس به آرامی در خاک حرکت می‌کند.'**
  String get fertGuideDapTiming;

  /// No description provided for @fertGuideDapMistakes.
  ///
  /// In fa, this message translates to:
  /// **'پاشیدن DAP پس از سبز شدن محصول، فاسفورس را خیلی دیر می‌رساند.'**
  String get fertGuideDapMistakes;

  /// No description provided for @fertGuideDapMarket.
  ///
  /// In fa, this message translates to:
  /// **'بر اساس واردات ۱۴۰۳ موجود است — معمولاً همراه با اوریا فروخته می‌شود.'**
  String get fertGuideDapMarket;

  /// No description provided for @fertGuideNpkTitle.
  ///
  /// In fa, this message translates to:
  /// **'ان‌پی‌کی (مرکب)'**
  String get fertGuideNpkTitle;

  /// No description provided for @fertGuideNpkComposition.
  ///
  /// In fa, this message translates to:
  /// **'ترکیب نایتروجن + فاسفورس + پوتاسیم. نسبت‌ها متفاوت است (مثلاً ۱۵-۱۵-۱۵).'**
  String get fertGuideNpkComposition;

  /// No description provided for @fertGuideNpkTiming.
  ///
  /// In fa, this message translates to:
  /// **'در زمان کشت، جایی که آزمایش خاک کمبود پوتاسیم نشان دهد — در اکثر ولایات افغانستان نادر است.'**
  String get fertGuideNpkTiming;

  /// No description provided for @fertGuideNpkMistakes.
  ///
  /// In fa, this message translates to:
  /// **'مصرف بیش از حد NPK «برای احتیاط» اتلاف پول است: اکثر خاک‌ها نایتروجن و فاسفورس کم دارند نه پوتاسیم.'**
  String get fertGuideNpkMistakes;

  /// No description provided for @fertGuideNpkMarket.
  ///
  /// In fa, this message translates to:
  /// **'کمتر از اوریا/DAP در بازار موجود است؛ موجودی محلی را بررسی کنید.'**
  String get fertGuideNpkMarket;

  /// No description provided for @fertGuideOrganicComposition.
  ///
  /// In fa, this message translates to:
  /// **'کود حیوانی پوسیده یا بقایای محصول: تراکم NPK کم اما ساختار خاک، نگهداری آب و رهاسازی آرام مواد را بهبود می‌بخشد.'**
  String get fertGuideOrganicComposition;

  /// No description provided for @fertGuideOrganicTiming.
  ///
  /// In fa, this message translates to:
  /// **'۱ تا ۳ تن در هر جریب چند هفته پیش از کشت، قبل از شخم اصلی استفاده کنید.'**
  String get fertGuideOrganicTiming;

  /// No description provided for @fertGuideOrganicMistakes.
  ///
  /// In fa, this message translates to:
  /// **'استفاده از کود تازه (پوسیده‌نشده) ریشه‌های جوان را می‌سوزاند و بذر علف‌های هرز می‌آورد.'**
  String get fertGuideOrganicMistakes;

  /// No description provided for @fertGuideOrganicMarket.
  ///
  /// In fa, this message translates to:
  /// **'در مزرعه تولید می‌شود. وابستگی به بازار ندارد.'**
  String get fertGuideOrganicMarket;

  /// No description provided for @soilQuizCta.
  ///
  /// In fa, this message translates to:
  /// **'آزمون شناسایی خاک'**
  String get soilQuizCta;

  /// No description provided for @soilQuizTitle.
  ///
  /// In fa, this message translates to:
  /// **'خاک شما چه نوع است؟'**
  String get soilQuizTitle;

  /// No description provided for @soilQuizQ1.
  ///
  /// In fa, this message translates to:
  /// **'وقتی روی آن آب می‌ریزید، آب...'**
  String get soilQuizQ1;

  /// No description provided for @soilQuizQ1A1.
  ///
  /// In fa, this message translates to:
  /// **'خیلی سریع نفوذ می‌کند'**
  String get soilQuizQ1A1;

  /// No description provided for @soilQuizQ1A2.
  ///
  /// In fa, this message translates to:
  /// **'آرام و یکدست جذب می‌شود'**
  String get soilQuizQ1A2;

  /// No description provided for @soilQuizQ1A3.
  ///
  /// In fa, this message translates to:
  /// **'مدت زیادی روی سطح می‌ماند'**
  String get soilQuizQ1A3;

  /// No description provided for @soilQuizQ2.
  ///
  /// In fa, this message translates to:
  /// **'وقتی یک مشت خاک تر را فشار می‌دهید...'**
  String get soilQuizQ2;

  /// No description provided for @soilQuizQ2A1.
  ///
  /// In fa, this message translates to:
  /// **'فوراً از هم می‌پاشد'**
  String get soilQuizQ2A1;

  /// No description provided for @soilQuizQ2A2.
  ///
  /// In fa, this message translates to:
  /// **'شکل می‌گیرد اما لغزنده و نرم است'**
  String get soilQuizQ2A2;

  /// No description provided for @soilQuizQ2A3.
  ///
  /// In fa, this message translates to:
  /// **'به یک نوار چسبنده می‌چرخد'**
  String get soilQuizQ2A3;

  /// No description provided for @soilQuizQ3.
  ///
  /// In fa, this message translates to:
  /// **'وقتی خشک است حس می‌کنید...'**
  String get soilQuizQ3;

  /// No description provided for @soilQuizQ3A1.
  ///
  /// In fa, this message translates to:
  /// **'بین انگشتان شل و خرد می‌شود'**
  String get soilQuizQ3A1;

  /// No description provided for @soilQuizQ3A2.
  ///
  /// In fa, this message translates to:
  /// **'نرم و پودری است'**
  String get soilQuizQ3A2;

  /// No description provided for @soilQuizQ3A3.
  ///
  /// In fa, this message translates to:
  /// **'سخت و گُلوله‌ای، شکستنش دشوار است'**
  String get soilQuizQ3A3;

  /// No description provided for @soilQuizResultTitle.
  ///
  /// In fa, this message translates to:
  /// **'احتمالاً خاک شما:'**
  String get soilQuizResultTitle;

  /// No description provided for @rotPrinciple1.
  ///
  /// In fa, this message translates to:
  /// **'حبوبات (لوبیا، عدس، رشقه) را پیش از محصولات تشنه به نایتروجن مانند گندم و جواری بکارید. حبوبات نایتروجن را در خاک می‌گذارند.'**
  String get rotPrinciple1;

  /// No description provided for @rotPrinciple2.
  ///
  /// In fa, this message translates to:
  /// **'هیچ‌گاه دو سال پیاپی محصول از یک خانواده را در همان زمین نکارید — آفات و امراض جمع می‌شوند.'**
  String get rotPrinciple2;

  /// No description provided for @rotPrinciple3.
  ///
  /// In fa, this message translates to:
  /// **'محصولات کم‌ریشه را با محصولات عمیق‌ریشه دنبال کنید تا از لایه‌های مختلف خاک بهره بگیرید.'**
  String get rotPrinciple3;

  /// No description provided for @rotPrinciple4.
  ///
  /// In fa, this message translates to:
  /// **'تغذیه‌خوار سنگین → سبک → خاک‌ساز. تناوب کنید تا خاک همیشه فقیر نشود.'**
  String get rotPrinciple4;

  /// No description provided for @rotPrinciple5.
  ///
  /// In fa, this message translates to:
  /// **'برخی جفت‌ها تداخل آلیلوپاتیک شناخته‌شده دارند. مثلاً گندم پس از آفتابگردان معمولاً ضعیف است.'**
  String get rotPrinciple5;

  /// No description provided for @glossaryJeribTerm.
  ///
  /// In fa, this message translates to:
  /// **'جریب'**
  String get glossaryJeribTerm;

  /// No description provided for @glossaryJeribDef.
  ///
  /// In fa, this message translates to:
  /// **'واحد مساحت زمین در افغانستان. ۱ جریب = ۰٫۲ هکتار = ۲٬۰۰۰ متر مربع.'**
  String get glossaryJeribDef;

  /// No description provided for @glossaryHectareTerm.
  ///
  /// In fa, this message translates to:
  /// **'هکتار'**
  String get glossaryHectareTerm;

  /// No description provided for @glossaryHectareDef.
  ///
  /// In fa, this message translates to:
  /// **'واحد متریک مساحت برابر با ۱۰٬۰۰۰ متر مربع یا ۵ جریب.'**
  String get glossaryHectareDef;

  /// No description provided for @glossaryUreaTerm.
  ///
  /// In fa, this message translates to:
  /// **'اوریا'**
  String get glossaryUreaTerm;

  /// No description provided for @glossaryUreaDef.
  ///
  /// In fa, this message translates to:
  /// **'کود دانه‌ای با ۴۶٪ نایتروجن؛ متداول‌ترین منبع نایتروجن در افغانستان.'**
  String get glossaryUreaDef;

  /// No description provided for @glossaryDapTerm.
  ///
  /// In fa, this message translates to:
  /// **'دی‌ای‌پی'**
  String get glossaryDapTerm;

  /// No description provided for @glossaryDapDef.
  ///
  /// In fa, this message translates to:
  /// **'دی‌آمونیوم فاسفیت (۱۸٪ N + ۴۶٪ P2O5)؛ کود استاندارد فاسفورس.'**
  String get glossaryDapDef;

  /// No description provided for @glossaryNpkTerm.
  ///
  /// In fa, this message translates to:
  /// **'ان‌پی‌کی'**
  String get glossaryNpkTerm;

  /// No description provided for @glossaryNpkDef.
  ///
  /// In fa, this message translates to:
  /// **'کود مرکب حاوی نایتروجن، فاسفورس و پوتاسیم.'**
  String get glossaryNpkDef;

  /// No description provided for @glossaryOrganicTerm.
  ///
  /// In fa, this message translates to:
  /// **'کود آلی'**
  String get glossaryOrganicTerm;

  /// No description provided for @glossaryOrganicDef.
  ///
  /// In fa, this message translates to:
  /// **'کود حیوانی پوسیده یا بقایای محصول؛ ساختار خاک و رهاسازی آرام مواد را بهبود می‌بخشد.'**
  String get glossaryOrganicDef;

  /// No description provided for @glossaryRotationTerm.
  ///
  /// In fa, this message translates to:
  /// **'تناوب زراعت'**
  String get glossaryRotationTerm;

  /// No description provided for @glossaryRotationDef.
  ///
  /// In fa, this message translates to:
  /// **'برنامه‌ریزی این که چه محصولی پس از چه محصولی، فصل به فصل، بکارید تا خاک سالم بماند و آفات کم شود.'**
  String get glossaryRotationDef;

  /// No description provided for @glossaryLegumeTerm.
  ///
  /// In fa, this message translates to:
  /// **'حبوبات'**
  String get glossaryLegumeTerm;

  /// No description provided for @glossaryLegumeDef.
  ///
  /// In fa, this message translates to:
  /// **'خانوادهٔ گیاهی (لوبیا، عدس، رشقه) که نایتروجن هوا را از طریق گره‌های ریشه تثبیت می‌کند.'**
  String get glossaryLegumeDef;

  /// No description provided for @glossarySolarHijriTerm.
  ///
  /// In fa, this message translates to:
  /// **'تقویم هجری شمسی'**
  String get glossarySolarHijriTerm;

  /// No description provided for @glossarySolarHijriDef.
  ///
  /// In fa, this message translates to:
  /// **'تقویم رسمی افغانستان؛ سال ۱ برابر است با ۶۲۲ میلادی. DSS از تقویم شمسی به‌صورت اولیه و میلادی در پرانتز استفاده می‌کند.'**
  String get glossarySolarHijriDef;

  /// No description provided for @glossaryClimateZoneTerm.
  ///
  /// In fa, this message translates to:
  /// **'اقلیم'**
  String get glossaryClimateZoneTerm;

  /// No description provided for @glossaryClimateZoneDef.
  ///
  /// In fa, this message translates to:
  /// **'سرد (مناطق مرتفع)، گرم (دشت‌های جنوب/شرق) یا معتدل (اکثر ولایات شمال و مرکز).'**
  String get glossaryClimateZoneDef;

  /// No description provided for @glossarySandyTerm.
  ///
  /// In fa, this message translates to:
  /// **'خاک ریگی'**
  String get glossarySandyTerm;

  /// No description provided for @glossarySandyDef.
  ///
  /// In fa, this message translates to:
  /// **'خاک زبر که آب را سریع تخلیه می‌کند و آب و مواد غذایی کمی نگه می‌دارد.'**
  String get glossarySandyDef;

  /// No description provided for @glossaryLoamyTerm.
  ///
  /// In fa, this message translates to:
  /// **'خاک لومی'**
  String get glossaryLoamyTerm;

  /// No description provided for @glossaryLoamyDef.
  ///
  /// In fa, this message translates to:
  /// **'تعادل ایده‌آل ریگ، سیلت و رس؛ تیره، خرد شونده، آب و مواد را خوب نگه می‌دارد.'**
  String get glossaryLoamyDef;

  /// No description provided for @glossaryClayTerm.
  ///
  /// In fa, this message translates to:
  /// **'خاک رسی'**
  String get glossaryClayTerm;

  /// No description provided for @glossaryClayDef.
  ///
  /// In fa, this message translates to:
  /// **'هنگام تری چسبنده و در خشکی سخت؛ آب و مواد را نگه می‌دارد اما بد تخلیه می‌شود.'**
  String get glossaryClayDef;

  /// No description provided for @glossarySiltyTerm.
  ///
  /// In fa, this message translates to:
  /// **'خاک سیلتی'**
  String get glossarySiltyTerm;

  /// No description provided for @glossarySiltyDef.
  ///
  /// In fa, this message translates to:
  /// **'نرم و لغزنده؛ مواد را خوب نگه می‌دارد اما به‌سادگی متراکم می‌شود.'**
  String get glossarySiltyDef;

  /// No description provided for @insightsTabHistory.
  ///
  /// In fa, this message translates to:
  /// **'تاریخچه'**
  String get insightsTabHistory;

  /// No description provided for @insightsTabAggregate.
  ///
  /// In fa, this message translates to:
  /// **'مجموع'**
  String get insightsTabAggregate;

  /// No description provided for @insightsTabProvince.
  ///
  /// In fa, this message translates to:
  /// **'ولایت'**
  String get insightsTabProvince;

  /// No description provided for @insightsTabBenchmark.
  ///
  /// In fa, this message translates to:
  /// **'مقایسه'**
  String get insightsTabBenchmark;

  /// No description provided for @insightsHistoryEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هنوز پلانی ذخیره نشده.'**
  String get insightsHistoryEmpty;

  /// No description provided for @insightsBenchmarkEmpty.
  ///
  /// In fa, this message translates to:
  /// **'حاصل واقعی را در دفترچه ثبت کنید تا مقایسه دیده شود.'**
  String get insightsBenchmarkEmpty;

  /// No description provided for @insightsTotalFarms.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه‌ها'**
  String get insightsTotalFarms;

  /// No description provided for @insightsTotalArea.
  ///
  /// In fa, this message translates to:
  /// **'مساحت تحت مدیریت'**
  String get insightsTotalArea;

  /// No description provided for @insightsTotalPlans.
  ///
  /// In fa, this message translates to:
  /// **'پلان‌های ذخیره‌شده'**
  String get insightsTotalPlans;

  /// No description provided for @insightsCumulativeUrea.
  ///
  /// In fa, this message translates to:
  /// **'مجموع اوریا'**
  String get insightsCumulativeUrea;

  /// No description provided for @insightsCumulativeDap.
  ///
  /// In fa, this message translates to:
  /// **'مجموع DAP'**
  String get insightsCumulativeDap;

  /// No description provided for @insightsCumulativeOrganic.
  ///
  /// In fa, this message translates to:
  /// **'مجموع کود آلی'**
  String get insightsCumulativeOrganic;

  /// No description provided for @insightsPlansOverTime.
  ///
  /// In fa, this message translates to:
  /// **'پلان‌های ذخیره‌شده در ماه'**
  String get insightsPlansOverTime;

  /// No description provided for @insightsActualYield.
  ///
  /// In fa, this message translates to:
  /// **'حاصل واقعی'**
  String get insightsActualYield;

  /// No description provided for @insightsProvinceOpen.
  ///
  /// In fa, this message translates to:
  /// **'گشودن نمایه'**
  String get insightsProvinceOpen;

  /// No description provided for @insightsProvinceTierSummary.
  ///
  /// In fa, this message translates to:
  /// **'خلاصهٔ مناسبت'**
  String get insightsProvinceTierSummary;

  /// No description provided for @insightsProvinceTopCrops.
  ///
  /// In fa, this message translates to:
  /// **'محصولات اصلی بر اساس مساحت'**
  String get insightsProvinceTopCrops;

  /// No description provided for @settingsNotifications.
  ///
  /// In fa, this message translates to:
  /// **'یادآورهای کشت'**
  String get settingsNotifications;

  /// No description provided for @settingsPinLock.
  ///
  /// In fa, this message translates to:
  /// **'قفل پین'**
  String get settingsPinLock;

  /// No description provided for @settingsExportEvalCsv.
  ///
  /// In fa, this message translates to:
  /// **'صادرات گزارش ارزیابی (CSV)'**
  String get settingsExportEvalCsv;

  /// No description provided for @settingsBackup.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان‌گیری و بازیابی'**
  String get settingsBackup;

  /// No description provided for @settingsAboutBody.
  ///
  /// In fa, this message translates to:
  /// **'سیستم پشتیبانی تصمیم زراعتی — صرفاً محلی برای دهقانان افغان. اثر پایان‌نامهٔ ماستری، پوهنځی کمپیوترساینس کابل پوهنتون.'**
  String get settingsAboutBody;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In fa, this message translates to:
  /// **'پیش‌فرض سیستم'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In fa, this message translates to:
  /// **'روشن'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In fa, this message translates to:
  /// **'تاریک'**
  String get settingsThemeDark;

  /// No description provided for @settingsHighContrast.
  ///
  /// In fa, this message translates to:
  /// **'تضاد بالا'**
  String get settingsHighContrast;

  /// No description provided for @settingsTextScaleNormal.
  ///
  /// In fa, this message translates to:
  /// **'عادی'**
  String get settingsTextScaleNormal;

  /// No description provided for @settingsTextScaleLarge.
  ///
  /// In fa, this message translates to:
  /// **'بزرگ (×۱٫۲)'**
  String get settingsTextScaleLarge;

  /// No description provided for @settingsTextScaleHuge.
  ///
  /// In fa, this message translates to:
  /// **'خیلی بزرگ (×۱٫۵)'**
  String get settingsTextScaleHuge;

  /// No description provided for @onboardingPage1Title.
  ///
  /// In fa, this message translates to:
  /// **'زراعت هوشمند، در جیب شما'**
  String get onboardingPage1Title;

  /// No description provided for @onboardingPage1Body.
  ///
  /// In fa, this message translates to:
  /// **'مقدار کود، تقویم کشت و مشورهٔ تناوب را متناسب با ولایت خود دریافت کنید — کاملاً بدون انترنت.'**
  String get onboardingPage1Body;

  /// No description provided for @onboardingOfflineTitle.
  ///
  /// In fa, this message translates to:
  /// **'بدون انترنت کار می‌کند'**
  String get onboardingOfflineTitle;

  /// No description provided for @onboardingOfflineBody.
  ///
  /// In fa, this message translates to:
  /// **'تمام توصیه‌ها، داده‌ها و چارت‌ها روی تلفن شما ذخیره است. در مزرعه به انترنت نیاز ندارید.'**
  String get onboardingOfflineBody;

  /// No description provided for @onboardingPage2Title.
  ///
  /// In fa, this message translates to:
  /// **'نخستین مزرعهٔ خود را اضافه کنید'**
  String get onboardingPage2Title;

  /// No description provided for @onboardingPage2Body.
  ///
  /// In fa, this message translates to:
  /// **'ولایت، مساحت و نوع خاک را وارد کنید تا هر توصیه برای آن مزرعه شخصی‌سازی شود.'**
  String get onboardingPage2Body;

  /// No description provided for @onboardingPage3Title.
  ///
  /// In fa, this message translates to:
  /// **'زبان خود را انتخاب کنید'**
  String get onboardingPage3Title;

  /// No description provided for @onboardingPage3Body.
  ///
  /// In fa, this message translates to:
  /// **'دری، پشتو یا انگلیسی. هر زمان از تنظیمات می‌توانید عوض کنید.'**
  String get onboardingPage3Body;

  /// No description provided for @onboardingNext.
  ///
  /// In fa, this message translates to:
  /// **'بعدی'**
  String get onboardingNext;

  /// No description provided for @onboardingSkip.
  ///
  /// In fa, this message translates to:
  /// **'رد کردن'**
  String get onboardingSkip;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In fa, this message translates to:
  /// **'شروع کنیم'**
  String get onboardingGetStarted;

  /// No description provided for @plannerMissingCrop.
  ///
  /// In fa, this message translates to:
  /// **'لطفاً یک محصول را انتخاب کنید.'**
  String get plannerMissingCrop;

  /// No description provided for @plannerMissingArea.
  ///
  /// In fa, this message translates to:
  /// **'لطفاً مساحت زمین بزرگتر از صفر را وارد کنید.'**
  String get plannerMissingArea;

  /// No description provided for @plannerMissingClimate.
  ///
  /// In fa, this message translates to:
  /// **'لطفاً منطقهٔ اقلیمی را انتخاب کنید (یا با انتخاب ولایت به‌طور خودکار پر شود).'**
  String get plannerMissingClimate;

  /// No description provided for @plannerRequired.
  ///
  /// In fa, this message translates to:
  /// **'ضروری'**
  String get plannerRequired;

  /// No description provided for @pinPromptTitle.
  ///
  /// In fa, this message translates to:
  /// **'پین را وارد کنید'**
  String get pinPromptTitle;

  /// No description provided for @pinPromptBody.
  ///
  /// In fa, this message translates to:
  /// **'این بخش با پین محافظت شده است.'**
  String get pinPromptBody;

  /// No description provided for @pinLabel.
  ///
  /// In fa, this message translates to:
  /// **'پین (۴ تا ۶ رقم)'**
  String get pinLabel;

  /// No description provided for @pinUnlock.
  ///
  /// In fa, this message translates to:
  /// **'بازکردن'**
  String get pinUnlock;

  /// No description provided for @pinIncorrect.
  ///
  /// In fa, this message translates to:
  /// **'پین اشتباه است'**
  String get pinIncorrect;

  /// No description provided for @pinSetTitle.
  ///
  /// In fa, this message translates to:
  /// **'تنظیم پین'**
  String get pinSetTitle;

  /// No description provided for @pinSet.
  ///
  /// In fa, this message translates to:
  /// **'پین تنظیم شد'**
  String get pinSet;

  /// No description provided for @notificationsTitle.
  ///
  /// In fa, this message translates to:
  /// **'یادآورها'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هیچ یادآوری ثبت نشده.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsClear.
  ///
  /// In fa, this message translates to:
  /// **'پاک‌سازی تاریخچه'**
  String get notificationsClear;

  /// No description provided for @notificationsStatusScheduled.
  ///
  /// In fa, this message translates to:
  /// **'زمان‌بندی شده'**
  String get notificationsStatusScheduled;

  /// No description provided for @notificationsStatusDelivered.
  ///
  /// In fa, this message translates to:
  /// **'تحویل داده شد'**
  String get notificationsStatusDelivered;

  /// No description provided for @notificationsStatusDismissed.
  ///
  /// In fa, this message translates to:
  /// **'رد شد'**
  String get notificationsStatusDismissed;

  /// No description provided for @notificationsKindSowOpensSoon.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت به‌زودی باز می‌شود'**
  String get notificationsKindSowOpensSoon;

  /// No description provided for @notificationsKindSowOpensToday.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت امروز باز است'**
  String get notificationsKindSowOpensToday;

  /// No description provided for @notificationsKindSowClosesSoon.
  ///
  /// In fa, this message translates to:
  /// **'زمان کشت به‌زودی بسته می‌شود'**
  String get notificationsKindSowClosesSoon;

  /// No description provided for @notificationsKindHarvestStarts.
  ///
  /// In fa, this message translates to:
  /// **'زمان برداشت آغاز می‌شود'**
  String get notificationsKindHarvestStarts;

  /// No description provided for @backupBlurb.
  ///
  /// In fa, this message translates to:
  /// **'مزرعه‌ها، یادداشت‌ها و پلان‌های ذخیره‌شده را به‌صورت فایل JSON صادر کنید. برای انتقال به دستگاه دیگر از بازیابی استفاده کنید.'**
  String get backupBlurb;

  /// No description provided for @backupExport.
  ///
  /// In fa, this message translates to:
  /// **'صادرات پشتیبان (JSON)'**
  String get backupExport;

  /// No description provided for @backupRestore.
  ///
  /// In fa, this message translates to:
  /// **'بازیابی از JSON'**
  String get backupRestore;

  /// No description provided for @backupPasteTitle.
  ///
  /// In fa, this message translates to:
  /// **'JSON پشتیبان را بچسبانید'**
  String get backupPasteTitle;

  /// No description provided for @backupPasteHint.
  ///
  /// In fa, this message translates to:
  /// **'محتوای فایل پشتیبان خود را اینجا بچسبانید.'**
  String get backupPasteHint;

  /// No description provided for @backupRestored.
  ///
  /// In fa, this message translates to:
  /// **'پشتیبان بازیابی شد'**
  String get backupRestored;

  /// No description provided for @backupRestoreFailed.
  ///
  /// In fa, this message translates to:
  /// **'بازیابی ناکام شد'**
  String get backupRestoreFailed;

  /// No description provided for @recoSourceTag.
  ///
  /// In fa, this message translates to:
  /// **'توصیه · {sourceKey}'**
  String recoSourceTag(String sourceKey);

  /// No description provided for @recoHeroTitle.
  ///
  /// In fa, this message translates to:
  /// **'{areaJerib} جریب {cropName} بکارید'**
  String recoHeroTitle(String areaJerib, String cropName);

  /// No description provided for @recoHeroSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'برای هدف {targetTPerHa} تن/هکتار در خاک {soilName} پس از {prevCrop}.'**
  String recoHeroSubtitle(
    String targetTPerHa,
    String soilName,
    String prevCrop,
  );

  /// No description provided for @recoBestSown.
  ///
  /// In fa, this message translates to:
  /// **'بهترین کشت'**
  String get recoBestSown;

  /// No description provided for @recoHarvest.
  ///
  /// In fa, this message translates to:
  /// **'برداشت'**
  String get recoHarvest;

  /// No description provided for @recoFertilizerSplitDose.
  ///
  /// In fa, this message translates to:
  /// **'{count} بوری · ۱/۲ هنگام کشت، ۱/۲ هنگام پنجه‌زنی'**
  String recoFertilizerSplitDose(String count);

  /// No description provided for @recoFertilizerAtSowing.
  ///
  /// In fa, this message translates to:
  /// **'{count} بوری · همه هنگام کشت، مخلوط شده'**
  String recoFertilizerAtSowing(String count);

  /// No description provided for @recoOrganicSpread.
  ///
  /// In fa, this message translates to:
  /// **'پیش از قلبه پخش شود · کود حیوانی یا کمپوست'**
  String get recoOrganicSpread;

  /// No description provided for @recoSeedDrillRecommended.
  ///
  /// In fa, this message translates to:
  /// **'با دستگاه (توصیه). برای پاش دستی {broadcastKg} کیلو/جریب.'**
  String recoSeedDrillRecommended(String broadcastKg);

  /// No description provided for @actionPrint.
  ///
  /// In fa, this message translates to:
  /// **'چاپ'**
  String get actionPrint;

  /// No description provided for @plantNowMonthHeader.
  ///
  /// In fa, this message translates to:
  /// **'سال {year}'**
  String plantNowMonthHeader(String year);

  /// No description provided for @plantNowOpenWindowsCount.
  ///
  /// In fa, this message translates to:
  /// **'{count} حاصل با دوره کشت باز · مرتب بر اساس تولید ولایتی'**
  String plantNowOpenWindowsCount(String count);

  /// No description provided for @bestProvinceCropsRanked.
  ///
  /// In fa, this message translates to:
  /// **'{count} حاصل رتبه‌بندی شده'**
  String bestProvinceCropsRanked(String count);

  /// No description provided for @rotationAfterCropLabel.
  ///
  /// In fa, this message translates to:
  /// **'پس از این حاصل'**
  String get rotationAfterCropLabel;

  /// No description provided for @rotationCandidatesEvaluated.
  ///
  /// In fa, this message translates to:
  /// **'{count} کاندید بر اساس قواعد فاو'**
  String rotationCandidatesEvaluated(String count);

  /// No description provided for @planHubFeaturedTagline.
  ///
  /// In fa, this message translates to:
  /// **'پیشنهاد'**
  String get planHubFeaturedTagline;

  /// No description provided for @planHubFeaturedCta.
  ///
  /// In fa, this message translates to:
  /// **'برای {farmName} پلان بسازید'**
  String planHubFeaturedCta(String farmName);

  /// No description provided for @soilSandyShort.
  ///
  /// In fa, this message translates to:
  /// **'ریگی'**
  String get soilSandyShort;

  /// No description provided for @soilLoamyShort.
  ///
  /// In fa, this message translates to:
  /// **'لومی'**
  String get soilLoamyShort;

  /// No description provided for @soilClayShort.
  ///
  /// In fa, this message translates to:
  /// **'رسی'**
  String get soilClayShort;

  /// No description provided for @soilSiltyShort.
  ///
  /// In fa, this message translates to:
  /// **'سیلتی'**
  String get soilSiltyShort;

  /// No description provided for @planHubFertilizerDesc.
  ///
  /// In fa, this message translates to:
  /// **'پلان کود بر اساس خاک و حاصل شما'**
  String get planHubFertilizerDesc;

  /// No description provided for @planHubRotationDesc.
  ///
  /// In fa, this message translates to:
  /// **'بعد چه بکارم — بر بنیاد قواعد فاو'**
  String get planHubRotationDesc;

  /// No description provided for @planHubPlantNowDesc.
  ///
  /// In fa, this message translates to:
  /// **'حاصلاتی که این هفته باز هستند'**
  String get planHubPlantNowDesc;

  /// No description provided for @planHubBestForProvinceDesc.
  ///
  /// In fa, this message translates to:
  /// **'بهترین حاصلات برای ولایت شما'**
  String get planHubBestForProvinceDesc;

  /// No description provided for @farmsListSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'{n} مزرعه · {area} جریب'**
  String farmsListSubtitle(int n, String area);

  /// No description provided for @farmActiveBadge.
  ///
  /// In fa, this message translates to:
  /// **'فعال'**
  String get farmActiveBadge;

  /// No description provided for @farmLastActivity.
  ///
  /// In fa, this message translates to:
  /// **'آخرین فعالیت'**
  String get farmLastActivity;

  /// No description provided for @farmLastActivityNone.
  ///
  /// In fa, this message translates to:
  /// **'هنوز فعالیتی نیست'**
  String get farmLastActivityNone;

  /// No description provided for @farmLastActivityRelative.
  ///
  /// In fa, this message translates to:
  /// **'{relative}'**
  String farmLastActivityRelative(String relative);

  /// No description provided for @soilPillCaption.
  ///
  /// In fa, this message translates to:
  /// **'خاک'**
  String get soilPillCaption;

  /// No description provided for @knowledgeHubMonoCaption.
  ///
  /// In fa, this message translates to:
  /// **'MAIL · FAO'**
  String get knowledgeHubMonoCaption;

  /// No description provided for @knowledgeSearchHint.
  ///
  /// In fa, this message translates to:
  /// **'جست‌وجوی حاصلات، اصطلاحات…'**
  String get knowledgeSearchHint;

  /// No description provided for @cropDetailTabCalendar.
  ///
  /// In fa, this message translates to:
  /// **'تقویم'**
  String get cropDetailTabCalendar;

  /// No description provided for @cropDetailTabFertilizer.
  ///
  /// In fa, this message translates to:
  /// **'کود'**
  String get cropDetailTabFertilizer;

  /// No description provided for @cropDetailTabProduction.
  ///
  /// In fa, this message translates to:
  /// **'تولید'**
  String get cropDetailTabProduction;

  /// No description provided for @cropDetailTabRotation.
  ///
  /// In fa, this message translates to:
  /// **'تناوب'**
  String get cropDetailTabRotation;

  /// No description provided for @cropDetailMiniGanttCaption.
  ///
  /// In fa, this message translates to:
  /// **'تقویم هجری شمسی'**
  String get cropDetailMiniGanttCaption;

  /// No description provided for @cropDetailSowWindow.
  ///
  /// In fa, this message translates to:
  /// **'دوره کشت'**
  String get cropDetailSowWindow;

  /// No description provided for @cropDetailHarvestWindow.
  ///
  /// In fa, this message translates to:
  /// **'دوره برداشت'**
  String get cropDetailHarvestWindow;

  /// No description provided for @cropDetailMapCaption.
  ///
  /// In fa, this message translates to:
  /// **'ولایات تولیدکننده'**
  String get cropDetailMapCaption;

  /// No description provided for @insightsSowingWindowsTitle.
  ///
  /// In fa, this message translates to:
  /// **'دوره‌های کشت سالانه'**
  String get insightsSowingWindowsTitle;

  /// No description provided for @insightsSowingWindowsLegendSow.
  ///
  /// In fa, this message translates to:
  /// **'کشت'**
  String get insightsSowingWindowsLegendSow;

  /// No description provided for @insightsSowingWindowsLegendHarvest.
  ///
  /// In fa, this message translates to:
  /// **'برداشت'**
  String get insightsSowingWindowsLegendHarvest;

  /// No description provided for @insightsSowingWindowsNow.
  ///
  /// In fa, this message translates to:
  /// **'اکنون'**
  String get insightsSowingWindowsNow;

  /// No description provided for @notificationsGroupToday.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get notificationsGroupToday;

  /// No description provided for @notificationsGroupThisWeek.
  ///
  /// In fa, this message translates to:
  /// **'این هفته'**
  String get notificationsGroupThisWeek;

  /// No description provided for @notificationsGroupEarlier.
  ///
  /// In fa, this message translates to:
  /// **'پیشتر'**
  String get notificationsGroupEarlier;

  /// No description provided for @settingsGroupPreferences.
  ///
  /// In fa, this message translates to:
  /// **'ترجیحات'**
  String get settingsGroupPreferences;

  /// No description provided for @settingsGroupNotificationsSecurity.
  ///
  /// In fa, this message translates to:
  /// **'اعلان‌ها و امنیت'**
  String get settingsGroupNotificationsSecurity;

  /// No description provided for @settingsGroupData.
  ///
  /// In fa, this message translates to:
  /// **'داده‌ها'**
  String get settingsGroupData;

  /// No description provided for @settingsAppVersionCaption.
  ///
  /// In fa, this message translates to:
  /// **'v1.0 · MAIL · FAO'**
  String get settingsAppVersionCaption;

  /// No description provided for @settingsAboutAuthor.
  ///
  /// In fa, this message translates to:
  /// **'نویسنده'**
  String get settingsAboutAuthor;

  /// No description provided for @settingsAboutInstitution.
  ///
  /// In fa, this message translates to:
  /// **'نهاد'**
  String get settingsAboutInstitution;

  /// No description provided for @settingsAboutVersion.
  ///
  /// In fa, this message translates to:
  /// **'نسخه'**
  String get settingsAboutVersion;

  /// No description provided for @settingsAboutMethodology.
  ///
  /// In fa, this message translates to:
  /// **'پیشنهادها بر اساس جداول اگرانومیکی، جنتری کشت، تولید و سطح، و واردات کود وزارت زراعت، آبیاری و مالداری (MAIL)، همراه با راهنماهای منطقه‌بندی اگرواکولوژیک و اطلس خاک FAO تنظیم شده‌اند. موتور قواعد DSS قطعی است و کاملاً روی دستگاه اجرا می‌شود.'**
  String get settingsAboutMethodology;

  /// No description provided for @settingsPinChange.
  ///
  /// In fa, this message translates to:
  /// **'تغییر PIN'**
  String get settingsPinChange;

  /// No description provided for @settingsPinSetHint.
  ///
  /// In fa, this message translates to:
  /// **'برنامه از این پس هنگام راه‌اندازی این PIN را خواهد خواست.'**
  String get settingsPinSetHint;

  /// No description provided for @settingsClearEvalLog.
  ///
  /// In fa, this message translates to:
  /// **'پاک‌سازی گزارش ارزیابی'**
  String get settingsClearEvalLog;

  /// No description provided for @settingsClearEvalLogConfirm.
  ///
  /// In fa, this message translates to:
  /// **'همهٔ رویدادهای ارزیابی ثبت‌شده حذف شود؟'**
  String get settingsClearEvalLogConfirm;

  /// No description provided for @settingsClearEvalLogDone.
  ///
  /// In fa, this message translates to:
  /// **'گزارش ارزیابی پاک شد.'**
  String get settingsClearEvalLogDone;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In fa, this message translates to:
  /// **'برای خروج دوباره بازگشت را فشار دهید.'**
  String get pressBackAgainToExit;

  /// No description provided for @todayRecentActivity.
  ///
  /// In fa, this message translates to:
  /// **'فعالیت اخیر'**
  String get todayRecentActivity;

  /// No description provided for @todayRecentActivityEmpty.
  ///
  /// In fa, this message translates to:
  /// **'هنوز فعالیتی ثبت نشده. از «ثبت فعالیت» استفاده کنید.'**
  String get todayRecentActivityEmpty;

  /// No description provided for @todayRecentActivityPlanted.
  ///
  /// In fa, this message translates to:
  /// **'{crop} کاشته شد'**
  String todayRecentActivityPlanted(String crop);

  /// No description provided for @knowledgeSearchEmpty.
  ///
  /// In fa, this message translates to:
  /// **'نتیجه‌ای یافت نشد.'**
  String get knowledgeSearchEmpty;

  /// No description provided for @knowledgeSearchTypeCrop.
  ///
  /// In fa, this message translates to:
  /// **'محصول'**
  String get knowledgeSearchTypeCrop;

  /// No description provided for @knowledgeSearchTypeGlossary.
  ///
  /// In fa, this message translates to:
  /// **'واژه‌نامه'**
  String get knowledgeSearchTypeGlossary;

  /// No description provided for @notificationsGroupUpcoming.
  ///
  /// In fa, this message translates to:
  /// **'پیش‌رو'**
  String get notificationsGroupUpcoming;

  /// No description provided for @notificationsRelativeToday.
  ///
  /// In fa, this message translates to:
  /// **'امروز'**
  String get notificationsRelativeToday;

  /// No description provided for @notificationsRelativeInDays.
  ///
  /// In fa, this message translates to:
  /// **'تا {count} روز'**
  String notificationsRelativeInDays(String count);

  /// No description provided for @notificationsRelativeInWeeks.
  ///
  /// In fa, this message translates to:
  /// **'تا {count} هفته'**
  String notificationsRelativeInWeeks(String count);

  /// No description provided for @notificationsRelativeInMonths.
  ///
  /// In fa, this message translates to:
  /// **'تا {count} ماه'**
  String notificationsRelativeInMonths(String count);

  /// No description provided for @notificationsRelativeAgoDays.
  ///
  /// In fa, this message translates to:
  /// **'{count} روز قبل'**
  String notificationsRelativeAgoDays(String count);
}

class _AppL10nDelegate extends LocalizationsDelegate<AppL10n> {
  const _AppL10nDelegate();

  @override
  Future<AppL10n> load(Locale locale) {
    return SynchronousFuture<AppL10n>(lookupAppL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa', 'ps'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppL10nDelegate old) => false;
}

AppL10n lookupAppL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppL10nEn();
    case 'fa':
      return AppL10nFa();
    case 'ps':
      return AppL10nPs();
  }

  throw FlutterError(
    'AppL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
