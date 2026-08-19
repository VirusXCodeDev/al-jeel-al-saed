import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/attention/data/datasources/attention_datasource.dart';
import 'package:app/features/attention/data/models/attention_summary_model.dart';
import 'attention_state.dart';

class AttentionCubit extends Cubit<AttentionState> {
  final AttentionDatasource _ds;
  Timer? _timer;

  AttentionCubit(this._ds) : super(AttentionInitial());

  /// Fetch once and start a 60-second polling loop.
  void startPolling() {
    _timer?.cancel();
    _fetch();
    _timer = Timer.periodic(const Duration(seconds: 60), (_) => _fetch());
  }

  /// One-shot refresh — call after the user reads notifications or sends a message.
  Future<void> refresh() => _fetch();

  Future<void> _fetch() async {
    try {
      final summary = await _ds.getSummary();
      if (!isClosed) emit(AttentionLoaded(summary));
    } catch (_) {
      // Silent failure — emit zeros so badges clear rather than freeze
      if (!isClosed && state is AttentionInitial) {
        emit(AttentionLoaded(AttentionSummaryModel.empty));
      }
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
