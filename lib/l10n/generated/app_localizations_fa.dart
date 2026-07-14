// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppL10nFa extends AppL10n {
  AppL10nFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'سیستم پشتیبانی تصمیم زراعتی';

  @override
  String get today => 'امروز';

  @override
  String get plan => 'پلان';

  @override
  String get farms => 'مزرعه‌ها';

  @override
  String get knowledge => 'دانش';

  @override
  String get insights => 'بررسی‌ها';

  @override
  String get languagePicker => 'زبان';

  @override
  String get languageDari => 'دری';

  @override
  String get languagePashto => 'پښتو';

  @override
  String get languageEnglish => 'English';

  @override
  String get helloDss => 'خوش آمدید به سیستم پشتیبانی تصمیم زراعتی';

  @override
  String get unitJerib => 'جریب';

  @override
  String get unitHectare => 'هکتار';

  @override
  String get unitKilogram => 'کیلوگرام';

  @override
  String get unitKilogramShort => 'کگ';

  @override
  String get unitTon => 'تن';

  @override
  String get unitTonsPerHectare => 'تن/هکتار';

  @override
  String get unitKilogramsPerJerib => 'کگ/جریب';

  @override
  String get dateTodayLabel => 'امروز';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeHighContrast => 'تباین بلند';

  @override
  String get themeFollowSystem => 'پیروی از سیستم';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsTheme => 'ظاهر';

  @override
  String get settingsLargeText => 'متن بزرگ';

  @override
  String get settingsAbout => 'درباره';

  @override
  String get todayGreeting => 'سلام';

  @override
  String get todayActiveFarmLabel => 'مزرعه فعال';

  @override
  String get todaySwitchFarm => 'تغییر مزرعه';

  @override
  String get todayNoActiveFarm => 'هیچ مزرعه‌ای انتخاب نشده';

  @override
  String get todayEmptyNoFarmsTitle => 'هیچ مزرعه‌ای ثبت نشده';

  @override
  String get todayEmptyNoFarmsBody => 'برای شروع، مزرعه خود را ثبت کنید.';

  @override
  String get todayEmptyAddFirstFarmCta => 'ثبت اولین مزرعه';

  @override
  String get todayAreaLabel => 'مساحت';

  @override
  String get todaySoilLabel => 'خاک';

  @override
  String get todayNowGrowing => 'در حال کشت';

  @override
  String get todayDaysIn => 'روز کشت شده';

  @override
  String get todaySeeAll => 'همه';

  @override
  String get todayDays => 'روز';

  @override
  String get todayClosingSoon => 'به‌زودی بسته می‌شود';

  @override
  String get todayWindowOpen => 'باز برای کشت';

  @override
  String get seasonSpring => 'بهار';

  @override
  String get seasonSummer => 'تابستان';

  @override
  String get seasonAutumn => 'پاییز';

  @override
  String get seasonWinter => 'زمستان';

  @override
  String get seasonSowingTag => 'فصل کشت';

  @override
  String get todayWhatToPlantThisWeek => 'این هفته چه چیزی می‌توانم بکارم؟';

  @override
  String get todayNoOpenWindows => 'هیچ زراعتی در این هفته باز نیست';

  @override
  String get todayUpcomingEvents => 'رویدادهای پیش‌رو (۱۴ روز آینده)';

  @override
  String get todayNoUpcoming => 'هیچ رویداد پیش‌رویی نیست';

  @override
  String get todayContinueLastPlan => 'ادامه آخرین پلان';

  @override
  String get todayQuickNewPlan => 'پلان جدید';

  @override
  String get todayQuickLogActivity => 'ثبت فعالیت';

  @override
  String get todayQuickAddFarm => 'ثبت مزرعه';

  @override
  String get todayTipOfTheDay => 'نکته روز';

  @override
  String todaySowOpensInDays(int days) {
    return '$days روز تا باز شدن کشت';
  }

  @override
  String todaySowClosesInDays(int days) {
    return '$days روز تا بسته شدن کشت';
  }

  @override
  String todayHarvestInDays(int days) {
    return '$days روز تا برداشت';
  }

  @override
  String get todaySowingOpenNow => 'حالا باز است';

  @override
  String get todaySowingClosing => 'در حال بسته شدن';

  @override
  String get tipRotateLegumes =>
      'بقولات را پیش از غلات بکارید تا حاصلخیزی خاک بهتر شود.';

  @override
  String get tipObserveSoilColor =>
      'رنگ خاک نشان‌دهنده مواد آلی است؛ هر چه تیره‌تر، حاصلخیزتر.';

  @override
  String get tipMulchAgainstHeat =>
      'در گرما پوشش گیاهی روی خاک بگذارید تا رطوبت حفظ شود.';

  @override
  String get tipDeepBeforeShallow =>
      'گیاهان عمیق‌ریشه را پیش از کم‌ریشه بکارید.';

  @override
  String get tipDoNotPlantSameFamily =>
      'از کاشتن دوباره گیاه از یک خانواده روی همان زمین خودداری کنید.';

  @override
  String get plannerTitle => 'پلان‌گذار کود';

  @override
  String get plannerCropLabel => 'محصول';

  @override
  String get plannerCropSearchHint => 'جستجوی محصول';

  @override
  String get plannerAreaLabel => 'اندازه زمین';

  @override
  String get plannerProvinceLabel => 'ولایت';

  @override
  String get plannerSoilLabel => 'نوع خاک';

  @override
  String get plannerSoilHelpTitle => 'تشخیص نوع خاک';

  @override
  String get plannerSoilHelpBody =>
      'ریگی: زبر، آب به سرعت می‌رود. لومی: تیره، نرم، با فشار شکل می‌گیرد. رسی: چسبنده، در خشکی سخت می‌شود. سیلتی: نرم و لغزنده.';

  @override
  String get plannerPreviousCropLabel => 'محصول قبلی (اختیاری)';

  @override
  String get plannerPreviousCropNone => 'هیچ / مطمئن نیستم';

  @override
  String get plannerYieldGoalLabel => 'هدف حاصل';

  @override
  String get plannerYieldGoalLow => 'کم';

  @override
  String get plannerYieldGoalAverage => 'میانگین ولایتی';

  @override
  String get plannerYieldGoalPlus20 => '+۲۰٪';

  @override
  String get plannerYieldGoalPlus40 => '+۴۰٪';

  @override
  String get plannerClimateLabel => 'اقلیم';

  @override
  String get plannerClimateCold => 'سرد';

  @override
  String get plannerClimateWarm => 'گرم';

  @override
  String get plannerClimateTemperate => 'معتدل';

  @override
  String get plannerGenerate => 'تولید پلان';

  @override
  String get plannerNoFarmHint => 'یا فورم را به‌صورت دستی پر کنید';

  @override
  String get plannerSaved => 'پلان ذخیره شد';

  @override
  String get plannerSaveFailed => 'ذخیره پلان ناکام شد';

  @override
  String get recFertilizerTitle => 'مقدار کود';

  @override
  String get recSeedTitle => 'میزان تخم';

  @override
  String get recCalendarTitle => 'زمان کشت';

  @override
  String get recBenchmarkTitle => 'مقایسه حاصل';

  @override
  String get recRotationTitle => 'بازخورد تناوب';

  @override
  String get recMarketTitle => 'وضعیت بازار';

  @override
  String get recWarningsTitle => 'یادداشت‌ها و هشدارها';

  @override
  String get recCitationsTitle => 'منابع';

  @override
  String get recFertilizerUrea => 'اوریا';

  @override
  String get recFertilizerDap => 'دی ای پی';

  @override
  String get recFertilizerOrganic => 'کود آلی';

  @override
  String get recPerJerib => 'فی جریب';

  @override
  String get recTotal => 'مجموع';

  @override
  String get recSeedDrill => 'خط‌کشت';

  @override
  String get recSeedBroadcast => 'پاش‌کشت';

  @override
  String get recCalendarBefore => 'زمان کشت بعداً باز می‌شود';

  @override
  String get recCalendarOpen => 'زمان کشت باز است';

  @override
  String get recCalendarClosing => 'زمان کشت در حال بسته شدن است';

  @override
  String get recCalendarClosed => 'زمان کشت برای امسال بسته شده';

  @override
  String get recCalendarNoData => 'اطلاعات تقویم برای این محصول موجود نیست';

  @override
  String get recBenchmarkProvincial => 'میانگین ولایتی';

  @override
  String get recBenchmarkNational => 'میانگین ملی';

  @override
  String get recBenchmarkTarget => 'هدف شما';

  @override
  String recRotationScore(int score) {
    return 'نمره تناوب: $score';
  }

  @override
  String recMarketBody(String year) {
    return 'اوریا و دی‌ای‌پی بر اساس واردات وزارت زراعت در سال 1$year در بازار افغانستان به فراوانی موجود بوده‌اند.';
  }

  @override
  String get actionSavePlan => 'ذخیره پلان';

  @override
  String get actionExportPdf => 'صادرات PDF';

  @override
  String get actionScheduleReminders => 'تنظیم یادآور';

  @override
  String get actionShare => 'اشتراک‌گذاری';

  @override
  String get actionFutureFeature => 'در فاز بعدی اضافه می‌شود';

  @override
  String get remindersScheduled => 'یادآورها برای این پلان تنظیم شد';

  @override
  String get remindersNeedFarm =>
      'برای تنظیم یادآور، اول پلان را در یک مزرعه ذخیره کنید';

  @override
  String get remindersNoCalendarData =>
      'برای این محصول معلومات تقویمی وجود ندارد — یادآور ممکن نیست';

  @override
  String get remindersDisabled => 'اعلان‌ها در تنظیمات غیرفعال است';

  @override
  String get warningNoAgronomicData =>
      'اطلاعات اگرانومیکی برای این محصول موجود نیست.';

  @override
  String warningAboveProvincialP90(String target, String p90) {
    return 'هدف شما ($target تن/هکتار) از مرز p90 ولایتی ($p90 تن/هکتار) بالاتر است.';
  }

  @override
  String get warningRequiresExpertReview =>
      'این قاعده نیاز به بررسی متخصص زراعت دارد.';

  @override
  String get warningRotationFromHeuristic =>
      'قاعدهٔ مشخص یافت نشد — نمره از منطق خانواده محصول گرفته شد.';

  @override
  String get warningNoCalendarData => 'اطلاعات تقویم این محصول کامل نیست.';

  @override
  String get warningNoTodayProvided => 'تاریخ امروز تنظیم نشده.';

  @override
  String get warningNoProductionData => 'اطلاعات تولید ولایتی در دسترس نیست.';

  @override
  String get rotationReasonHeuristicSameFamily =>
      'همان خانواده — از کاشت پشت سر هم خودداری کنید.';

  @override
  String get rotationReasonHeuristicNeutral =>
      'قاعدهٔ خاصی نیست؛ خنثی در نظر گرفته می‌شود.';

  @override
  String get rotationReasonExplicit => 'قاعدهٔ صریح تناوب اعمال شد.';

  @override
  String get labelFromHeuristic => 'از منطق خانواده';

  @override
  String get planHubTitle => 'پلان';

  @override
  String get planTabFertilizer => 'کود';

  @override
  String get planTabRotation => 'تناوب';

  @override
  String get planTabPlantNow => 'اکنون بکارید';

  @override
  String get planTabBestForProvince => 'بهترین برای ولایت';

  @override
  String get rotationAdvisorTitle => 'مشاور تناوب زراعت';

  @override
  String get rotationAdvisorPreviousLabel => 'آخرین محصول کاشته شده';

  @override
  String get rotationAdvisorEmpty =>
      'یک محصول را انتخاب کنید تا جانشینان پیشنهادی نمایش داده شود.';

  @override
  String get rotationAdvisorScoreExcellent => 'تناوب عالی';

  @override
  String get rotationAdvisorScoreGood => 'تناوب خوب';

  @override
  String get rotationAdvisorScoreNeutral => 'خنثی';

  @override
  String get rotationAdvisorScoreCaution => 'احتیاط';

  @override
  String get rotationAdvisorScoreAvoid => 'اجتناب کنید';

  @override
  String get plantNowTitle => 'حالا چه بکارم؟';

  @override
  String get plantNowEmpty => 'امروز هیچ محصولی پنجره کشت باز ندارد.';

  @override
  String get plantNowOpenPlanner => 'گشودن پلان‌گذار';

  @override
  String get bestForProvinceTitle => 'بهترین محصولات برای ولایت من';

  @override
  String get bestForProvinceEmpty => 'اطلاعات تولید برای این ولایت موجود نیست.';

  @override
  String get bestTierExcellent => 'عالی';

  @override
  String get bestTierGood => 'خوب';

  @override
  String get bestTierPossible => 'ممکن';

  @override
  String get bestTierNotRecommended => 'توصیه نمی‌شود';

  @override
  String bestProvincialShare(String share) {
    return '$share٪ از تولید ولایتی';
  }

  @override
  String get todayEmptySeedDemoFarm => 'یا یک مزرعه نمایشی اضافه کنید';

  @override
  String get farmsAddCta => 'ثبت مزرعه';

  @override
  String get farmsAddFirstCta => 'ثبت اولین مزرعه';

  @override
  String get farmsEmptyTitle => 'هنوز مزرعه‌ای ثبت نشده';

  @override
  String get farmsEmptyBody =>
      'یک مزرعه اضافه کنید تا پلان‌ها، یادداشت‌ها و حاصل را پیگیری کنید.';

  @override
  String get farmEditTitle => 'ویرایش مزرعه';

  @override
  String get farmNameLabel => 'نام مزرعه';

  @override
  String get farmNotesLabel => 'یادداشت (اختیاری)';

  @override
  String get farmRequired => 'لازم است';

  @override
  String get farmAreaInvalid => 'یک عدد مثبت وارد کنید';

  @override
  String get farmSave => 'ذخیره';

  @override
  String get farmSaved => 'مزرعه ذخیره شد';

  @override
  String get farmSaveFailed => 'ذخیره مزرعه ناکام شد';

  @override
  String get farmDelete => 'حذف';

  @override
  String get farmDeleteConfirmTitle => 'مزرعه حذف شود؟';

  @override
  String get farmDeleteConfirmBody =>
      'این کار مزرعه، یادداشت‌ها و پلان‌های ذخیره شده آن را حذف می‌کند. قابل بازگشت نیست.';

  @override
  String get farmNotFound => 'مزرعه پیدا نشد';

  @override
  String get farmTabOverview => 'مرور';

  @override
  String get farmTabDiary => 'دفترچه';

  @override
  String get farmTabPlans => 'پلان‌ها';

  @override
  String get farmTabNotes => 'یادداشت‌ها';

  @override
  String get farmStatSavedPlans => 'پلان‌های ذخیره شده';

  @override
  String get farmStatAvgYield => 'میانگین حاصل واقعی';

  @override
  String get diaryAddTitle => 'ثبت فعالیت';

  @override
  String get diaryEditTitle => 'ویرایش فعالیت';

  @override
  String get diaryEmpty => 'هیچ فعالیتی ثبت نشده.';

  @override
  String get diaryPlantedOnLabel => 'تاریخ کاشت';

  @override
  String get diaryExpectedHarvestOnLabel => 'زمان مورد انتظار برداشت (اختیاری)';

  @override
  String get diaryActualYieldLabel => 'حاصل واقعی';

  @override
  String get diaryActualYieldHint => 'بعد از برداشت پر کنید';

  @override
  String get diaryDatePickHint => 'برای انتخاب تاریخ ضربه بزنید';

  @override
  String get diaryYieldInvalid => 'صفر یا یک عدد مثبت وارد کنید';

  @override
  String get diarySaved => 'ثبت شد';

  @override
  String get diarySaveFailed => 'ثبت ناکام شد';

  @override
  String get plansEmpty => 'هیچ پلانی برای این مزرعه ذخیره نشده.';

  @override
  String get notesHint =>
      'یادداشت‌های آزاد دربارهٔ این مزرعه — به‌صورت خودکار ذخیره می‌شود.';

  @override
  String get notesSaving => 'در حال ذخیره...';

  @override
  String get actionEdit => 'ویرایش';

  @override
  String get actionDuplicate => 'تکرار';

  @override
  String get actionDelete => 'حذف';

  @override
  String get knowledgeCropCatalog => 'کتابچهٔ محصولات';

  @override
  String get knowledgeFertilizerGuide => 'راهنمای کود';

  @override
  String get knowledgeSoilGuide => 'راهنمای خاک';

  @override
  String get knowledgeRotationPrinciples => 'اصول تناوب زراعت';

  @override
  String get knowledgeGlossary => 'واژه‌نامه';

  @override
  String get catalogEmpty => 'هیچ محصولی با فلترهای شما تطبیق نمی‌کند.';

  @override
  String get catalogCategoryAll => 'همه';

  @override
  String get cropCategoryCereal => 'غلات';

  @override
  String get cropCategoryVegetable => 'سبزیجات';

  @override
  String get cropCategoryFruit => 'میوه‌ها';

  @override
  String get cropCategoryLegume => 'حبوبات';

  @override
  String get cropCategoryOilseed => 'دانه‌های روغنی';

  @override
  String get cropCategoryIndustrial => 'صنعتی';

  @override
  String get cropCategorySpice => 'ادویه‌ها';

  @override
  String get cropDetailCalendarTitle => 'تقویم';

  @override
  String get cropDetailSowStart => 'آغاز کشت';

  @override
  String get cropDetailSowEnd => 'پایان کشت';

  @override
  String get cropDetailHarvestStart => 'آغاز برداشت';

  @override
  String get cropDetailHarvestEnd => 'پایان برداشت';

  @override
  String get cropDetailFertilizerTitle => 'نگاهی به کود';

  @override
  String get cropDetailSuitabilityTitle => 'مناسبت برای مزرعهٔ فعال';

  @override
  String get cropDetailProductionTitle => 'تولید ولایتی (۱۰ ولایت اول)';

  @override
  String get cropDetailMoreProvinces => 'ولایت دیگر';

  @override
  String get cropDetailRotationTitle => 'تناوب';

  @override
  String get cropDetailBestPredecessors => 'بهترین محصولات پیشین';

  @override
  String get cropDetailBestSuccessors => 'بهترین محصولات جانشین';

  @override
  String get cropDetailNotesTitle => 'یادداشت‌ها';

  @override
  String get fertGuideComposition => 'ترکیب';

  @override
  String get fertGuideTiming => 'زمان مصرف';

  @override
  String get fertGuideMistakes => 'اشتباهات رایج';

  @override
  String get fertGuideMarket => 'موجودیت بازار';

  @override
  String get fertGuideUreaComposition =>
      '۴۶٪ نایتروجن، دانه‌ای. متمرکزترین منبع نایتروجن در بازار افغانستان.';

  @override
  String get fertGuideUreaTiming =>
      'در دو نوبت بپاشید: حدود یک‌سوم در زمان کشت و دوسوم در مرحلهٔ پنجه‌زنی. درست پیش از باران شدید نپاشید.';

  @override
  String get fertGuideUreaMistakes =>
      'پاشش روی خاک خشک باعث از دست رفتن نایتروجن به‌صورت گاز آمونیاک می‌شود. همیشه با آبیاری همراه کنید یا در خاک ادغام نمایید.';

  @override
  String get fertGuideUreaMarket =>
      'بر اساس واردات وزارت زراعت ۱۴۰۳ در سراسر بازارها فراوان است.';

  @override
  String get fertGuideDapComposition =>
      'دی‌ای‌پی: ۱۸٪ نایتروجن + ۴۶٪ فاسفورس. بهترین منبع فاسفورس برای اکثر خاک‌های افغانستان.';

  @override
  String get fertGuideDapTiming =>
      'صد در صد در زمان کشت، در نوار نزدیک به ردیف بذر، استفاده کنید. فاسفورس به آرامی در خاک حرکت می‌کند.';

  @override
  String get fertGuideDapMistakes =>
      'پاشیدن DAP پس از سبز شدن محصول، فاسفورس را خیلی دیر می‌رساند.';

  @override
  String get fertGuideDapMarket =>
      'بر اساس واردات ۱۴۰۳ موجود است — معمولاً همراه با اوریا فروخته می‌شود.';

  @override
  String get fertGuideNpkTitle => 'ان‌پی‌کی (مرکب)';

  @override
  String get fertGuideNpkComposition =>
      'ترکیب نایتروجن + فاسفورس + پوتاسیم. نسبت‌ها متفاوت است (مثلاً ۱۵-۱۵-۱۵).';

  @override
  String get fertGuideNpkTiming =>
      'در زمان کشت، جایی که آزمایش خاک کمبود پوتاسیم نشان دهد — در اکثر ولایات افغانستان نادر است.';

  @override
  String get fertGuideNpkMistakes =>
      'مصرف بیش از حد NPK «برای احتیاط» اتلاف پول است: اکثر خاک‌ها نایتروجن و فاسفورس کم دارند نه پوتاسیم.';

  @override
  String get fertGuideNpkMarket =>
      'کمتر از اوریا/DAP در بازار موجود است؛ موجودی محلی را بررسی کنید.';

  @override
  String get fertGuideOrganicComposition =>
      'کود حیوانی پوسیده یا بقایای محصول: تراکم NPK کم اما ساختار خاک، نگهداری آب و رهاسازی آرام مواد را بهبود می‌بخشد.';

  @override
  String get fertGuideOrganicTiming =>
      '۱ تا ۳ تن در هر جریب چند هفته پیش از کشت، قبل از شخم اصلی استفاده کنید.';

  @override
  String get fertGuideOrganicMistakes =>
      'استفاده از کود تازه (پوسیده‌نشده) ریشه‌های جوان را می‌سوزاند و بذر علف‌های هرز می‌آورد.';

  @override
  String get fertGuideOrganicMarket =>
      'در مزرعه تولید می‌شود. وابستگی به بازار ندارد.';

  @override
  String get soilQuizCta => 'آزمون شناسایی خاک';

  @override
  String get soilQuizTitle => 'خاک شما چه نوع است؟';

  @override
  String get soilQuizQ1 => 'وقتی روی آن آب می‌ریزید، آب...';

  @override
  String get soilQuizQ1A1 => 'خیلی سریع نفوذ می‌کند';

  @override
  String get soilQuizQ1A2 => 'آرام و یکدست جذب می‌شود';

  @override
  String get soilQuizQ1A3 => 'مدت زیادی روی سطح می‌ماند';

  @override
  String get soilQuizQ2 => 'وقتی یک مشت خاک تر را فشار می‌دهید...';

  @override
  String get soilQuizQ2A1 => 'فوراً از هم می‌پاشد';

  @override
  String get soilQuizQ2A2 => 'شکل می‌گیرد اما لغزنده و نرم است';

  @override
  String get soilQuizQ2A3 => 'به یک نوار چسبنده می‌چرخد';

  @override
  String get soilQuizQ3 => 'وقتی خشک است حس می‌کنید...';

  @override
  String get soilQuizQ3A1 => 'بین انگشتان شل و خرد می‌شود';

  @override
  String get soilQuizQ3A2 => 'نرم و پودری است';

  @override
  String get soilQuizQ3A3 => 'سخت و گُلوله‌ای، شکستنش دشوار است';

  @override
  String get soilQuizResultTitle => 'احتمالاً خاک شما:';

  @override
  String get rotPrinciple1 =>
      'حبوبات (لوبیا، عدس، رشقه) را پیش از محصولات تشنه به نایتروجن مانند گندم و جواری بکارید. حبوبات نایتروجن را در خاک می‌گذارند.';

  @override
  String get rotPrinciple2 =>
      'هیچ‌گاه دو سال پیاپی محصول از یک خانواده را در همان زمین نکارید — آفات و امراض جمع می‌شوند.';

  @override
  String get rotPrinciple3 =>
      'محصولات کم‌ریشه را با محصولات عمیق‌ریشه دنبال کنید تا از لایه‌های مختلف خاک بهره بگیرید.';

  @override
  String get rotPrinciple4 =>
      'تغذیه‌خوار سنگین → سبک → خاک‌ساز. تناوب کنید تا خاک همیشه فقیر نشود.';

  @override
  String get rotPrinciple5 =>
      'برخی جفت‌ها تداخل آلیلوپاتیک شناخته‌شده دارند. مثلاً گندم پس از آفتابگردان معمولاً ضعیف است.';

  @override
  String get glossaryJeribTerm => 'جریب';

  @override
  String get glossaryJeribDef =>
      'واحد مساحت زمین در افغانستان. ۱ جریب = ۰٫۲ هکتار = ۲٬۰۰۰ متر مربع.';

  @override
  String get glossaryHectareTerm => 'هکتار';

  @override
  String get glossaryHectareDef =>
      'واحد متریک مساحت برابر با ۱۰٬۰۰۰ متر مربع یا ۵ جریب.';

  @override
  String get glossaryUreaTerm => 'اوریا';

  @override
  String get glossaryUreaDef =>
      'کود دانه‌ای با ۴۶٪ نایتروجن؛ متداول‌ترین منبع نایتروجن در افغانستان.';

  @override
  String get glossaryDapTerm => 'دی‌ای‌پی';

  @override
  String get glossaryDapDef =>
      'دی‌آمونیوم فاسفیت (۱۸٪ N + ۴۶٪ P2O5)؛ کود استاندارد فاسفورس.';

  @override
  String get glossaryNpkTerm => 'ان‌پی‌کی';

  @override
  String get glossaryNpkDef => 'کود مرکب حاوی نایتروجن، فاسفورس و پوتاسیم.';

  @override
  String get glossaryOrganicTerm => 'کود آلی';

  @override
  String get glossaryOrganicDef =>
      'کود حیوانی پوسیده یا بقایای محصول؛ ساختار خاک و رهاسازی آرام مواد را بهبود می‌بخشد.';

  @override
  String get glossaryRotationTerm => 'تناوب زراعت';

  @override
  String get glossaryRotationDef =>
      'برنامه‌ریزی این که چه محصولی پس از چه محصولی، فصل به فصل، بکارید تا خاک سالم بماند و آفات کم شود.';

  @override
  String get glossaryLegumeTerm => 'حبوبات';

  @override
  String get glossaryLegumeDef =>
      'خانوادهٔ گیاهی (لوبیا، عدس، رشقه) که نایتروجن هوا را از طریق گره‌های ریشه تثبیت می‌کند.';

  @override
  String get glossarySolarHijriTerm => 'تقویم هجری شمسی';

  @override
  String get glossarySolarHijriDef =>
      'تقویم رسمی افغانستان؛ سال ۱ برابر است با ۶۲۲ میلادی. DSS از تقویم شمسی به‌صورت اولیه و میلادی در پرانتز استفاده می‌کند.';

  @override
  String get glossaryClimateZoneTerm => 'اقلیم';

  @override
  String get glossaryClimateZoneDef =>
      'سرد (مناطق مرتفع)، گرم (دشت‌های جنوب/شرق) یا معتدل (اکثر ولایات شمال و مرکز).';

  @override
  String get glossarySandyTerm => 'خاک ریگی';

  @override
  String get glossarySandyDef =>
      'خاک زبر که آب را سریع تخلیه می‌کند و آب و مواد غذایی کمی نگه می‌دارد.';

  @override
  String get glossaryLoamyTerm => 'خاک لومی';

  @override
  String get glossaryLoamyDef =>
      'تعادل ایده‌آل ریگ، سیلت و رس؛ تیره، خرد شونده، آب و مواد را خوب نگه می‌دارد.';

  @override
  String get glossaryClayTerm => 'خاک رسی';

  @override
  String get glossaryClayDef =>
      'هنگام تری چسبنده و در خشکی سخت؛ آب و مواد را نگه می‌دارد اما بد تخلیه می‌شود.';

  @override
  String get glossarySiltyTerm => 'خاک سیلتی';

  @override
  String get glossarySiltyDef =>
      'نرم و لغزنده؛ مواد را خوب نگه می‌دارد اما به‌سادگی متراکم می‌شود.';

  @override
  String get insightsTabHistory => 'تاریخچه';

  @override
  String get insightsTabAggregate => 'مجموع';

  @override
  String get insightsTabProvince => 'ولایت';

  @override
  String get insightsTabBenchmark => 'مقایسه';

  @override
  String get insightsHistoryEmpty => 'هنوز پلانی ذخیره نشده.';

  @override
  String get insightsBenchmarkEmpty =>
      'حاصل واقعی را در دفترچه ثبت کنید تا مقایسه دیده شود.';

  @override
  String get insightsTotalFarms => 'مزرعه‌ها';

  @override
  String get insightsTotalArea => 'مساحت تحت مدیریت';

  @override
  String get insightsTotalPlans => 'پلان‌های ذخیره‌شده';

  @override
  String get insightsCumulativeUrea => 'مجموع اوریا';

  @override
  String get insightsCumulativeDap => 'مجموع DAP';

  @override
  String get insightsCumulativeOrganic => 'مجموع کود آلی';

  @override
  String get insightsPlansOverTime => 'پلان‌های ذخیره‌شده در ماه';

  @override
  String get insightsActualYield => 'حاصل واقعی';

  @override
  String get insightsProvinceOpen => 'گشودن نمایه';

  @override
  String get insightsProvinceTierSummary => 'خلاصهٔ مناسبت';

  @override
  String get insightsProvinceTopCrops => 'محصولات اصلی بر اساس مساحت';

  @override
  String get settingsNotifications => 'یادآورهای کشت';

  @override
  String get settingsPinLock => 'قفل پین';

  @override
  String get settingsExportEvalCsv => 'صادرات گزارش ارزیابی (CSV)';

  @override
  String get settingsBackup => 'پشتیبان‌گیری و بازیابی';

  @override
  String get settingsAboutBody =>
      'سیستم پشتیبانی تصمیم زراعتی — صرفاً محلی برای دهقانان افغان. اثر پایان‌نامهٔ ماستری، پوهنځی کمپیوترساینس کابل پوهنتون.';

  @override
  String get settingsThemeSystem => 'پیش‌فرض سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تاریک';

  @override
  String get settingsHighContrast => 'تضاد بالا';

  @override
  String get settingsTextScaleNormal => 'عادی';

  @override
  String get settingsTextScaleLarge => 'بزرگ (×۱٫۲)';

  @override
  String get settingsTextScaleHuge => 'خیلی بزرگ (×۱٫۵)';

  @override
  String get onboardingPage1Title => 'زراعت هوشمند، در جیب شما';

  @override
  String get onboardingPage1Body =>
      'مقدار کود، تقویم کشت و مشورهٔ تناوب را متناسب با ولایت خود دریافت کنید — کاملاً بدون انترنت.';

  @override
  String get onboardingOfflineTitle => 'بدون انترنت کار می‌کند';

  @override
  String get onboardingOfflineBody =>
      'تمام توصیه‌ها، داده‌ها و چارت‌ها روی تلفن شما ذخیره است. در مزرعه به انترنت نیاز ندارید.';

  @override
  String get onboardingPage2Title => 'نخستین مزرعهٔ خود را اضافه کنید';

  @override
  String get onboardingPage2Body =>
      'ولایت، مساحت و نوع خاک را وارد کنید تا هر توصیه برای آن مزرعه شخصی‌سازی شود.';

  @override
  String get onboardingPage3Title => 'زبان خود را انتخاب کنید';

  @override
  String get onboardingPage3Body =>
      'دری، پشتو یا انگلیسی. هر زمان از تنظیمات می‌توانید عوض کنید.';

  @override
  String get onboardingNext => 'بعدی';

  @override
  String get onboardingSkip => 'رد کردن';

  @override
  String get onboardingGetStarted => 'شروع کنیم';

  @override
  String get plannerMissingCrop => 'لطفاً یک محصول را انتخاب کنید.';

  @override
  String get plannerMissingArea =>
      'لطفاً مساحت زمین بزرگتر از صفر را وارد کنید.';

  @override
  String get plannerMissingClimate =>
      'لطفاً منطقهٔ اقلیمی را انتخاب کنید (یا با انتخاب ولایت به‌طور خودکار پر شود).';

  @override
  String get plannerRequired => 'ضروری';

  @override
  String get pinPromptTitle => 'پین را وارد کنید';

  @override
  String get pinPromptBody => 'این بخش با پین محافظت شده است.';

  @override
  String get pinLabel => 'پین (۴ تا ۶ رقم)';

  @override
  String get pinUnlock => 'بازکردن';

  @override
  String get pinIncorrect => 'پین اشتباه است';

  @override
  String get pinSetTitle => 'تنظیم پین';

  @override
  String get pinSet => 'پین تنظیم شد';

  @override
  String get notificationsTitle => 'یادآورها';

  @override
  String get notificationsEmpty => 'هیچ یادآوری ثبت نشده.';

  @override
  String get notificationsClear => 'پاک‌سازی تاریخچه';

  @override
  String get notificationsStatusScheduled => 'زمان‌بندی شده';

  @override
  String get notificationsStatusDelivered => 'تحویل داده شد';

  @override
  String get notificationsStatusDismissed => 'رد شد';

  @override
  String get notificationsKindSowOpensSoon => 'زمان کشت به‌زودی باز می‌شود';

  @override
  String get notificationsKindSowOpensToday => 'زمان کشت امروز باز است';

  @override
  String get notificationsKindSowClosesSoon => 'زمان کشت به‌زودی بسته می‌شود';

  @override
  String get notificationsKindHarvestStarts => 'زمان برداشت آغاز می‌شود';

  @override
  String get backupBlurb =>
      'مزرعه‌ها، یادداشت‌ها و پلان‌های ذخیره‌شده را به‌صورت فایل JSON صادر کنید. برای انتقال به دستگاه دیگر از بازیابی استفاده کنید.';

  @override
  String get backupExport => 'صادرات پشتیبان (JSON)';

  @override
  String get backupRestore => 'بازیابی از JSON';

  @override
  String get backupPasteTitle => 'JSON پشتیبان را بچسبانید';

  @override
  String get backupPasteHint => 'محتوای فایل پشتیبان خود را اینجا بچسبانید.';

  @override
  String get backupRestored => 'پشتیبان بازیابی شد';

  @override
  String get backupRestoreFailed => 'بازیابی ناکام شد';

  @override
  String recoSourceTag(String sourceKey) {
    return 'توصیه · $sourceKey';
  }

  @override
  String recoHeroTitle(String areaJerib, String cropName) {
    return '$areaJerib جریب $cropName بکارید';
  }

  @override
  String recoHeroSubtitle(
    String targetTPerHa,
    String soilName,
    String prevCrop,
  ) {
    return 'برای هدف $targetTPerHa تن/هکتار در خاک $soilName پس از $prevCrop.';
  }

  @override
  String get recoBestSown => 'بهترین کشت';

  @override
  String get recoHarvest => 'برداشت';

  @override
  String recoFertilizerSplitDose(String count) {
    return '$count بوری · ۱/۲ هنگام کشت، ۱/۲ هنگام پنجه‌زنی';
  }

  @override
  String recoFertilizerAtSowing(String count) {
    return '$count بوری · همه هنگام کشت، مخلوط شده';
  }

  @override
  String get recoOrganicSpread => 'پیش از قلبه پخش شود · کود حیوانی یا کمپوست';

  @override
  String recoSeedDrillRecommended(String broadcastKg) {
    return 'با دستگاه (توصیه). برای پاش دستی $broadcastKg کیلو/جریب.';
  }

  @override
  String get actionPrint => 'چاپ';

  @override
  String plantNowMonthHeader(String year) {
    return 'سال $year';
  }

  @override
  String plantNowOpenWindowsCount(String count) {
    return '$count حاصل با دوره کشت باز · مرتب بر اساس تولید ولایتی';
  }

  @override
  String bestProvinceCropsRanked(String count) {
    return '$count حاصل رتبه‌بندی شده';
  }

  @override
  String get rotationAfterCropLabel => 'پس از این حاصل';

  @override
  String rotationCandidatesEvaluated(String count) {
    return '$count کاندید بر اساس قواعد فاو';
  }

  @override
  String get planHubFeaturedTagline => 'پیشنهاد';

  @override
  String planHubFeaturedCta(String farmName) {
    return 'برای $farmName پلان بسازید';
  }

  @override
  String get soilSandyShort => 'ریگی';

  @override
  String get soilLoamyShort => 'لومی';

  @override
  String get soilClayShort => 'رسی';

  @override
  String get soilSiltyShort => 'سیلتی';

  @override
  String get planHubFertilizerDesc => 'پلان کود بر اساس خاک و حاصل شما';

  @override
  String get planHubRotationDesc => 'بعد چه بکارم — بر بنیاد قواعد فاو';

  @override
  String get planHubPlantNowDesc => 'حاصلاتی که این هفته باز هستند';

  @override
  String get planHubBestForProvinceDesc => 'بهترین حاصلات برای ولایت شما';

  @override
  String farmsListSubtitle(int n, String area) {
    return '$n مزرعه · $area جریب';
  }

  @override
  String get farmActiveBadge => 'فعال';

  @override
  String get farmLastActivity => 'آخرین فعالیت';

  @override
  String get farmLastActivityNone => 'هنوز فعالیتی نیست';

  @override
  String farmLastActivityRelative(String relative) {
    return '$relative';
  }

  @override
  String get soilPillCaption => 'خاک';

  @override
  String get knowledgeHubMonoCaption => 'MAIL · FAO';

  @override
  String get knowledgeSearchHint => 'جست‌وجوی حاصلات، اصطلاحات…';

  @override
  String get cropDetailTabCalendar => 'تقویم';

  @override
  String get cropDetailTabFertilizer => 'کود';

  @override
  String get cropDetailTabProduction => 'تولید';

  @override
  String get cropDetailTabRotation => 'تناوب';

  @override
  String get cropDetailMiniGanttCaption => 'تقویم هجری شمسی';

  @override
  String get cropDetailSowWindow => 'دوره کشت';

  @override
  String get cropDetailHarvestWindow => 'دوره برداشت';

  @override
  String get cropDetailMapCaption => 'ولایات تولیدکننده';

  @override
  String get insightsSowingWindowsTitle => 'دوره‌های کشت سالانه';

  @override
  String get insightsSowingWindowsLegendSow => 'کشت';

  @override
  String get insightsSowingWindowsLegendHarvest => 'برداشت';

  @override
  String get insightsSowingWindowsNow => 'اکنون';

  @override
  String get notificationsGroupToday => 'امروز';

  @override
  String get notificationsGroupThisWeek => 'این هفته';

  @override
  String get notificationsGroupEarlier => 'پیشتر';

  @override
  String get settingsGroupPreferences => 'ترجیحات';

  @override
  String get settingsGroupNotificationsSecurity => 'اعلان‌ها و امنیت';

  @override
  String get settingsGroupData => 'داده‌ها';

  @override
  String get settingsAppVersionCaption => 'v1.0 · MAIL · FAO';

  @override
  String get settingsAboutAuthor => 'نویسنده';

  @override
  String get settingsAboutInstitution => 'نهاد';

  @override
  String get settingsAboutVersion => 'نسخه';

  @override
  String get settingsAboutMethodology =>
      'پیشنهادها بر اساس جداول اگرانومیکی، جنتری کشت، تولید و سطح، و واردات کود وزارت زراعت، آبیاری و مالداری (MAIL)، همراه با راهنماهای منطقه‌بندی اگرواکولوژیک و اطلس خاک FAO تنظیم شده‌اند. موتور قواعد DSS قطعی است و کاملاً روی دستگاه اجرا می‌شود.';

  @override
  String get settingsPinChange => 'تغییر PIN';

  @override
  String get settingsPinSetHint =>
      'برنامه از این پس هنگام راه‌اندازی این PIN را خواهد خواست.';

  @override
  String get settingsClearEvalLog => 'پاک‌سازی گزارش ارزیابی';

  @override
  String get settingsClearEvalLogConfirm =>
      'همهٔ رویدادهای ارزیابی ثبت‌شده حذف شود؟';

  @override
  String get settingsClearEvalLogDone => 'گزارش ارزیابی پاک شد.';

  @override
  String get pressBackAgainToExit => 'برای خروج دوباره بازگشت را فشار دهید.';

  @override
  String get todayRecentActivity => 'فعالیت اخیر';

  @override
  String get todayRecentActivityEmpty =>
      'هنوز فعالیتی ثبت نشده. از «ثبت فعالیت» استفاده کنید.';

  @override
  String todayRecentActivityPlanted(String crop) {
    return '$crop کاشته شد';
  }

  @override
  String get knowledgeSearchEmpty => 'نتیجه‌ای یافت نشد.';

  @override
  String get knowledgeSearchTypeCrop => 'محصول';

  @override
  String get knowledgeSearchTypeGlossary => 'واژه‌نامه';

  @override
  String get notificationsGroupUpcoming => 'پیش‌رو';

  @override
  String get notificationsRelativeToday => 'امروز';

  @override
  String notificationsRelativeInDays(String count) {
    return 'تا $count روز';
  }

  @override
  String notificationsRelativeInWeeks(String count) {
    return 'تا $count هفته';
  }

  @override
  String notificationsRelativeInMonths(String count) {
    return 'تا $count ماه';
  }

  @override
  String notificationsRelativeAgoDays(String count) {
    return '$count روز قبل';
  }
}
