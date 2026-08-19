import 'package:app/features/attention/data/models/attention_summary_model.dart';

sealed class AttentionState {}

final class AttentionInitial extends AttentionState {}

final class AttentionLoaded extends AttentionState {
  final AttentionSummaryModel summary;
  AttentionLoaded(this.summary);
}
