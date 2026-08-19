import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/auth/domain/repositories/auth_repository.dart';
import 'role_loader_state.dart';

class RoleLoaderCubit extends Cubit<RoleLoaderState> {
  final AuthRepository _repo;
  RoleLoaderCubit(this._repo) : super(RoleLoaderLoading());

  Future<void> load() async {
    emit(RoleLoaderLoading());
    try {
      final user = await _repo.getMe();
      if (!isClosed) emit(RoleLoaderSuccess(user.role));
    } catch (e) {
      if (!isClosed) emit(RoleLoaderError(ApiError.messageFrom(e)));
    }
  }
}
