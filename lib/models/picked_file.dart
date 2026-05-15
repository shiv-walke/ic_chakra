import 'dart:typed_data';

/// Model representing a picked file with metadata
class PickedFile {
  /// Name of the file (e.g., 'document.pdf')
  final String name;

  /// Size of file in bytes
  final int sizeInBytes;

  /// File contents as bytes
  final Uint8List bytes;

  const PickedFile({
    required this.name,
    required this.sizeInBytes,
    required this.bytes,
  });

  /// Get file extension (e.g., 'pdf' from 'document.pdf')
  String get extension {
    final parts = name.split('.');
    return parts.isNotEmpty ? parts.last.toLowerCase() : '';
  }

  /// Get file size formatted as string (e.g., '2.5 MB')
  String get sizeFormatted {
    if (sizeInBytes < 1024) {
      return '$sizeInBytes B';
    } else if (sizeInBytes < 1024 * 1024) {
      return '${(sizeInBytes / 1024).toStringAsFixed(2)} KB';
    } else if (sizeInBytes < 1024 * 1024 * 1024) {
      return '${(sizeInBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(sizeInBytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PickedFile &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          sizeInBytes == other.sizeInBytes;

  @override
  int get hashCode => name.hashCode ^ sizeInBytes.hashCode;
}
