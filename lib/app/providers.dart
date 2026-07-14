import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/core/notifications/local_notification_gateway.dart';
import 'package:smart_farming_dss/core/notifications/notification_gateway.dart';
import 'package:smart_farming_dss/core/notifications/notification_orchestrator.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_agronomic_guideline_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_app_settings_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_calendar_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_crop_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_diary_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_evaluation_events_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_farm_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_notifications_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_production_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_province_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_recommendations_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_rotation_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_soil_repository.dart';
import 'package:smart_farming_dss/domain/repositories/agronomic_guideline_repository.dart';
import 'package:smart_farming_dss/domain/repositories/app_settings_repository.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';
import 'package:smart_farming_dss/domain/repositories/diary_repository.dart';
import 'package:smart_farming_dss/domain/repositories/evaluation_events_repository.dart';
import 'package:smart_farming_dss/domain/repositories/farm_repository.dart';
import 'package:smart_farming_dss/domain/repositories/notifications_repository.dart';
import 'package:smart_farming_dss/domain/repositories/production_repository.dart';
import 'package:smart_farming_dss/domain/repositories/province_repository.dart';
import 'package:smart_farming_dss/domain/repositories/recommendations_repository.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';
import 'package:smart_farming_dss/domain/repositories/soil_repository.dart';
import 'package:smart_farming_dss/domain/usecases/build_recommendation.dart';

/// App-wide DI: the two databases plus a repository provider per entity.
///
/// Tests override `dssDatabaseProvider` and `userStateDatabaseProvider` with
/// in-memory drift instances. All downstream repository providers fan out
/// from those, so a single override at the database layer reaches every
/// feature without per-test repository wiring.

final dssDatabaseProvider = Provider<DssDatabase>((ref) {
  final db = DssDatabase.openBundled();
  ref.onDispose(db.close);
  return db;
});

final userStateDatabaseProvider = Provider<UserStateDatabase>((ref) {
  final db = UserStateDatabase.openOnDevice();
  ref.onDispose(db.close);
  return db;
});

// --- Bundled-DB repositories ----------------------------------------------

final cropRepositoryProvider = Provider<CropRepository>(
  (ref) => DriftCropRepository(ref.watch(dssDatabaseProvider)),
);

final provinceRepositoryProvider = Provider<ProvinceRepository>(
  (ref) => DriftProvinceRepository(ref.watch(dssDatabaseProvider)),
);

final agronomicGuidelineRepositoryProvider =
    Provider<AgronomicGuidelineRepository>((ref) {
      return DriftAgronomicGuidelineRepository(ref.watch(dssDatabaseProvider));
    });

final calendarRepositoryProvider = Provider<CalendarRepository>(
  (ref) => DriftCalendarRepository(ref.watch(dssDatabaseProvider)),
);

final productionRepositoryProvider = Provider<ProductionRepository>(
  (ref) => DriftProductionRepository(ref.watch(dssDatabaseProvider)),
);

final soilRepositoryProvider = Provider<SoilRepository>(
  (ref) => DriftSoilRepository(ref.watch(dssDatabaseProvider)),
);

final rotationRepositoryProvider = Provider<RotationRepository>(
  (ref) => DriftRotationRepository(ref.watch(dssDatabaseProvider)),
);

// --- User-state-DB repositories -------------------------------------------

final farmRepositoryProvider = Provider<FarmRepository>(
  (ref) => DriftFarmRepository(ref.watch(userStateDatabaseProvider)),
);

final diaryRepositoryProvider = Provider<DiaryRepository>(
  (ref) => DriftDiaryRepository(ref.watch(userStateDatabaseProvider)),
);

final appSettingsRepositoryProvider = Provider<AppSettingsRepository>(
  (ref) => DriftAppSettingsRepository(ref.watch(userStateDatabaseProvider)),
);

final recommendationsRepositoryProvider = Provider<RecommendationsRepository>(
  (ref) => DriftRecommendationsRepository(ref.watch(userStateDatabaseProvider)),
);

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => DriftNotificationsRepository(ref.watch(userStateDatabaseProvider)),
);

final evaluationEventsRepositoryProvider = Provider<EvaluationEventsRepository>(
  (ref) {
    return DriftEvaluationEventsRepository(
      ref.watch(userStateDatabaseProvider),
    );
  },
);

// --- Notifications --------------------------------------------------------

/// Production notification gateway. Wraps `flutter_local_notifications`.
/// Tests override this with a `FakeNotificationGateway`.
final notificationGatewayProvider = Provider<NotificationGateway>((ref) {
  // Empty copy maps are fine for the provider seam — the real localised
  // copy is plumbed in from main.dart once the AppL10n delegate has
  // resolved. Tests don't need the copy at all.
  return LocalNotificationGateway(
    copy: const NotificationCopyResolver(titles: {}, bodies: {}),
  );
});

final notificationOrchestratorProvider = Provider<NotificationOrchestrator>((
  ref,
) {
  return NotificationOrchestrator(
    gateway: ref.watch(notificationGatewayProvider),
    farms: ref.watch(farmRepositoryProvider),
    diary: ref.watch(diaryRepositoryProvider),
    calendar: ref.watch(calendarRepositoryProvider),
    notificationsLog: ref.watch(notificationsRepositoryProvider),
    settings: ref.watch(appSettingsRepositoryProvider),
  );
});

// --- Use cases ------------------------------------------------------------

final buildRecommendationProvider = Provider<BuildRecommendation>((ref) {
  return BuildRecommendation(
    cropRepo: ref.watch(cropRepositoryProvider),
    agronomicRepo: ref.watch(agronomicGuidelineRepositoryProvider),
    calendarRepo: ref.watch(calendarRepositoryProvider),
    rotationRepo: ref.watch(rotationRepositoryProvider),
    soilRepo: ref.watch(soilRepositoryProvider),
    productionRepo: ref.watch(productionRepositoryProvider),
  );
});
