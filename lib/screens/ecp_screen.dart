import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/test_result.dart';

class EcpScreen extends StatefulWidget {
  const EcpScreen({super.key});

  @override
  State<EcpScreen> createState() => _EcpScreenState();
}

class _EcpScreenState extends State<EcpScreen> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';
  String _partition = '';
  Color _resultColor = Colors.grey;
  bool _tested = false;
  bool _isValid = false;

  Map<String, String> _checkAge(int age) {
    if (age <= 16) {
      return {
        'partition': 'Invalid  (≤ 16)',
        'result': 'DITOLAK: Umur terlalu muda. Minimal 17 tahun.',
      };
    } else if (age >= 17 && age <= 55) {
      return {
        'partition': 'Valid  (17 – 55)',
        'result': 'DITERIMA: Umur $age tahun memenuhi syarat.',
      };
    } else {
      return {
        'partition': 'Invalid  (≥ 56)',
        'result': 'DITOLAK: Umur terlalu tua. Maksimal 55 tahun.',
      };
    }
  }

  void _runTest() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        _result = 'Input tidak boleh kosong!';
        _partition = '-';
        _resultColor = Colors.orange;
        _isValid = false;
        _tested = true;
      });
      return;
    }

    final age = int.tryParse(text);
    if (age == null) {
      setState(() {
        _result = 'Input harus berupa angka!';
        _partition = 'Invalid (bukan integer)';
        _resultColor = Colors.red;
        _isValid = false;
        _tested = true;
      });
      return;
    }

    final check = _checkAge(age);
    final valid = check['partition']!.startsWith('Valid');

    setState(() {
      _partition = check['partition']!;
      _result = check['result']!;
      _resultColor = valid ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
      _isValid = valid;
      _tested = true;
    });
  }

  final List<TestResult> _testCases = [
    TestResult(testCase: 'TC-01', input: '10', partition: 'Invalid (≤16)', expectedOutput: 'DITOLAK', actualOutput: 'DITOLAK', passed: true),
    TestResult(testCase: 'TC-02', input: '16', partition: 'Invalid (≤16)', expectedOutput: 'DITOLAK', actualOutput: 'DITOLAK', passed: true),
    TestResult(testCase: 'TC-03', input: '17', partition: 'Valid (17–55)', expectedOutput: 'DITERIMA', actualOutput: 'DITERIMA', passed: true),
    TestResult(testCase: 'TC-04', input: '30', partition: 'Valid (17–55)', expectedOutput: 'DITERIMA', actualOutput: 'DITERIMA', passed: true),
    TestResult(testCase: 'TC-05', input: '55', partition: 'Valid (17–55)', expectedOutput: 'DITERIMA', actualOutput: 'DITERIMA', passed: true),
    TestResult(testCase: 'TC-06', input: '56', partition: 'Invalid (≥56)', expectedOutput: 'DITOLAK', actualOutput: 'DITOLAK', passed: true),
    TestResult(testCase: 'TC-07', input: '100', partition: 'Invalid (≥56)', expectedOutput: 'DITOLAK', actualOutput: 'DITOLAK', passed: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3949AB), Color(0xFF1E88E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 40),
                      Icon(Icons.category_rounded,
                          color: Colors.white, size: 40),
                      SizedBox(height: 8),
                      Text(
                        'Equivalence Class Partitioning',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFF3949AB),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE8EAF6), Color(0xFFE3F2FD)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFF3949AB20)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF3949AB),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.info_outline,
                                  color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Studi Kasus: Form Registrasi',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1A237E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Aturan: Hanya menerima umur 17 sampai 55 tahun.',
                          style: TextStyle(fontSize: 13),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _PartitionChip(
                                label: '≤ 16', color: Colors.red, isValid: false),
                            const SizedBox(width: 8),
                            _PartitionChip(
                                label: '17–55',
                                color: Colors.green,
                                isValid: true),
                            const SizedBox(width: 8),
                            _PartitionChip(
                                label: '≥ 56', color: Colors.red, isValid: false),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Input Section
                  const Text(
                    'Coba Input Manual',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _controller,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          style: const TextStyle(fontSize: 18),
                          decoration: InputDecoration(
                            hintText: 'Masukkan umur (contoh: 25)',
                            prefixIcon: const Icon(Icons.person_outline,
                                color: Color(0xFF3949AB)),
                            filled: true,
                            fillColor: const Color(0xFFF5F7FF),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                  color: Color(0xFF3949AB), width: 2),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _runTest,
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: const Text(
                              'Jalankan Pengujian',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF3949AB),
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Result Box
                  if (_tested)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _resultColor.withOpacity(0.08),
                        border:
                            Border.all(color: _resultColor.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: _resultColor.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _resultColor.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isValid
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: _resultColor,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _isValid ? 'DITERIMA' : 'DITOLAK',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: _resultColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Partisi: $_partition',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _resultColor.withOpacity(0.8),
                                  ),
                                ),
                                Text(
                                  _result,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: _resultColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Test Cases
                  Row(
                    children: [
                      const Text(
                        'Tabel Test Cases',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_testCases.where((t) => t.passed).length}/${_testCases.length} PASSED',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ..._testCases.map((tc) => _TestCaseCard(tc: tc)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PartitionChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool isValid;

  const _PartitionChip(
      {required this.label, required this.color, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: color,
            size: 14,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _TestCaseCard extends StatelessWidget {
  final TestResult tc;

  const _TestCaseCard({required this.tc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: tc.passed
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                tc.testCase.replaceAll('TC-', ''),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: tc.passed ? Colors.green : Colors.red,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Input: ${tc.input} tahun',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  tc.partition,
                  style:
                      const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: tc.passed
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              tc.passed ? '✅ PASS' : '❌ FAIL',
              style: TextStyle(
                color: tc.passed ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}