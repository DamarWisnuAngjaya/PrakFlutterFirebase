import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/temperature_bloc.dart';
import 'bloc/temperature_event.dart';
import 'bloc/temperature_state.dart';
import 'firebase_options.dart';
import 'login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String? errorMsg;

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    errorMsg = e.toString();
  }

  runApp(MyApp(errorMsg: errorMsg));
}

class MyApp extends StatelessWidget {
  final String? errorMsg;
  const MyApp({super.key, this.errorMsg});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Konversi Suhu BLoC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Kalau Firebase error, tampilkan pesannya di layar
      home: errorMsg != null ? _ErrorPage(errorMsg!) : const LoginPage(),
    );
  }
}

class _ErrorPage extends StatelessWidget {
  final String message;
  const _ErrorPage(this.message);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 60),
              const SizedBox(height: 16),
              const Text(
                'Firebase Error',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
              ),
              const SizedBox(height: 12),
              SelectableText(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  String selectedUnit = "Celsius";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TemperatureBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Konversi Suhu BLoC"),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Masukkan suhu",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              DropdownButton<String>(
                value: selectedUnit,
                items: const [
                  DropdownMenuItem(value: "Celsius", child: Text("Celsius")),
                  DropdownMenuItem(value: "Fahrenheit", child: Text("Fahrenheit")),
                  DropdownMenuItem(value: "Kelvin", child: Text("Kelvin")),
                  DropdownMenuItem(value: "Reaumur", child: Text("Reaumur")),
                ],
                onChanged: (value) {
                  setState(() => selectedUnit = value!);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  double input = double.tryParse(controller.text) ?? 0;
                  context.read<TemperatureBloc>().add(
                        ConvertTemperature(input: input, unit: selectedUnit),
                      );
                },
                child: const Text("Konversi"),
              ),
              const SizedBox(height: 30),
              BlocBuilder<TemperatureBloc, TemperatureState>(
                builder: (context, state) {
                  if (state is TemperatureLoaded) {
                    return Column(
                      children: [
                        Text("Celsius: ${state.c.toStringAsFixed(2)} °C"),
                        Text("Fahrenheit: ${state.f.toStringAsFixed(2)} °F"),
                        Text("Kelvin: ${state.k.toStringAsFixed(2)} K"),
                        Text("Reaumur: ${state.r.toStringAsFixed(2)} °R"),
                      ],
                    );
                  }
                  return const Text("Masukkan suhu lalu klik konversi");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}