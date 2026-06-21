import 'dart:io';
import 'package:path/path.dart' as p;

/// File size and path helper properties on [File].
extension FileExtension on File {
  /// Gets the file size in bytes.
  int get sizeInBytes => lengthSync();

  /// Gets the file size in kilobytes.
  double get sizeInKB => sizeInBytes / 1024;

  /// Gets the file size in megabytes.
  double get sizeInMB => sizeInBytes / (1024 * 1024);

  /// Gets the file name including extension.
  /// 
  /// Example: `/path/to/file.txt` → `file.txt`.
  String get name => p.basename(path);

  /// Gets the file name without extension.
  /// 
  /// Example: `/path/to/file.txt` → `file`.
  String get nameWithoutExtension => p.basenameWithoutExtension(path);

  /// Gets the file extension in lowercase, including the leading dot.
  /// 
  /// Example: `/path/to/file.TXT` → `.txt`.
  String get extension => p.extension(path).toLowerCase();
}
