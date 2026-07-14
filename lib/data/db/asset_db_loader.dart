import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Copies a bundled SQLite asset (e.g. `assets/data/dss.db`) into the app's
/// documents directory on first launch, then returns the on-disk file.
///
/// Drift requires a real `File` to open `NativeDatabase`; the asset blob alone
/// isn't enough. Subsequent launches detect the file is already present and
/// reuse it (read-only — the bundled DB is never written by the app).
class AssetDbLoader {
  const AssetDbLoader({required this.assetPath, required this.targetFileName});

  /// Asset key as declared in `pubspec.yaml`, e.g. `assets/data/dss.db`.
  final String assetPath;

  /// File name to write inside the app's documents directory.
  final String targetFileName;

  Future<File> ensureCopiedToDocumentsDir({
    AssetBundle? bundle,
    Directory? overrideDocumentsDir,
  }) async {
    final docDir =
        overrideDocumentsDir ?? await getApplicationDocumentsDirectory();
    final target = File(p.join(docDir.path, targetFileName));
    // Sync check is fine; we're not racing with another writer at startup.
    if (target.existsSync()) return target;

    final blob = await (bundle ?? rootBundle).load(assetPath);
    final bytes = blob.buffer.asUint8List(
      blob.offsetInBytes,
      blob.lengthInBytes,
    );
    await target.parent.create(recursive: true);
    await target.writeAsBytes(bytes, flush: true);
    return target;
  }
}
