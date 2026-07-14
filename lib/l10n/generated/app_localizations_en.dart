// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppL10nEn extends AppL10n {
  AppL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Smart Farming DSS';

  @override
  String get today => 'Today';

  @override
  String get plan => 'Plan';

  @override
  String get farms => 'Farms';

  @override
  String get knowledge => 'Knowledge';

  @override
  String get insights => 'Insights';

  @override
  String get languagePicker => 'Language';

  @override
  String get languageDari => 'Dari';

  @override
  String get languagePashto => 'Pashto';

  @override
  String get languageEnglish => 'English';

  @override
  String get helloDss => 'Welcome to the Smart Farming DSS';

  @override
  String get unitJerib => 'jerib';

  @override
  String get unitHectare => 'ha';

  @override
  String get unitKilogram => 'kilogram';

  @override
  String get unitKilogramShort => 'kg';

  @override
  String get unitTon => 't';

  @override
  String get unitTonsPerHectare => 't/ha';

  @override
  String get unitKilogramsPerJerib => 'kg/jerib';

  @override
  String get dateTodayLabel => 'Today';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeHighContrast => 'High contrast';

  @override
  String get themeFollowSystem => 'Follow system';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsLargeText => 'Large text';

  @override
  String get settingsAbout => 'About';

  @override
  String get todayGreeting => 'Hello';

  @override
  String get todayActiveFarmLabel => 'Active farm';

  @override
  String get todaySwitchFarm => 'Switch farm';

  @override
  String get todayNoActiveFarm => 'No farm selected';

  @override
  String get todayEmptyNoFarmsTitle => 'No farms yet';

  @override
  String get todayEmptyNoFarmsBody =>
      'Add your first farm to get personalised plans.';

  @override
  String get todayEmptyAddFirstFarmCta => 'Add your first farm';

  @override
  String get todayAreaLabel => 'Area';

  @override
  String get todaySoilLabel => 'Soil';

  @override
  String get todayNowGrowing => 'Now growing';

  @override
  String get todayDaysIn => 'days in';

  @override
  String get todaySeeAll => 'See all';

  @override
  String get todayDays => 'days';

  @override
  String get todayClosingSoon => 'Closing soon';

  @override
  String get todayWindowOpen => 'Window open';

  @override
  String get seasonSpring => 'Spring';

  @override
  String get seasonSummer => 'Summer';

  @override
  String get seasonAutumn => 'Autumn';

  @override
  String get seasonWinter => 'Winter';

  @override
  String get seasonSowingTag => 'Sowing season';

  @override
  String get todayWhatToPlantThisWeek => 'What can I plant this week?';

  @override
  String get todayNoOpenWindows => 'No sowing windows open this week.';

  @override
  String get todayUpcomingEvents => 'Upcoming events (next 14 days)';

  @override
  String get todayNoUpcoming => 'Nothing scheduled in the next 14 days.';

  @override
  String get todayContinueLastPlan => 'Continue last plan';

  @override
  String get todayQuickNewPlan => 'New plan';

  @override
  String get todayQuickLogActivity => 'Log activity';

  @override
  String get todayQuickAddFarm => 'Add farm';

  @override
  String get todayTipOfTheDay => 'Tip of the day';

  @override
  String todaySowOpensInDays(int days) {
    return 'Opens in $days days';
  }

  @override
  String todaySowClosesInDays(int days) {
    return 'Closes in $days days';
  }

  @override
  String todayHarvestInDays(int days) {
    return 'Harvest in $days days';
  }

  @override
  String get todaySowingOpenNow => 'Open now';

  @override
  String get todaySowingClosing => 'Closing this week';

  @override
  String get tipRotateLegumes =>
      'Plant legumes before heavy feeders to rebuild soil nitrogen.';

  @override
  String get tipObserveSoilColor =>
      'Darker soil usually means more organic matter — and more fertility.';

  @override
  String get tipMulchAgainstHeat =>
      'Mulch the soil surface in the heat to keep moisture in.';

  @override
  String get tipDeepBeforeShallow =>
      'Rotate deep-rooted crops before shallow-rooted ones.';

  @override
  String get tipDoNotPlantSameFamily =>
      'Avoid planting the same crop family on the same land back-to-back.';

  @override
  String get plannerTitle => 'Fertilizer planner';

  @override
  String get plannerCropLabel => 'Crop';

  @override
  String get plannerCropSearchHint => 'Search crops';

  @override
  String get plannerAreaLabel => 'Field size';

  @override
  String get plannerProvinceLabel => 'Province';

  @override
  String get plannerSoilLabel => 'Soil type';

  @override
  String get plannerSoilHelpTitle => 'Identify your soil';

  @override
  String get plannerSoilHelpBody =>
      'Sandy: gritty, water drains quickly. Loamy: dark, crumbly, holds shape when squeezed. Clay: sticky, sets hard when dry. Silty: smooth, soapy feel.';

  @override
  String get plannerPreviousCropLabel => 'Previous crop (optional)';

  @override
  String get plannerPreviousCropNone => 'None / not sure';

  @override
  String get plannerYieldGoalLabel => 'Yield goal';

  @override
  String get plannerYieldGoalLow => 'Low';

  @override
  String get plannerYieldGoalAverage => 'Provincial average';

  @override
  String get plannerYieldGoalPlus20 => '+20%';

  @override
  String get plannerYieldGoalPlus40 => '+40%';

  @override
  String get plannerClimateLabel => 'Climate zone';

  @override
  String get plannerClimateCold => 'Cold';

  @override
  String get plannerClimateWarm => 'Warm';

  @override
  String get plannerClimateTemperate => 'Temperate';

  @override
  String get plannerGenerate => 'Generate plan';

  @override
  String get plannerNoFarmHint => 'Or fill the form manually';

  @override
  String get plannerSaved => 'Plan saved';

  @override
  String get plannerSaveFailed => 'Could not save plan';

  @override
  String get recFertilizerTitle => 'Fertilizer dosage';

  @override
  String get recSeedTitle => 'Seed rate';

  @override
  String get recCalendarTitle => 'Planting timing';

  @override
  String get recBenchmarkTitle => 'Yield benchmark';

  @override
  String get recRotationTitle => 'Rotation feedback';

  @override
  String get recMarketTitle => 'Market context';

  @override
  String get recWarningsTitle => 'Notes & warnings';

  @override
  String get recCitationsTitle => 'Sources';

  @override
  String get recFertilizerUrea => 'Urea';

  @override
  String get recFertilizerDap => 'DAP';

  @override
  String get recFertilizerOrganic => 'Organic matter';

  @override
  String get recPerJerib => 'per jerib';

  @override
  String get recTotal => 'Total';

  @override
  String get recSeedDrill => 'Drilled';

  @override
  String get recSeedBroadcast => 'Broadcast';

  @override
  String get recCalendarBefore => 'Sowing window opens later';

  @override
  String get recCalendarOpen => 'Sowing window is open';

  @override
  String get recCalendarClosing => 'Sowing window is closing';

  @override
  String get recCalendarClosed => 'Sowing window has closed for this year';

  @override
  String get recCalendarNoData => 'No calendar data for this crop';

  @override
  String get recBenchmarkProvincial => 'Provincial average';

  @override
  String get recBenchmarkNational => 'National average';

  @override
  String get recBenchmarkTarget => 'Your target';

  @override
  String recRotationScore(int score) {
    return 'Rotation score: $score';
  }

  @override
  String recMarketBody(String year) {
    return 'Urea and DAP were widely available in Afghan markets in 1$year based on MAIL imports data.';
  }

  @override
  String get actionSavePlan => 'Save plan';

  @override
  String get actionExportPdf => 'Export PDF';

  @override
  String get actionScheduleReminders => 'Schedule reminders';

  @override
  String get actionShare => 'Share';

  @override
  String get actionFutureFeature => 'Coming in a later phase';

  @override
  String get remindersScheduled => 'Reminders scheduled for this plan';

  @override
  String get remindersNeedFarm =>
      'Save the plan to a farm first to schedule reminders';

  @override
  String get remindersNoCalendarData =>
      'No calendar data for this crop — reminders unavailable';

  @override
  String get remindersDisabled => 'Notifications are disabled in Settings';

  @override
  String get warningNoAgronomicData =>
      'No agronomic data is available for this crop.';

  @override
  String warningAboveProvincialP90(String target, String p90) {
    return 'Your target ($target t/ha) is above the provincial p90 ($p90 t/ha).';
  }

  @override
  String get warningRequiresExpertReview =>
      'This rule needs agronomist review.';

  @override
  String get warningRotationFromHeuristic =>
      'No explicit rule found — score is from a family heuristic.';

  @override
  String get warningNoCalendarData =>
      'Calendar data for this crop is incomplete.';

  @override
  String get warningNoTodayProvided => 'Today\'s date is not set.';

  @override
  String get warningNoProductionData =>
      'No provincial production data is available.';

  @override
  String get rotationReasonHeuristicSameFamily =>
      'Same crop family — avoid back-to-back planting.';

  @override
  String get rotationReasonHeuristicNeutral =>
      'No specific rule; treat as neutral.';

  @override
  String get rotationReasonExplicit => 'Explicit rotation rule applies.';

  @override
  String get labelFromHeuristic => 'from heuristic';

  @override
  String get planHubTitle => 'Plan';

  @override
  String get planTabFertilizer => 'Fertilizer';

  @override
  String get planTabRotation => 'Rotation';

  @override
  String get planTabPlantNow => 'Plant now';

  @override
  String get planTabBestForProvince => 'Best for province';

  @override
  String get rotationAdvisorTitle => 'Crop rotation advisor';

  @override
  String get rotationAdvisorPreviousLabel => 'Last crop you planted';

  @override
  String get rotationAdvisorEmpty => 'Pick a crop to see suggested successors.';

  @override
  String get rotationAdvisorScoreExcellent => 'Excellent rotation';

  @override
  String get rotationAdvisorScoreGood => 'Good rotation';

  @override
  String get rotationAdvisorScoreNeutral => 'Neutral';

  @override
  String get rotationAdvisorScoreCaution => 'Caution';

  @override
  String get rotationAdvisorScoreAvoid => 'Avoid';

  @override
  String get plantNowTitle => 'What to plant now';

  @override
  String get plantNowEmpty => 'No crops have an open sowing window today.';

  @override
  String get plantNowOpenPlanner => 'Open planner';

  @override
  String get bestForProvinceTitle => 'Best crops for my province';

  @override
  String get bestForProvinceEmpty =>
      'No production data available for this province.';

  @override
  String get bestTierExcellent => 'Excellent';

  @override
  String get bestTierGood => 'Good';

  @override
  String get bestTierPossible => 'Possible';

  @override
  String get bestTierNotRecommended => 'Not recommended';

  @override
  String bestProvincialShare(String share) {
    return '$share% of provincial production';
  }

  @override
  String get todayEmptySeedDemoFarm => 'Or insert a demo farm';

  @override
  String get farmsAddCta => 'Add farm';

  @override
  String get farmsAddFirstCta => 'Add your first farm';

  @override
  String get farmsEmptyTitle => 'No farms yet';

  @override
  String get farmsEmptyBody =>
      'Add a farm to track plans, diary entries, and yields.';

  @override
  String get farmEditTitle => 'Edit farm';

  @override
  String get farmNameLabel => 'Farm name';

  @override
  String get farmNotesLabel => 'Notes (optional)';

  @override
  String get farmRequired => 'Required';

  @override
  String get farmAreaInvalid => 'Enter a positive number';

  @override
  String get farmSave => 'Save';

  @override
  String get farmSaved => 'Farm saved';

  @override
  String get farmSaveFailed => 'Could not save farm';

  @override
  String get farmDelete => 'Delete';

  @override
  String get farmDeleteConfirmTitle => 'Delete farm?';

  @override
  String get farmDeleteConfirmBody =>
      'This removes the farm, its diary, and saved plans. This cannot be undone.';

  @override
  String get farmNotFound => 'Farm not found';

  @override
  String get farmTabOverview => 'Overview';

  @override
  String get farmTabDiary => 'Diary';

  @override
  String get farmTabPlans => 'Plans';

  @override
  String get farmTabNotes => 'Notes';

  @override
  String get farmStatSavedPlans => 'Saved plans';

  @override
  String get farmStatAvgYield => 'Average actual yield';

  @override
  String get diaryAddTitle => 'Add diary entry';

  @override
  String get diaryEditTitle => 'Edit diary entry';

  @override
  String get diaryEmpty => 'No diary entries yet.';

  @override
  String get diaryPlantedOnLabel => 'Planted on';

  @override
  String get diaryExpectedHarvestOnLabel => 'Expected harvest (optional)';

  @override
  String get diaryActualYieldLabel => 'Actual yield';

  @override
  String get diaryActualYieldHint => 'Fill in after harvest';

  @override
  String get diaryDatePickHint => 'Tap to choose a date';

  @override
  String get diaryYieldInvalid => 'Enter zero or a positive number';

  @override
  String get diarySaved => 'Entry saved';

  @override
  String get diarySaveFailed => 'Could not save entry';

  @override
  String get plansEmpty => 'No saved plans for this farm yet.';

  @override
  String get notesHint =>
      'Free-form notes about this farm — saved automatically.';

  @override
  String get notesSaving => 'Saving...';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDuplicate => 'Duplicate';

  @override
  String get actionDelete => 'Delete';

  @override
  String get knowledgeCropCatalog => 'Crop catalog';

  @override
  String get knowledgeFertilizerGuide => 'Fertilizer guide';

  @override
  String get knowledgeSoilGuide => 'Soil guide';

  @override
  String get knowledgeRotationPrinciples => 'Rotation principles';

  @override
  String get knowledgeGlossary => 'Glossary';

  @override
  String get catalogEmpty => 'No crops match your filters.';

  @override
  String get catalogCategoryAll => 'All';

  @override
  String get cropCategoryCereal => 'Cereal';

  @override
  String get cropCategoryVegetable => 'Vegetable';

  @override
  String get cropCategoryFruit => 'Fruit';

  @override
  String get cropCategoryLegume => 'Legume';

  @override
  String get cropCategoryOilseed => 'Oilseed';

  @override
  String get cropCategoryIndustrial => 'Industrial';

  @override
  String get cropCategorySpice => 'Spice';

  @override
  String get cropDetailCalendarTitle => 'Calendar';

  @override
  String get cropDetailSowStart => 'Sowing starts';

  @override
  String get cropDetailSowEnd => 'Sowing ends';

  @override
  String get cropDetailHarvestStart => 'Harvest starts';

  @override
  String get cropDetailHarvestEnd => 'Harvest ends';

  @override
  String get cropDetailFertilizerTitle => 'Fertilizer at a glance';

  @override
  String get cropDetailSuitabilityTitle => 'Suitability for your active farm';

  @override
  String get cropDetailProductionTitle => 'Provincial production (top 10)';

  @override
  String get cropDetailMoreProvinces => 'more provinces';

  @override
  String get cropDetailRotationTitle => 'Rotation';

  @override
  String get cropDetailBestPredecessors => 'Best preceding crops';

  @override
  String get cropDetailBestSuccessors => 'Best follow-up crops';

  @override
  String get cropDetailNotesTitle => 'Notes';

  @override
  String get fertGuideComposition => 'Composition';

  @override
  String get fertGuideTiming => 'When to apply';

  @override
  String get fertGuideMistakes => 'Common mistakes';

  @override
  String get fertGuideMarket => 'Market availability';

  @override
  String get fertGuideUreaComposition =>
      '46% nitrogen, granular. The most concentrated nitrogen source widely sold in Afghanistan.';

  @override
  String get fertGuideUreaTiming =>
      'Apply in two splits: about 1/3 at planting and 2/3 at the early tillering stage. Avoid applying right before heavy rain.';

  @override
  String get fertGuideUreaMistakes =>
      'Surface-broadcasting on dry soil wastes nitrogen as ammonia gas. Always incorporate or apply just before irrigation.';

  @override
  String get fertGuideUreaMarket =>
      'Widely available across Afghan markets per MAIL 1403 imports.';

  @override
  String get fertGuideDapComposition =>
      'Diammonium phosphate: 18% N + 46% P2O5. Best phosphorus source for most Afghan soils.';

  @override
  String get fertGuideDapTiming =>
      'Apply 100% at planting, banded near the seed row. Phosphorus moves slowly in soil.';

  @override
  String get fertGuideDapMistakes =>
      'Top-dressing DAP after the crop has emerged delivers phosphorus too late to matter.';

  @override
  String get fertGuideDapMarket =>
      'Available per MAIL 1403 imports — usually paired with urea sales.';

  @override
  String get fertGuideNpkTitle => 'NPK (compound)';

  @override
  String get fertGuideNpkComposition =>
      'Combined nitrogen + phosphorus + potassium. Ratios vary (e.g. 15-15-15, 20-10-10).';

  @override
  String get fertGuideNpkTiming =>
      'Apply at planting where soil tests show potassium deficits — uncommon in most Afghan provinces.';

  @override
  String get fertGuideNpkMistakes =>
      'Over-applying NPK \'just in case\' wastes money: most Afghan soils are nitrogen- and phosphorus-limited, not potassium-limited.';

  @override
  String get fertGuideNpkMarket =>
      'Less commonly stocked than urea/DAP; check local availability.';

  @override
  String get fertGuideOrganicComposition =>
      'Composted manure or crop residues: low NPK density but improves soil structure, water holding, and slow nutrient release.';

  @override
  String get fertGuideOrganicTiming =>
      'Apply 1–3 tons/jerib before the main tillage pass, several weeks before sowing.';

  @override
  String get fertGuideOrganicMistakes =>
      'Applying fresh (un-composted) manure burns young roots and brings in weed seeds.';

  @override
  String get fertGuideOrganicMarket => 'Made on-farm. No market dependency.';

  @override
  String get soilQuizCta => 'Take the soil identification quiz';

  @override
  String get soilQuizTitle => 'What kind of soil do you have?';

  @override
  String get soilQuizQ1 => 'When you pour water on it, the water...';

  @override
  String get soilQuizQ1A1 => 'drains very quickly';

  @override
  String get soilQuizQ1A2 => 'soaks in slowly and evenly';

  @override
  String get soilQuizQ1A3 => 'puddles on top for a long time';

  @override
  String get soilQuizQ2 => 'When you squeeze a wet handful, it...';

  @override
  String get soilQuizQ2A1 => 'falls apart immediately';

  @override
  String get soilQuizQ2A2 => 'holds shape but feels smooth and slippery';

  @override
  String get soilQuizQ2A3 => 'rolls into a sticky ribbon';

  @override
  String get soilQuizQ3 => 'When dry, it feels...';

  @override
  String get soilQuizQ3A1 => 'loose and crumbly between fingers';

  @override
  String get soilQuizQ3A2 => 'soft and powdery';

  @override
  String get soilQuizQ3A3 => 'hard and lumpy, hard to break';

  @override
  String get soilQuizResultTitle => 'Your soil is most likely:';

  @override
  String get rotPrinciple1 =>
      'Plant legumes (beans, lentils, alfalfa) before nitrogen-hungry crops like wheat or maize. Legumes leave nitrogen behind in the soil.';

  @override
  String get rotPrinciple2 =>
      'Never plant the same crop family on the same land two years in a row — pests and diseases build up.';

  @override
  String get rotPrinciple3 =>
      'Follow shallow-rooted crops with deep-rooted crops to use water and nutrients from different soil layers.';

  @override
  String get rotPrinciple4 =>
      'Heavy feeders → light feeders → soil builders. Rotate so the soil isn\'t always being depleted.';

  @override
  String get rotPrinciple5 =>
      'Some pairings have known allelopathy (chemical interference). For example, wheat after sunflower often does poorly.';

  @override
  String get glossaryJeribTerm => 'Jerib';

  @override
  String get glossaryJeribDef =>
      'An Afghan land area unit. 1 jerib = 0.2 hectare = 2,000 square metres.';

  @override
  String get glossaryHectareTerm => 'Hectare';

  @override
  String get glossaryHectareDef =>
      'A metric land area unit equal to 10,000 square metres or 5 jeribs.';

  @override
  String get glossaryUreaTerm => 'Urea';

  @override
  String get glossaryUreaDef =>
      'A 46%-nitrogen granular fertilizer; the most common nitrogen source in Afghanistan.';

  @override
  String get glossaryDapTerm => 'DAP';

  @override
  String get glossaryDapDef =>
      'Diammonium phosphate (18% N + 46% P2O5); the standard phosphorus fertilizer.';

  @override
  String get glossaryNpkTerm => 'NPK';

  @override
  String get glossaryNpkDef =>
      'Compound fertilizer carrying nitrogen, phosphorus, and potassium together.';

  @override
  String get glossaryOrganicTerm => 'Organic matter';

  @override
  String get glossaryOrganicDef =>
      'Composted manure or crop residues; improves soil structure and slow nutrient release.';

  @override
  String get glossaryRotationTerm => 'Crop rotation';

  @override
  String get glossaryRotationDef =>
      'Planning which crop follows which, season after season, to keep soil healthy and pests low.';

  @override
  String get glossaryLegumeTerm => 'Legume';

  @override
  String get glossaryLegumeDef =>
      'A crop family (beans, lentils, alfalfa) that fixes nitrogen from the air via root nodules.';

  @override
  String get glossarySolarHijriTerm => 'Solar Hijri calendar';

  @override
  String get glossarySolarHijriDef =>
      'The Afghan civil calendar; year 1 = AD 622. The DSS uses Solar Hijri primary, Gregorian in parens.';

  @override
  String get glossaryClimateZoneTerm => 'Climate zone';

  @override
  String get glossaryClimateZoneDef =>
      'Cold (highlands), warm (south/east lowlands), or temperate (most northern and central provinces).';

  @override
  String get glossarySandyTerm => 'Sandy soil';

  @override
  String get glossarySandyDef =>
      'Gritty soil that drains quickly and holds little water or nutrients.';

  @override
  String get glossaryLoamyTerm => 'Loamy soil';

  @override
  String get glossaryLoamyDef =>
      'The ideal balance of sand, silt, and clay; dark, crumbly, holds moisture and nutrients.';

  @override
  String get glossaryClayTerm => 'Clay soil';

  @override
  String get glossaryClayDef =>
      'Sticky when wet, hard when dry; holds water and nutrients but drains poorly.';

  @override
  String get glossarySiltyTerm => 'Silty soil';

  @override
  String get glossarySiltyDef =>
      'Smooth, soapy feel; holds nutrients well but compacts easily.';

  @override
  String get insightsTabHistory => 'History';

  @override
  String get insightsTabAggregate => 'Aggregate';

  @override
  String get insightsTabProvince => 'Province';

  @override
  String get insightsTabBenchmark => 'Benchmark';

  @override
  String get insightsHistoryEmpty => 'No saved plans yet.';

  @override
  String get insightsBenchmarkEmpty =>
      'Log actual yields in the diary to see benchmarks here.';

  @override
  String get insightsTotalFarms => 'Farms';

  @override
  String get insightsTotalArea => 'Area under management';

  @override
  String get insightsTotalPlans => 'Saved plans';

  @override
  String get insightsCumulativeUrea => 'Cumulative urea';

  @override
  String get insightsCumulativeDap => 'Cumulative DAP';

  @override
  String get insightsCumulativeOrganic => 'Cumulative organic';

  @override
  String get insightsPlansOverTime => 'Plans saved per month';

  @override
  String get insightsActualYield => 'Actual yield';

  @override
  String get insightsProvinceOpen => 'Open profile';

  @override
  String get insightsProvinceTierSummary => 'Suitability summary';

  @override
  String get insightsProvinceTopCrops => 'Top crops by area';

  @override
  String get settingsNotifications => 'Planting reminders';

  @override
  String get settingsPinLock => 'PIN lock';

  @override
  String get settingsExportEvalCsv => 'Export evaluation log (CSV)';

  @override
  String get settingsBackup => 'Backup & restore';

  @override
  String get settingsAboutBody =>
      'Smart Farming DSS — local-only decision support for Afghan farmers. Master\'s thesis artifact, Kabul University CS.';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsHighContrast => 'High contrast';

  @override
  String get settingsTextScaleNormal => 'Normal';

  @override
  String get settingsTextScaleLarge => 'Large (1.2×)';

  @override
  String get settingsTextScaleHuge => 'Huge (1.5×)';

  @override
  String get onboardingPage1Title => 'Smart farming, in your pocket';

  @override
  String get onboardingPage1Body =>
      'Get fertilizer dosages, planting calendars, and rotation advice tuned to your province — fully offline.';

  @override
  String get onboardingOfflineTitle => 'Works without internet';

  @override
  String get onboardingOfflineBody =>
      'Every recommendation, every dataset, every chart — all stored on your phone. No mobile data needed in the field.';

  @override
  String get onboardingPage2Title => 'Add your first farm';

  @override
  String get onboardingPage2Body =>
      'Tell us your province, area, and soil. We\'ll personalise every recommendation to that farm.';

  @override
  String get onboardingPage3Title => 'Pick your language';

  @override
  String get onboardingPage3Body =>
      'Choose Dari, Pashto, or English. You can switch any time from Settings.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get plannerMissingCrop => 'Please pick a crop.';

  @override
  String get plannerMissingArea =>
      'Please enter a field area greater than zero.';

  @override
  String get plannerMissingClimate =>
      'Please pick a climate zone (or pick a province to auto-fill it).';

  @override
  String get plannerRequired => 'Required';

  @override
  String get pinPromptTitle => 'Enter PIN';

  @override
  String get pinPromptBody => 'This area is PIN-protected.';

  @override
  String get pinLabel => 'PIN (4–6 digits)';

  @override
  String get pinUnlock => 'Unlock';

  @override
  String get pinIncorrect => 'Incorrect PIN';

  @override
  String get pinSetTitle => 'Set a PIN';

  @override
  String get pinSet => 'PIN set';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'No notifications scheduled yet.';

  @override
  String get notificationsClear => 'Clear history';

  @override
  String get notificationsStatusScheduled => 'Scheduled';

  @override
  String get notificationsStatusDelivered => 'Delivered';

  @override
  String get notificationsStatusDismissed => 'Dismissed';

  @override
  String get notificationsKindSowOpensSoon => 'Sowing window opens soon';

  @override
  String get notificationsKindSowOpensToday => 'Sowing window opens today';

  @override
  String get notificationsKindSowClosesSoon => 'Sowing window closing soon';

  @override
  String get notificationsKindHarvestStarts => 'Harvest window opens';

  @override
  String get backupBlurb =>
      'Export your farms, diary entries, and saved plans as a JSON file. Use Restore to import on another device.';

  @override
  String get backupExport => 'Export backup (JSON)';

  @override
  String get backupRestore => 'Restore from JSON';

  @override
  String get backupPasteTitle => 'Paste backup JSON';

  @override
  String get backupPasteHint => 'Paste the contents of your backup file here.';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get backupRestoreFailed => 'Restore failed';

  @override
  String recoSourceTag(String sourceKey) {
    return 'RECOMMENDATION · $sourceKey';
  }

  @override
  String recoHeroTitle(String areaJerib, String cropName) {
    return 'Plant $areaJerib jerib of $cropName';
  }

  @override
  String recoHeroSubtitle(
    String targetTPerHa,
    String soilName,
    String prevCrop,
  ) {
    return 'For a $targetTPerHa t/ha target on $soilName after $prevCrop.';
  }

  @override
  String get recoBestSown => 'Best sown';

  @override
  String get recoHarvest => 'Harvest';

  @override
  String recoFertilizerSplitDose(String count) {
    return '$count bags · split: ½ at sowing, ½ at tillering';
  }

  @override
  String recoFertilizerAtSowing(String count) {
    return '$count bags · all at sowing, mixed in';
  }

  @override
  String get recoOrganicSpread =>
      'Spread before tillage · cow manure or compost';

  @override
  String recoSeedDrillRecommended(String broadcastKg) {
    return 'Drilled (recommended). For broadcast, increase to $broadcastKg kg/jerib.';
  }

  @override
  String get actionPrint => 'Print';

  @override
  String plantNowMonthHeader(String year) {
    return 'Solar Hijri $year';
  }

  @override
  String plantNowOpenWindowsCount(String count) {
    return '$count crops with open sowing windows · sorted by provincial production';
  }

  @override
  String bestProvinceCropsRanked(String count) {
    return '$count crops ranked';
  }

  @override
  String get rotationAfterCropLabel => 'After this crop';

  @override
  String rotationCandidatesEvaluated(String count) {
    return '$count candidates evaluated by FAO rules';
  }

  @override
  String get planHubFeaturedTagline => 'Recommended';

  @override
  String planHubFeaturedCta(String farmName) {
    return 'Generate now for $farmName';
  }

  @override
  String get soilSandyShort => 'Sandy';

  @override
  String get soilLoamyShort => 'Loamy';

  @override
  String get soilClayShort => 'Clay';

  @override
  String get soilSiltyShort => 'Silty';

  @override
  String get planHubFertilizerDesc =>
      'Get a per-jerib fertilizer plan tuned to your soil and crop';

  @override
  String get planHubRotationDesc => 'What to plant next, ranked by FAO rules';

  @override
  String get planHubPlantNowDesc => 'Crops with an open sowing window today';

  @override
  String get planHubBestForProvinceDesc =>
      'Crops ranked Excellent → Not recommended for your province';

  @override
  String farmsListSubtitle(int n, String area) {
    return '$n farms · $area jerib';
  }

  @override
  String get farmActiveBadge => 'Active';

  @override
  String get farmLastActivity => 'Last activity';

  @override
  String get farmLastActivityNone => 'No activity yet';

  @override
  String farmLastActivityRelative(String relative) {
    return '$relative';
  }

  @override
  String get soilPillCaption => 'Soil';

  @override
  String get knowledgeHubMonoCaption => 'MAIL · FAO';

  @override
  String get knowledgeSearchHint => 'Search crops, terms, guides…';

  @override
  String get cropDetailTabCalendar => 'Calendar';

  @override
  String get cropDetailTabFertilizer => 'Fertilizer';

  @override
  String get cropDetailTabProduction => 'Production';

  @override
  String get cropDetailTabRotation => 'Rotation';

  @override
  String get cropDetailMiniGanttCaption => 'Solar Hijri calendar';

  @override
  String get cropDetailSowWindow => 'Sowing window';

  @override
  String get cropDetailHarvestWindow => 'Harvest window';

  @override
  String get cropDetailMapCaption => 'Top producing provinces';

  @override
  String get insightsSowingWindowsTitle => 'Yearly sowing windows';

  @override
  String get insightsSowingWindowsLegendSow => 'Sow';

  @override
  String get insightsSowingWindowsLegendHarvest => 'Harvest';

  @override
  String get insightsSowingWindowsNow => 'NOW';

  @override
  String get notificationsGroupToday => 'Today';

  @override
  String get notificationsGroupThisWeek => 'This week';

  @override
  String get notificationsGroupEarlier => 'Earlier';

  @override
  String get settingsGroupPreferences => 'Preferences';

  @override
  String get settingsGroupNotificationsSecurity => 'Notifications & Security';

  @override
  String get settingsGroupData => 'Data';

  @override
  String get settingsAppVersionCaption => 'v1.0 · MAIL · FAO';

  @override
  String get settingsAboutAuthor => 'Author';

  @override
  String get settingsAboutInstitution => 'Institution';

  @override
  String get settingsAboutVersion => 'Version';

  @override
  String get settingsAboutMethodology =>
      'Recommendations are derived from MAIL (Ministry of Agriculture, Irrigation and Livestock) agronomic, crop-calendar, production, and fertilizer-import tables, augmented with FAO agro-ecological-zone and soil-atlas guidance. The DSS rule engine is deterministic and runs entirely on-device.';

  @override
  String get settingsPinChange => 'Change PIN';

  @override
  String get settingsPinSetHint =>
      'The app will now require this PIN at launch.';

  @override
  String get settingsClearEvalLog => 'Clear evaluation log';

  @override
  String get settingsClearEvalLogConfirm =>
      'Delete all logged evaluation events?';

  @override
  String get settingsClearEvalLogDone => 'Evaluation log cleared.';

  @override
  String get pressBackAgainToExit => 'Press back again to exit.';

  @override
  String get todayRecentActivity => 'Recent activity';

  @override
  String get todayRecentActivityEmpty =>
      'No activity yet. Use Log activity to record one.';

  @override
  String todayRecentActivityPlanted(String crop) {
    return 'Planted $crop';
  }

  @override
  String get knowledgeSearchEmpty => 'No matches.';

  @override
  String get knowledgeSearchTypeCrop => 'Crop';

  @override
  String get knowledgeSearchTypeGlossary => 'Glossary';

  @override
  String get notificationsGroupUpcoming => 'UPCOMING';

  @override
  String get notificationsRelativeToday => 'today';

  @override
  String notificationsRelativeInDays(String count) {
    return 'in ${count}d';
  }

  @override
  String notificationsRelativeInWeeks(String count) {
    return 'in ${count}w';
  }

  @override
  String notificationsRelativeInMonths(String count) {
    return 'in ${count}mo';
  }

  @override
  String notificationsRelativeAgoDays(String count) {
    return '${count}d ago';
  }
}
