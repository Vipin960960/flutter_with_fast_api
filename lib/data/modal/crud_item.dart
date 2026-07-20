class CRUDItem {
  final int? id;
  final String name;
  final String description;
  final int owner;

  CRUDItem({
    this.id,
    required this.name,
    required this.description,
    required this.owner,
  });

  // Factory constructor for creating a new CRUDItem instance from a Map (API response)
  factory CRUDItem.fromJson(Map<String, dynamic> json) {
    return CRUDItem(
      id: json['id'] as int?,
      name: json['name'] as String,
      description: json['description'] as String,
      owner: json['owner'] as int,
    );
  }

  // Method to convert the CRUDItem instance to a Map (API request body)
  Map<String, dynamic> toJson() {
    return {
      'id': id, // Included for update/patch, but should be ignored for create
      'name': name,
      'description': description,
      'owner': owner,
    };
  }
}
