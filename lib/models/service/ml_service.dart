import 'package:student_predictor/models/service/predictor.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class MLService {
  Interpreter? _interpreter;
  bool _ready = false;

  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('model.tflite');
      _ready = true;
    } catch (e) {
      print('TFLite load failed: \$e');
      _interpreter = null;
      _ready = false;
    }
  }

  bool get isReady => _ready && _interpreter != null;

  // Example inference expecting 4 inputs -> returns index
  List<double> _normalizeInputs(
    double attendance,
    double ca,
    double gpa,
    double studyHours, {
    double maxGpa = 5.0,
  }) {
    final a = (attendance.clamp(0, 100)) / 100.0;
    final c = (ca.clamp(0, 100)) / 100.0;
    final g = (gpa / maxGpa).clamp(0.0, 1.0);
    final s = (studyHours.clamp(0, 40)) / 40.0;
    return [a, c, g, s];
  }

  Future<String> predict({
    required double attendance,
    required double ca,
    required double gpa,
    required double studyHours,
  }) async {
    if (isReady && _interpreter != null) {
      final input = _normalizeInputs(attendance, ca, gpa, studyHours);
      try {
        var inputTensor = [input];
        var output = List.filled(1 * 3, 0.0).reshape([1, 3]);
        _interpreter!.run(inputTensor, output);
        final out = (output as List).first as List;
        final idx = out
            .asMap()
            .entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
        return idx == 0 ? 'Excellent' : (idx == 1 ? 'Average' : 'At-Risk');
      } catch (e) {
        print('TFLite inference error: \$e');
      }
    }
    // fallback heuristic
    return Predictor.predict(
      attendance: attendance,
      ca: ca,
      gpa: gpa,
      studyHours: studyHours,
    );
  }
}
