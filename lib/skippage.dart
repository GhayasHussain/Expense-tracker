import 'package:expensetracker/dashboard.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class Skippart extends StatefulWidget {
  const Skippart({super.key});

  @override
  State<Skippart> createState() => _ExpenseTrackerProAppState();
}

class _ExpenseTrackerProAppState extends State<Skippart> {
  String _currentScreen = 'onboarding';
  int _onboardingStep = 0;
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
  }

  void _startSplashTimer() {
    Timer(const Duration(seconds: 3), () {
      setState(() {
        _currentScreen = 'onboarding';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentScreen) {
      case 'onboarding':
        return _buildOnboardingScreen();
      case 'auth-choice':
        return _buildAuthChoice();
      case 'login':
        return _buildLoginScreen();
      case 'signup':
        return _buildSignupScreen();
      case 'dashboard':
        return ExpenseDashboard();
      default:
        return _buildOnboardingScreen();
    }
  }


  Widget _buildLoadingDot(int delay) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, -10 * value),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  Widget _buildOnboardingScreen() {
    final onboardingData = [
      {
        'title': 'Track Every Penny',
        'description': 'Monitor all your income and expenses with beautiful visualizations. Everything stored locally on your device.',
        'emoji': '💰',
        'gradient': [Custom2Colors.emerald.shade500, Colors.teal.shade500],
      },
      {
        'title': 'Never Miss a Bill',
        'description': 'Set up recurring bill reminders and get notified before due dates. Stay on top of your finances effortlessly.',
        'emoji': '🔔',
        'gradient': [Colors.blue.shade500, Colors.cyan.shade500],
      },
      {
        'title': 'AI-Powered Insights',
        'description': 'Get personalized saving tips and spending insights powered by local AI analysis of your patterns.',
        'emoji': '✨',
        'gradient': [Colors.purple.shade500, Colors.pink.shade500],
      },
      {
        'title': 'Budget Like a Pro',
        'description': 'Set budgets for different categories and track your progress. Achieve your financial goals faster.',
        'emoji': '🎯',
        'gradient': [Colors.orange.shade500, Colors.red.shade500],
      },
    ];

    final current = onboardingData[_onboardingStep];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Custom2Colors.slate.shade900,
              Custom2Colors.emerald.shade900,
              Custom2Colors.slate.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 192,
                        height: 192,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: current['gradient'] as List<Color>),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (current['gradient'] as List<Color>)[0].withOpacity(0.5),
                              blurRadius: 48,
                              offset: const Offset(0, 20),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            current['emoji'] as String,
                            style: const TextStyle(fontSize: 80),
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      Text(
                        current['title'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        current['description'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Custom2Colors.emerald.shade200,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    4,
                        (index) => Container(
                      width: index == _onboardingStep ? 32 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: index == _onboardingStep ? Colors.white : Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _currentScreen = 'auth-choice';
                        });
                      },
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    Row(
                      children: [
                        if (_onboardingStep > 0)
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _onboardingStep--;
                              });
                            },
                            icon: const Icon(Icons.chevron_left, color: Colors.white),
                          ),
                        ElevatedButton(
                          onPressed: () {
                            if (_onboardingStep < 3) {
                              setState(() {
                                _onboardingStep++;
                              });
                            } else {
                              setState(() {
                                _currentScreen = 'auth-choice';
                              });
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Custom2Colors.emerald.shade600,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          ),
                          child: Row(
                            children: [
                              Text(_onboardingStep == 3 ? 'Get Started' : 'Next'),
                              const SizedBox(width: 8),
                              const Icon(Icons.chevron_right, size: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuthChoice() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Custom2Colors.slate.shade900,
              Custom2Colors.emerald.shade900,
              Custom2Colors.slate.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    size: 64,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Welcome to ExpensePro',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Take control of your finances',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFFCCFBF1),
                  ),
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentScreen = 'signup';
                      });
                    },
                    icon: const Icon(Icons.person_add),
                    label: const Text('Create Account', style: TextStyle(fontSize: 16)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Custom2Colors.emerald.shade600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _currentScreen = 'login';
                      });
                    },
                    icon: const Icon(Icons.login),
                    label: const Text('Sign In', style: TextStyle(fontSize: 16)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withOpacity(0.2)),
                    ),
                  ),
                ),
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildFeatureItem('100%', 'Offline'),
                    _buildFeatureItem('AI', 'Insights'),
                    _buildFeatureItem('Secure', 'Local Data'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String title, String subtitle) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: Custom2Colors.emerald.shade200,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginScreen() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Custom2Colors.slate.shade900,
              Custom2Colors.emerald.shade900,
              Custom2Colors.slate.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentScreen = 'auth-choice';
                    });
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Continue managing your finances',
                            style: TextStyle(
                              fontSize: 16,
                              color: Custom2Colors.emerald.shade200,
                            ),
                          ),
                          const SizedBox(height: 48),
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: const Icon(Icons.email),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                              ),
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            obscureText: !_showPassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility),
                                onPressed: () {
                                  setState(() {
                                    _showPassword = !_showPassword;
                                  });
                                },
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                              ),
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _currentScreen = 'dashboard';
                                });
                              },
                              icon: const Icon(Icons.login),
                              label: const Text('Sign In', style: TextStyle(fontSize: 16)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Custom2Colors.emerald.shade600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account? ",
                                style: TextStyle(color: Custom2Colors.emerald.shade200),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _currentScreen = 'signup';
                                  });
                                },
                                child: const Text(
                                  'Sign up',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignupScreen() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Custom2Colors.slate.shade900,
              Custom2Colors.emerald.shade900,
              Custom2Colors.slate.shade900,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentScreen = 'auth-choice';
                    });
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Start your financial journey',
                            style: TextStyle(
                              fontSize: 16,
                              color: Custom2Colors.emerald.shade200,
                            ),
                          ),
                          const SizedBox(height: 48),

                          // Full Name
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Full Name',
                              prefixIcon: const Icon(Icons.person),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                              ),
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 16),

                          // Email
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Email',
                              prefixIcon: const Icon(Icons.email),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                              ),
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 16),

                          // Password
                          TextField(
                            obscureText: !_showPassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _showPassword ? Icons.visibility_off : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _showPassword = !_showPassword;
                                  });
                                },
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                              ),
                              labelStyle: const TextStyle(color: Colors.white70),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 32),

                          // ✅ FIXED BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _currentScreen = 'login'; // ✅ GO TO LOGIN
                                });
                              },
                              icon: const Icon(Icons.person_add),
                              label: const Text(
                                'Create Account',
                                style: TextStyle(fontSize: 16),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Custom2Colors.emerald.shade600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an account? ",
                                style: TextStyle(color: Custom2Colors.emerald.shade200),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _currentScreen = 'login';
                                  });
                                },
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

