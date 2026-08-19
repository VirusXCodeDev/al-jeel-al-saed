class AttentionSummaryModel {
  final int unreadNotifications;
  final int unreadChats;
  final int pendingChallenges;
  final int overdueInvoices;
  final int pendingApprovals;
  final int pendingRadars;
  final int? daysRemainingInGrace;

  const AttentionSummaryModel({
    required this.unreadNotifications,
    required this.unreadChats,
    required this.pendingChallenges,
    required this.overdueInvoices,
    required this.pendingApprovals,
    required this.pendingRadars,
    this.daysRemainingInGrace,
  });

  /// Combined count shown on the notification bell.
  int get bellBadge => unreadNotifications + unreadChats;

  factory AttentionSummaryModel.fromJson(Map<String, dynamic> j) =>
      AttentionSummaryModel(
        unreadNotifications: (j['unreadNotifications'] as num?)?.toInt() ?? 0,
        unreadChats: (j['unreadChats'] as num?)?.toInt() ?? 0,
        pendingChallenges: (j['pendingChallenges'] as num?)?.toInt() ?? 0,
        overdueInvoices: (j['overdueInvoices'] as num?)?.toInt() ?? 0,
        pendingApprovals: (j['pendingApprovals'] as num?)?.toInt() ?? 0,
        pendingRadars: (j['pendingRadars'] as num?)?.toInt() ?? 0,
        daysRemainingInGrace: (j['daysRemainingInGrace'] as num?)?.toInt(),
      );

  static const AttentionSummaryModel empty = AttentionSummaryModel(
    unreadNotifications: 0,
    unreadChats: 0,
    pendingChallenges: 0,
    overdueInvoices: 0,
    pendingApprovals: 0,
    pendingRadars: 0,
  );
}
