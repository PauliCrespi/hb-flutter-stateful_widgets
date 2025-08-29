import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;
  final TextEditingController _controller = TextEditingController();
  String _liveText = "";
  bool isDarkMode = false;
  bool agreedToTerms = false;

  final TextEditingController _nameCtrl = TextEditingController();
  bool _formAgreed = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _liveText = _controller.text;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  String get _status => (isDarkMode && agreedToTerms) ? "Ready" : "Incomplete";

  void _submitForm() {
    final ok = _nameCtrl.text.trim().isNotEmpty && _formAgreed;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? "Form submitted successfully!" : "Please complete all fields.",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejercicios Flutter")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$counter',
                key: const Key('counterText'),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ElevatedButton(
                key: const Key('incrementButton'),
                onPressed: () => setState(() => counter++),
                child: const Text("Increment"),
              ),
              const SizedBox(height: 24),
              TextField(
                key: const Key('inputField'),
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: "Type something...",
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _liveText,
                key: const Key('liveText'),
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 24),
              Switch(
                key: const Key('darkModeSwitch'),
                value: isDarkMode,
                onChanged: (v) => setState(() => isDarkMode = v),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    key: const Key('termsCheckbox'),
                    value: agreedToTerms,
                    onChanged: (v) =>
                        setState(() => agreedToTerms = v ?? false),
                  ),
                  const Text("Agree to terms"),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                _status,
                key: const Key('statusText'),
                style: const TextStyle(fontSize: 20),
              ),
              const Divider(height: 32),
              TextField(
                key: const Key('nameField'),
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    key: const Key('formCheckbox'),
                    value: _formAgreed,
                    onChanged: (v) => setState(() => _formAgreed = v ?? false),
                  ),
                  const Text("Agree to terms"),
                ],
              ),
              ElevatedButton(
                key: const Key('submitButton'),
                onPressed: _submitForm,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
