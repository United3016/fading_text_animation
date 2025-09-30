import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: FadingTextScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}

// -----------------------------
// SCREEN 1: Fading Text
// -----------------------------
class FadingTextScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const FadingTextScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<FadingTextScreen> createState() => _FadingTextScreenState();
}

class _FadingTextScreenState extends State<FadingTextScreen> {
  bool _isVisible = true;
  Color _textColor = Colors.blue;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  void _openColorPicker() {
    showDialog(
      context: context,
      builder: (context) {
        Color tempColor = _textColor;
        return AlertDialog(
          title: const Text('Pick a text color'),
          content: BlockPicker(
            pickerColor: _textColor,
            onColorChanged: (color) {
              tempColor = color;
            },
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.pop(context),
            ),
            TextButton(
              child: const Text('Select'),
              onPressed: () {
                setState(() {
                  _textColor = tempColor;
                });
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  void _goToSecondScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SecondFadeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fading Text Animation'),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: widget.onToggleTheme,
          ),
          IconButton(
            icon: const Icon(Icons.color_lens),
            onPressed: _openColorPicker,
          ),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragEnd: (_) => _goToSecondScreen(),
        onTap: _toggleVisibility,
        child: Center(
          child: AnimatedOpacity(
            opacity: _isVisible ? 1.0 : 0.0,
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            child: Text(
              'Hello, Flutter!',
              style: TextStyle(fontSize: 28, color: _textColor),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleVisibility,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}

// -----------------------------
// SCREEN 2: Second fade animation
// -----------------------------
class SecondFadeScreen extends StatefulWidget {
  const SecondFadeScreen({super.key});

  @override
  State<SecondFadeScreen> createState() => _SecondFadeScreenState();
}

class _SecondFadeScreenState extends State<SecondFadeScreen> {
  bool _isVisible = true;
  bool _showFrame = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Fading Animation'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(seconds: 3), // different duration
              curve: Curves.easeInOutCubic,
              child: const Text(
                'Smooth 3s Fade',
                style: TextStyle(fontSize: 26),
              ),
            ),
          ),
          const SizedBox(height: 30),
          SwitchListTile(
            title: const Text('Show Frame around Image'),
            value: _showFrame,
            onChanged: (val) {
              setState(() {
                _showFrame = val;
              });
            },
          ),
          Container(
            decoration: _showFrame
                ? BoxDecoration(
                    border: Border.all(color: Colors.blue, width: 3),
                    borderRadius: BorderRadius.circular(15),
                  )
                : null,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                'https://flutter.dev/images/flutter-logo-sharing.png',
                height: 120,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleVisibility,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
