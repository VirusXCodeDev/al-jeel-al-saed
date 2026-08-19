class CategoryModel {
  final String id;
  final String name;
  final String? slug;
  final String? image;

  const CategoryModel({
    required this.id,
    required this.name,
    this.slug,
    this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> j) => CategoryModel(
        id: j['id'] as String,
        name: j['name'] as String,
        slug: j['slug'] as String?,
        image: j['image'] as String?,
      );
}
