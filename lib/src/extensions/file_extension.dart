import 'dart:io';
import 'package:path/path.dart' as p;

extension FileExtension on File {
  int get sizeInBytes => lengthSync();

  double get sizeInKB => sizeInBytes / 1024;

  double get sizeInMB => sizeInBytes / (1024 * 1024);

  String get name => p.basename(path);

  String get nameWithoutExtension => p.basenameWithoutExtension(path);

  String get extension => p.extension(path).toLowerCase();
}
