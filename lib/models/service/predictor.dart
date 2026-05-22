class Predictor {
  static String predict({required double attendance, required double ca, required double gpa, required double studyHours, double maxGpa = 5.0}) {
    final a = (attendance.clamp(0, 100)) / 100.0;
    final c = (ca.clamp(0, 100)) / 100.0;
    final g = (gpa / maxGpa).clamp(0.0, 1.0);
    final s = (studyHours.clamp(0, 40)) / 40.0;
    const wa = 0.35, wc = 0.30, wg = 0.25, ws = 0.10;
    final score = a * wa + c * wc + g * wg + s * ws;
    if (score >= 0.75) return 'Excellent';
    if (score >= 0.5) return 'Average';
    return 'At-Risk';
  }
}