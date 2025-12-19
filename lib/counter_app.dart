import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> with SingleTickerProviderStateMixin {
  int _counter = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _updateCounter(int change) {
    setState(() {
      _counter += change;
    });
    _animationController.forward(from: 0);

    // Haptic feedback
    if (change > 0) {
      HapticFeedback.lightImpact();
    } else {
      HapticFeedback.mediumImpact();
    }
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
    _animationController.forward(from: 0);
    HapticFeedback.heavyImpact();
  }

  Color get _counterColor {
    if (_counter > 0) return const Color(0xFF2E7D32);
    if (_counter < 0) return const Color(0xFFC62828);
    return const Color(0xFF424242);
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
          'Counter',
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
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  kToolbarHeight,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // Main Counter Display
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    padding: const EdgeInsets.all(48),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Label
                        Text(
                          'Current Count',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Counter Value with Animation
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: Text(
                              '$_counter',
                              style: TextStyle(
                                fontSize: 96,
                                fontWeight: FontWeight.w700,
                                color: _counterColor,
                                height: 1.0,
                                letterSpacing: -2,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Status Indicator
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: _counterColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _counter > 0
                                    ? Icons.trending_up
                                    : _counter < 0
                                    ? Icons.trending_down
                                    : Icons.remove,
                                size: 16,
                                color: _counterColor,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _counter > 0
                                    ? 'Positive'
                                    : _counter < 0
                                    ? 'Negative'
                                    : 'Neutral',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _counterColor,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Control Panel
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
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
                      children: [
                        // Primary Actions
                        Row(
                          children: [
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.remove,
                                label: 'Decrease',
                                color: const Color(0xFFFF3B30),
                                onPressed: () => _updateCounter(-1),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.add,
                                label: 'Increase',
                                color: const Color(0xFF34C759),
                                onPressed: () => _updateCounter(1),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Quick Actions
                        Row(
                          children: [
                            Expanded(
                              child: _QuickActionButton(
                                label: '-10',
                                onPressed: () => _updateCounter(-10),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionButton(
                                label: '-5',
                                onPressed: () => _updateCounter(-5),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionButton(
                                label: '+5',
                                onPressed: () => _updateCounter(5),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _QuickActionButton(
                                label: '+10',
                                onPressed: () => _updateCounter(10),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Reset Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: OutlinedButton.icon(
                            onPressed: _counter != 0 ? _resetCounter : null,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF007AFF),
                              side: BorderSide(
                                color: _counter != 0
                                    ? const Color(0xFF007AFF).withOpacity(0.3)
                                    : Colors.grey.withOpacity(0.2),
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            icon: Icon(
                              Icons.refresh_rounded,
                              size: 20,
                              color: _counter != 0 ? const Color(0xFF007AFF) : Colors.grey,
                            ),
                            label: Text(
                              'Reset Counter',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.3,
                                color: _counter != 0 ? const Color(0xFF007AFF) : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _QuickActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF1C1C1E),
          side: BorderSide(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
      ),
    );
  }
}