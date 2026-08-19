import 'package:app/core/api/api_service.dart';
import 'package:app/core/utils/endpoints.dart';
import '../models/question_model.dart';
import '../models/quiz_attempt_model.dart';
import '../models/quiz_model.dart';

class QuizDatasource {
  final ApiService _api;
  QuizDatasource(this._api);

  Future<QuizModel> fetchMeta(String quizId) async {
    final response =
        await _api.get(QuizEndpoints.meta(quizId)) as Map<String, dynamic>;
    final inner = response['data'];
    final quizJson = inner is Map<String, dynamic>
        ? ((inner['quiz'] as Map<String, dynamic>?) ?? inner)
        : response;
    return QuizModel.fromJson(quizJson);
  }

  Future<List<QuestionModel>> fetchQuestions(String quizId) async {
    final response = await _api.get(
      QuizEndpoints.questions,
      queryParameters: {'quizId': quizId},
    ) as Map<String, dynamic>;
    final inner = response['data'];
    final List<dynamic> list = inner is List
        ? inner
        : inner is Map
            ? ((inner['questions'] ?? inner['items'] ?? []) as List<dynamic>)
            : [];
    return list
        .map((q) => QuestionModel.fromJson(q as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.position.compareTo(b.position));
  }

  Future<QuizAttemptModel> submitQuiz({
    required String quizId,
    required List<Map<String, dynamic>> answers,
  }) async {
    final response = await _api.post(
      QuizEndpoints.submit(quizId),
      {'answers': answers},
    ) as Map<String, dynamic>;
    final inner = response['data'] as Map<String, dynamic>? ?? response;
    return QuizAttemptModel.fromJson(inner);
  }
}
