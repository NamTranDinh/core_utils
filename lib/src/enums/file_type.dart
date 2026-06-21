import 'package:path/path.dart' as p;

/// Categorizes files by their type based on file extension.
///
/// Supports common file types used in mobile applications, including images,
/// videos, documents, and archives.
enum FileType {
  /// Image file (jpg, png, gif, webp, bmp, heic, svg).
  image,
  /// Video file (mp4, avi, mov, wmv, flv, mkv, webm).
  video,
  /// Audio file (mp3, wav, m4a, aac, flac, ogg).
  audio,
  /// PDF document.
  pdf,
  /// Document file (doc, docx, odt, rtf, txt).
  doc,
  /// PowerPoint presentation (ppt, pptx, odp).
  ppt,
  /// Excel or spreadsheet file (xls, xlsx, ods, csv).
  excel,
  /// Compressed archive (zip, rar, 7z, tar, gz).
  archive,
  /// The file type could not be determined.
  unknown;

  static const _imageExts = {'.jpg', '.jpeg', '.png', '.gif', '.webp', '.bmp', '.heic', '.svg'};
  static const _videoExts = {'.mp4', '.avi', '.mov', '.wmv', '.flv', '.mkv', '.webm'};
  static const _audioExts = {'.mp3', '.wav', '.m4a', '.aac', '.flac', '.ogg'};
  static const _docExts = {'.doc', '.docx', '.odt', '.rtf', '.txt'};
  static const _pptExts = {'.ppt', '.pptx', '.odp'};
  static const _excelExts = {'.xls', '.xlsx', '.ods', '.csv'};
  static const _archiveExts = {'.zip', '.rar', '.7z', '.tar', '.gz'};

  /// Determines file type from a file [filePath] by its extension.
  static FileType fromPath(String filePath) {
    final ext = p.extension(filePath).toLowerCase();
    if (_imageExts.contains(ext)) return FileType.image;
    if (_videoExts.contains(ext)) return FileType.video;
    if (_audioExts.contains(ext)) return FileType.audio;
    if (ext == '.pdf') return FileType.pdf;
    if (_docExts.contains(ext)) return FileType.doc;
    if (_pptExts.contains(ext)) return FileType.ppt;
    if (_excelExts.contains(ext)) return FileType.excel;
    if (_archiveExts.contains(ext)) return FileType.archive;
    return FileType.unknown;
  }
}
