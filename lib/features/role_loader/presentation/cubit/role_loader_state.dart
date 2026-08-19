sealed class RoleLoaderState {}

final class RoleLoaderLoading extends RoleLoaderState {}

final class RoleLoaderSuccess extends RoleLoaderState {
  final String role;
  RoleLoaderSuccess(this.role);
}

final class RoleLoaderError extends RoleLoaderState {
  final String message;
  RoleLoaderError(this.message);
}
