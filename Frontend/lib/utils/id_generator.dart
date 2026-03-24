class IdGenerator {
  static String generate() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final random = now % 100000;
    return '${now}_$random';
  }
}
