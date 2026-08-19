import 'package:app/features/courses/data/models/category_model.dart';

sealed class CategoriesState {}

final class CategoriesInitial extends CategoriesState {}

final class CategoriesLoading extends CategoriesState {}

final class CategoriesLoaded extends CategoriesState {
  final List<CategoryModel> categories;
  CategoriesLoaded(this.categories);
}

final class CategoriesError extends CategoriesState {
  final String message;
  CategoriesError(this.message);
}
