import 'package:flutter/material.dart';

enum LoginState { attempt1, attempt2, attempt3, loggedIn, locked }

class SttScreen extends StatefulWidget {
  const SttScreen({super.key});

  @override
  State<SttScreen> createState() => _SttScreenState();
}

class _SttScreenState extends State<SttScreen> {
  LoginState _currentState = LoginState.attempt1;
  final TextEditingController _userCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  final List<Map<String, String>> _log = [];
  bool _obscure = true;

  static const String _correctUser = 'bertha';
  static const String _correctPass = 'A123B';

  String get _stateLabel {
    switch (_currentState) {
      case LoginState.attempt1:
        return 'Percobaan Pertama';
      case LoginState.attempt2:
        return 'Percobaan Kedua';
      case LoginState.attempt3:
        return 'Percobaan Ketiga';
      case LoginState.loggedIn:
        return 'Login Berhasil ✅';
      case LoginState.locked:
        return 'Akun Dikunci 🔒';
    }
  }

  int get _attemptNumber {
    switch (_currentState) {
      case LoginState.attempt1:
        return 1;
      case LoginState.attempt2:
        return 2;
      case LoginState.attempt3:
        return 3;
      default:
        return 0;
    }
  }

  Color get _stateColor {
    switch (_currentState) {
      case LoginState.loggedIn:
        return const Color(0xFF2E7D32);
      case LoginState.locked:
        return const Color(0xFFC62828);
      default:
        return const Color(0xFF00695C);
    }
  }

  void _tryLogin() {
    if (_currentState == LoginState.loggedIn ||
        _currentState == LoginState.locked) return;

    final user = _userCtrl.text.trim();
    final pass = _passCtrl.text.trim();
    final isCorrect = user == _correctUser && pass == _correctPass;

    final fromState = _stateLabel;
    LoginState nextState;
    String event;

    if (isCorrect) {
      nextState = LoginState.loggedIn;
      event = 'Pass ✅';
    } else {
      event = 'Gagal ❌';
      switch (_currentState) {
        case LoginState.attempt1:
          nextState = LoginState.attempt2;
          break;
        case LoginState.attempt2:
          nextState = LoginState.attempt3;
          break;
        case LoginState.attempt3:
          nextState = LoginState.locked;
          break;
        default:
          nextState = _currentState;
      }
    }

    setState(() {
      _log.add({
        'from': fromState,
        'event': event,
        'to': _getStateLabel(nextState),
        'input': '$user / $pass',
      });
      _currentState = nextState;
    });

    _userCtrl.clear();
    _passCtrl.clear();
  }

  String _getStateLabel(LoginState s) {
    switch (s) {
      case LoginState.attempt1:
        return 'Percobaan Pertama';
      case LoginState.attempt2:
        return 'Percobaan Kedua';
      case LoginState.attempt3:
        return 'Percobaan Ketiga';
      case LoginState.loggedIn:
        return 'Login Berhasil ✅';
      case LoginState.locked:
        return 'Akun Dikunci 🔒';
    }
  }

  int _stateIndex(LoginState s) {
    switch (s) {
      case LoginState.attempt1:
        return 0;
      case LoginState.attempt2:
        return 1;
      case LoginState.attempt3:
        return 2;
      case LoginState.locked:
        return 3;
      case LoginState.loggedIn:
        return 4;
    }
  }