extension CustomColors on Colors {
  static const MaterialColor slate = MaterialColor(
    0xFF64748B,
    <int, Color>{
      900: Color(0xFF0F172A),
    },
  );
}
class Custom2Colors {
  static const MaterialColor emerald = MaterialColor(
    0xFF10B981, // Emerald base
    <int, Color>{
      50: Color(0xFFECFDF5),
      100: Color(0xFFD1FAE5),
      200: Color(0xFFA7F3D0),
      300: Color(0xFF6EE7B7),
      400: Color(0xFF34D399),
      500: Color(0xFF10B981),
      600: Color(0xFF059669),
      700: Color(0xFF047857),
      800: Color(0xFF065F46),
      900: Color(0xFF064E3B),
    },
  );

  static const MaterialColor slate = MaterialColor(
    0xFF64748B, // Slate base
    <int, Color>{
      50: Color(0xFFF8FAFC),
      100: Color(0xFFF1F5F9),
      200: Color(0xFFE2E8F0),
      300: Color(0xFFCBD5E1),
      400: Color(0xFF94A3B8),
      500: Color(0xFF64748B),
      600: Color(0xFF475569),
      700: Color(0xFF334155),
      800: Color(0xFF1E293B),
      900: Color(0xFF0F172A),
    },
  );
}
