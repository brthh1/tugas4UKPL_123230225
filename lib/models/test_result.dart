class TestResult {
  final String testCase;
  final String input;
  final String partition;
  final String expectedOutput;
  final String actualOutput;
  final bool passed;

  TestResult({
    required this.testCase,
    required this.input,
    required this.partition,
    required this.expectedOutput,
    required this.actualOutput,
    required this.passed,
  });
}