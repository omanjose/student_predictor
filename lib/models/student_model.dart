class Student {
  int? id;
  String studentId;
  double attendance;
  double caScore;
  double gpa;
  double studyHours;
  String prediction;
  String createdAt;


  Student({this.id, required this.studentId, required this.attendance, required this.caScore, required this.gpa, required this.studyHours, required this.prediction, required this.createdAt});


  Map<String, dynamic> toMap() => {
    'id': id,
    'studentId': studentId,
    'attendance': attendance,
    'caScore': caScore,
    'gpa': gpa,
    'studyHours': studyHours,
    'prediction': prediction,
    'createdAt': createdAt,
  };


  factory Student.fromMap(Map<String, dynamic> m) => Student(
    id: m['id'] as int?,
    studentId: m['studentId'] as String,
    attendance: (m['attendance'] as num).toDouble(),
    caScore: (m['caScore'] as num).toDouble(),
    gpa: (m['gpa'] as num).toDouble(),
    studyHours: (m['studyHours'] as num).toDouble(),
    prediction: m['prediction'] as String,
    createdAt: m['createdAt'] as String,
  );
}