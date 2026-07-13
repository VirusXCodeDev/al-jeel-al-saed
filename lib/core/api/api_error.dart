class ApiError {
  final String message;
  final int? statusCode;
  // Field-level validation errors e.g. {"email": ["already taken"]}
  final Map<String, dynamic>? errors;

  const ApiError({
    required this.message,
    this.statusCode,
    this.errors,
  });

  @override
  String toString() => message;

  static String messageFrom(Object e) {
    if (e is ApiError) return e.message;
    final msg = e.toString();
    return msg.startsWith('Exception: ') ? msg.substring(11) : msg;
  }
}
