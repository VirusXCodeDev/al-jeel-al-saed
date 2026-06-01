import 'package:flutter_bloc/flutter_bloc.dart';

enum AccountType { teacher, student, driver, parent }

class AccountTypeCubit extends Cubit<AccountType?> {
  AccountTypeCubit() : super(null);

  void select(AccountType type) => emit(type);

  String toApiValue() {
    switch (state) {
      case AccountType.teacher:
        return 'TEACHER';
      case AccountType.student:
        return 'STUDENT';
      default:
        return 'STUDENT';
    }
  }
}