  void _reset() {
    setState(() {
      _currentState = LoginState.attempt1;
      _log.clear();
      _userCtrl.clear();
      _passCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDone = _currentState == LoginState.loggedIn ||
        _currentState == LoginState.locked;

    return Scaffold(
      backgroundColor: const Color(0xFFF0FAF8),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF00695C), Color(0xFF26A69A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 40),
                      Icon(
                        Icons.device_hub_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'State Transition Testing',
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
            backgroundColor: const Color(0xFF00695C),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: _reset,
                tooltip: 'Reset',
              ),
            ],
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
                        colors: [Color(0xFFE0F2F1), Color(0xFFE8F5E9)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00695C),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.info_outline,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Studi Kasus: Sistem Login',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF00695C),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _InfoRow(
                          icon: Icons.person,
                          label: 'Username',
                          value: 'bertha',
                        ),
                        const SizedBox(height: 4),
                        _InfoRow(
                          icon: Icons.lock,
                          label: 'Password',
                          value: 'A123B',
                        ),
                        const SizedBox(height: 4),
                        _InfoRow(
                          icon: Icons.warning_amber,
                          label: 'Aturan',
                          value: 'Maks 3x percobaan',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // State Diagram
                  _buildStateDiagram(),
                  const SizedBox(height: 16),

                  // Current State Banner
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _stateColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: _stateColor.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _currentState == LoginState.loggedIn
                                ? Icons.check_circle
                                : _currentState == LoginState.locked
                                    ? Icons.lock
                                    : Icons.radio_button_checked,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'State Sekarang',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              _stateLabel,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        if (!isDone) ...[
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Sisa: ${4 - _attemptNumber}x',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Login Form atau Result
                  if (!isDone) ...[
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Form Login',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Color(0xFF00695C),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: _userCtrl,
                            decoration: InputDecoration(
                              labelText: 'Username',
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color(0xFF00695C),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF0FAF8),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF00695C),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _passCtrl,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(
                                Icons.lock_outline,
                                color: Color(0xFF00695C),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xFF00695C),
                                ),
                                onPressed: () =>
                                    setState(() => _obscure = !_obscure),
                              ),
                              filled: true,
                              fillColor: const Color(0xFFF0FAF8),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF00695C),
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _tryLogin,
                              icon: const Icon(Icons.login_rounded),
                              label: const Text(
                                'Login Sekarang',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF00695C),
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
                  ] else ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: _stateColor.withOpacity(0.15),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: _stateColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _currentState == LoginState.loggedIn
                                  ? Icons.check_circle_rounded
                                  : Icons.lock_rounded,
                              color: _stateColor,
                              size: 56,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _currentState == LoginState.loggedIn
                                ? 'Login Berhasil!'
                                : 'Akun Dikunci!',
                            style: TextStyle(
                              color: _stateColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _currentState == LoginState.loggedIn
                                ? 'Selamat datang, Bertha 👋'
                                : 'Akun dikunci setelah 3x gagal login.',
                            style: TextStyle(
                              color: _stateColor.withOpacity(0.7),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _reset,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Reset & Ulangi'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _stateColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),

                  // Log Transisi
                  Row(
                    children: [
                      const Text(
                        'Log Transisi State',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF00695C),
                        ),
                      ),
                      const Spacer(),
                      if (_log.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE0F2F1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_log.length} transisi',
                            style: const TextStyle(
                              color: Color(0xFF00695C),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_log.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'Belum ada transisi.\nCoba login untuk memulai.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    )
                  else
                    ..._log.asMap().entries.map((entry) {
                      final i = entry.key;
                      final log = entry.value;
                      final isPass = log['event']!.contains('✅');
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isPass
                                ? Colors.green.withOpacity(0.3)
                                : Colors.red.withOpacity(0.3),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: isPass
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.red.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  '${i + 1}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isPass
                                        ? Colors.green
                                        : Colors.red,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${log['from']} → ${log['to']}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    'Input: ${log['input']}  •  ${log['event']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStateDiagram() {
    final states = [
      LoginState.attempt1,
      LoginState.attempt2,
      LoginState.attempt3,
      LoginState.locked,
    ];
    final labels = ['P1', 'P2', 'P3', '🔒'];
    final fullLabels = [
      'Percobaan\nPertama',
      'Percobaan\nKedua',
      'Percobaan\nKetiga',
      'Akun\nDikunci',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Diagram Alur State',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF00695C),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(states.length, (i) {
              final isActive = _currentState == states[i];
              final isPassed = _stateIndex(_currentState) >
                  _stateIndex(states[i]);

              return Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        if (i > 0)
                          Expanded(
                            child: Container(
                              height: 2,
                              color: isPassed
                                  ? const Color(0xFF00695C)
                                  : Colors.grey[300],
                            ),
                          ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF00695C)
                                : isPassed
                                    ? const Color(0xFF00695C)
                                        .withOpacity(0.3)
                                    : Colors.grey[100],
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isActive || isPassed
                                  ? const Color(0xFF00695C)
                                  : Colors.grey[300]!,
                              width: isActive ? 3 : 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              labels[i],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isActive
                                    ? Colors.white
                                    : isPassed
                                        ? const Color(0xFF00695C)
                                        : Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        if (i < states.length - 1)
                          Expanded(
                            child: Container(
                              height: 2,
                              color: Colors.grey[300],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      fullLabels[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isActive
                            ? const Color(0xFF00695C)
                            : Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          if (_currentState == LoginState.loggedIn)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: const Text(
                '✅ Login Berhasil dari percobaan manapun',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF00695C)),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF00695C),
          ),
        ),
      ],
    );
  }
}