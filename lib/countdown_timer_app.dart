import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math' as math;

class CountdownTimerApp extends StatefulWidget {
  const CountdownTimerApp({super.key});

  @override
  State<CountdownTimerApp> createState() => _CountdownTimerAppState();
}

class _CountdownTimerAppState extends State<CountdownTimerApp>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _secondsRemaining = 0;
  int _initialSeconds = 0;
  bool _isTimerRunning = false;
  bool _isTimerComplete = false;
  late AnimationController _progressController;
  late AnimationController _pulseController;

  final List<int> _quickTimes = [30, 60, 300, 600, 1800, 3600];

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Thêm listener để rebuild khi text thay đổi
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    _progressController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _startTimer() {
    int? initialSeconds = int.tryParse(_controller.text);

    if (initialSeconds == null || initialSeconds <= 0) {
      return;
    }

    if (_isTimerRunning) {
      return;
    }

    _timer?.cancel();
    HapticFeedback.mediumImpact();

    setState(() {
      _secondsRemaining = initialSeconds;
      _initialSeconds = initialSeconds;
      _isTimerRunning = true;
      _isTimerComplete = false;
    });

    _runTimer();
  }

  void _runTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
        if (_secondsRemaining <= 5 && _secondsRemaining > 0) {
          HapticFeedback.lightImpact();
        }
      } else {
        setState(() {
          _isTimerRunning = false;
          _isTimerComplete = true;
        });
        _pulseController.repeat(reverse: true);
        HapticFeedback.heavyImpact();
        timer.cancel();
      }
    });
  }

  void _pauseTimer() {
    _timer?.cancel();
    setState(() {
      _isTimerRunning = false;
    });
    HapticFeedback.mediumImpact();
  }

  void _resumeTimer() {
    if (_secondsRemaining > 0 && !_isTimerRunning) {
      HapticFeedback.mediumImpact();

      setState(() {
        _isTimerRunning = true;
      });

      _runTimer();
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    _pulseController.stop();
    setState(() {
      _controller.clear();
      _secondsRemaining = 0;
      _initialSeconds = 0;
      _isTimerRunning = false;
      _isTimerComplete = false;
    });
    HapticFeedback.lightImpact();
  }

  void _setQuickTime(int seconds) {
    if (!_isTimerRunning) {
      _controller.text = seconds.toString();
      HapticFeedback.selectionClick();
    }
  }

  String _formatTime(int totalSeconds) {
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String _formatQuickTime(int seconds) {
    if (seconds >= 3600) {
      return '${(seconds / 3600).toInt()}h';
    } else if (seconds >= 60) {
      return '${(seconds / 60).toInt()}m';
    }
    return '${seconds}s';
  }

  double get _progress {
    if (_initialSeconds == 0) return 0;
    return _secondsRemaining / _initialSeconds;
  }

  Color get _timerColor {
    if (_isTimerComplete) return const Color(0xFFFF3B30);
    if (_secondsRemaining <= 10 && _isTimerRunning) return const Color(0xFFFF9500);
    return const Color(0xFF007AFF);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1C1C1E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Timer',
          style: TextStyle(
            color: Color(0xFF1C1C1E),
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // Timer Display
              _buildTimerDisplay(),

              const SizedBox(height: 32),

              // Input Section
              if (!_isTimerRunning && !_isTimerComplete) ...[
                _buildInputSection(),
                const SizedBox(height: 24),
                _buildQuickTimePicker(),
              ],

              const SizedBox(height: 32),

              // Control Buttons
              _buildControlButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimerDisplay() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Progress Circle
          SizedBox(
            width: 240,
            height: 240,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Circle
                CustomPaint(
                  size: const Size(240, 240),
                  painter: _CircleProgressPainter(
                    progress: 1.0,
                    color: Colors.grey.withOpacity(0.1),
                    strokeWidth: 12,
                  ),
                ),
                // Progress Circle
                AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, child) {
                    return CustomPaint(
                      size: const Size(240, 240),
                      painter: _CircleProgressPainter(
                        progress: _progress,
                        color: _timerColor,
                        strokeWidth: 12,
                      ),
                    );
                  },
                ),
                // Timer Text
                _isTimerComplete
                    ? AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + (_pulseController.value * 0.1),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 64,
                            color: _timerColor,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "Time's Up!",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: _timerColor,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _secondsRemaining > 0
                          ? _formatTime(_secondsRemaining)
                          : '00:00',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.w300,
                        color: _timerColor,
                        letterSpacing: -2,
                        fontFeatures: const [
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                    if (_isTimerRunning) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _timerColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _timerColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Running',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _timerColor,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Duration (seconds)',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1C1E),
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              letterSpacing: -1,
            ),
            decoration: InputDecoration(
              hintText: 'Enter seconds',
              hintStyle: TextStyle(
                color: Colors.grey.withOpacity(0.5),
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: const Color(0xFFF5F5F7),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickTimePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            'Quick Select',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
              letterSpacing: -0.2,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _quickTimes.map((seconds) {
            return InkWell(
              onTap: () => _setQuickTime(seconds),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Text(
                  _formatQuickTime(seconds),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1C1C1E),
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildControlButtons() {
    if (_isTimerComplete) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          onPressed: _resetTimer,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF007AFF),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.refresh_rounded, size: 22),
          label: const Text(
            'New Timer',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
        ),
      );
    }

    if (!_isTimerRunning && _secondsRemaining == 0) {
      // Kiểm tra xem có thể parse thành số hợp lệ không
      final canStart = _controller.text.isNotEmpty &&
          int.tryParse(_controller.text) != null &&
          int.parse(_controller.text) > 0;

      return SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          onPressed: canStart ? _startTimer : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF34C759),
            foregroundColor: Colors.white,
            elevation: 0,
            disabledBackgroundColor: Colors.grey.withOpacity(0.2),
            disabledForegroundColor: Colors.grey.withOpacity(0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.play_arrow_rounded, size: 24),
          label: const Text(
            'Start Timer',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 56,
            child: OutlinedButton.icon(
              onPressed: _resetTimer,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF007AFF),
                side: BorderSide(
                  color: const Color(0xFF007AFF).withOpacity(0.3),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 20),
              label: const Text(
                'Reset',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 56,
            child: ElevatedButton.icon(
              onPressed: _isTimerRunning ? _pauseTimer : _resumeTimer,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isTimerRunning
                    ? const Color(0xFFFF9500)
                    : const Color(0xFF34C759),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: Icon(
                _isTimerRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                size: 24,
              ),
              label: Text(
                _isTimerRunning ? 'Pause' : 'Resume',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CircleProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  _CircleProgressPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_CircleProgressPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}