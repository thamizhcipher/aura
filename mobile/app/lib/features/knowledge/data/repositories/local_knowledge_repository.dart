import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class LocalKnowledgeRepository {
  Future<File?> pickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null) return null;

    final original = File(result.files.single.path!);

    final appDir = await getApplicationDocumentsDirectory();

    final knowledgeDir = Directory(
      '${appDir.path}/knowledge',
    );

    if (!knowledgeDir.existsSync()) {
      knowledgeDir.createSync(recursive: true);
    }

    final copied = await original.copy(
      p.join(
        knowledgeDir.path,
        result.files.single.name,
      ),
    );

    return copied;
  }
}