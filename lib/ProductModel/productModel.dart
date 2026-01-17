class ProductModel {
  final int? id;
  final String? image;
  final String? note;

  ProductModel({
    this.id,
     this.image,
     this.note,
  });

  // Factory method to create a ProductModel from a Map (e.g., from SQLite or JSON)
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as int?,
      image: map['image'] as String,
      note: map['note'] as String,
    );
  }

  // Method to convert ProductModel into a Map (e.g., for inserting into SQLite or encoding to JSON)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'image': image,
      'note': note,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }
}
