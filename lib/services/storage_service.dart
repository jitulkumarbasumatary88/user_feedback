import 'dart:io';

import 'package:csv/csv.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:local_auth/local_auth.dart';
import 'package:media_store_plus/media_store_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:user_feedback/database/app_database.dart';

class StorageService {
  final _mediaStore = MediaStore();
  final _localAuth = LocalAuthentication();

  Future<String> getDeviceInfo() async {
    final info = await DeviceInfoPlugin().androidInfo;
    return '${info.brand} ${info.model} (Android ${info.version.release})';
  }

  Future<bool> authenticateOwner() async {
    return await _localAuth.authenticate(
      localizedReason: 'Verify your identity to export feedback CSV',
    );
  }

  Future<String> saveMediaToDownloads(String filePath) async {
    final res = await _mediaStore.saveFile(
      tempFilePath: filePath,
      dirType: DirType.download,
      dirName: DirName.download,
    );
    return res?.uri.toString() ?? filePath;
  }

  Future<String> exportCsvToDownloads(List<FeedbackEntry> items) async {
    final rows = <List<dynamic>>[
      [
        'Device Owner',
        'User Details',
        'Bug/Issue',
        'User Device',
        'Description and Media Links',
      ],
      ...items.map(
        (e) => [
          e.ownerEmail,
          '${e.firstName} ${e.lastName} | ${e.phone} | ${e.email}',
          e.topic,
          e.deviceInfo,
          '${e.description} | Media: ${e.mediaPaths}',
        ],
      ),
    ];

    final csvData = csv.encode(rows);
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.csv',
    );
    await file.writeAsString(csvData);

    final res = await _mediaStore.saveFile(
      tempFilePath: file.path,
      dirType: DirType.download,
      dirName: DirName.download,
    );
    return res?.name ?? 'feedback.csv';
  }
}
