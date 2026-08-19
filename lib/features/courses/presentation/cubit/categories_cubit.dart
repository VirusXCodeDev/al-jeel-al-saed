import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final CoursesRemoteDatasource _datasource;

  CategoriesCubit(this._datasource) : super(CategoriesInitial());

  Future<void> load() async {
    emit(CategoriesLoading());
    try {
      final list = await _datasource.getCategories();
      emit(CategoriesLoaded(list));
    } catch (e) {
      emit(CategoriesError(ApiError.messageFrom(e)));
    }
  }
}
