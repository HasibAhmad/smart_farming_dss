import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:smart_farming_dss/data/db/user_state_tables.dart';

part 'user_state_database.g.dart';

/// Writable on-device database holding all user-generated data: farms, crop
/// diary entries, saved recommendations, notification logs, evaluation event
/// log, and app settings. Lives separately from the bundled read-only
/// `dss.db` so reference-data updates can ship via app updates without
/// disturbing user content.
@DriftDatabase(
  tables: [
    Farms,
    CropDiaryEntries,
    Recommendations,
    RecommendationsPdf,
    NotificationsLog,
    EvaluationEvents,
    AppSettings,
  ],
)
class UserStateDatabase extends _$UserStateDatabase {
  UserStateDatabase(super.executor);

  factory UserStateDatabase.openOnDevice({String fileName = 'user_state.db'}) {
    return UserStateDatabase(
      LazyDatabase(() async {
        final dir = await getApplicationDocumentsDirectory();
        final file = File(p.join(dir.path, fileName));
        return NativeDatabase.createInBackground(file);
      }),
    );
  }

  factory UserStateDatabase.inMemory() =>
      UserStateDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
  );
}
