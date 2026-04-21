import 'package:expensetracker/skippage.dart';
import 'package:flutter/material.dart';

class ExpenseIntroPage extends StatefulWidget {
  const ExpenseIntroPage({super.key});

  @override
  State<ExpenseIntroPage> createState() => _ExpenseIntroPageState();
}

class _ExpenseIntroPageState extends State<ExpenseIntroPage>
    with TickerProviderStateMixin {
  late AnimationController _imageController;
  late Animation<Offset> _imageSlide;
  late Animation<double> _imageFade;

  late AnimationController _textController;
  late Animation<double> _textScale;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();

    _imageController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _imageSlide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _imageController,
      curve: Curves.easeOutExpo,
    ));

    _imageFade = CurvedAnimation(
      parent: _imageController,
      curve: Curves.easeIn,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _textScale = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.elasticOut,
    ));

    _textFade = CurvedAnimation(
      parent: _textController,
      curve: Curves.easeIn,
    );

    _imageController.forward().then((_) {
      _textController.forward().then((_) {
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Skippart()),
          );
        });
      });
    });
  }

  @override
  void dispose() {
    _imageController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          // 🎨 Gradient background (similar to your screenshot)
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF003F5C), // Deep teal blue (top)
              Color(0xFF2F4F4F), // Dark cyan/green (middle)
              Color(0xFF001F2D), // Deep dark bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // 🖼 Slide + fade-in image (full-page style)
              SlideTransition(
                position: _imageSlide,
                child: FadeTransition(
                  opacity: _imageFade,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Image.asset(
                      "assets/start2.png",
                      height: MediaQuery.of(context).size.height * 0.6,
                      width: 410,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ✨ Text scale + fade
              FadeTransition(
                opacity: _textFade,
                child: ScaleTransition(
                  scale: _textScale,
                  child: Column(
                    children: const [
                      Text(
                        "Expense Tracker",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 36,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          "Welcome to your smart Expense Tracker! "
                              "Easily monitor your spending and stay financially fit.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
