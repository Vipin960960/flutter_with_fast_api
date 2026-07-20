// Represents the data structure for a Media Asset (Image/Video)
class MediaAsset {
  final int id;
  final String title;
  final String description;
  final String fileUrl;
  final DateTime uploadedAt;

  MediaAsset({
    required this.id,
    required this.title,
    required this.description,
    required this.fileUrl,
    required this.uploadedAt,
  });

  // Factory method to create an object from JSON (API response)
  factory MediaAsset.fromJson(Map<String, dynamic> json) {
    return MediaAsset(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? '',
      // The API should return the full URL (file_url field)
      fileUrl: json['file_url'] ?? '',
      uploadedAt: DateTime.parse(json['uploaded_at']),
    );
  }

  // Helper for generating mock data
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'file_url': fileUrl,
      'uploaded_at': uploadedAt.toIso8601String(),
    };
  }
}

// Conceptual class representing a file chosen for upload.
// In a real app, this would be an XFile or MultipartFile.
class FileUploadData {
  final String path; // Represents the local path/identifier of the chosen file
  final String name; // e.g., "my_photo.jpg"
  final String mimeType;

  FileUploadData({
    required this.path,
    required this.name,
    required this.mimeType,
  });
}
