import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String score;
  final String habits;

  const ResultPage({super.key, required this.score, required this.habits});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Eco-Report")),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green[50],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.green),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, size: 80, color: Colors.orange),
              const Text("Daily Carbon Footprint:", style: TextStyle(fontSize: 18)),
              Text("$score kg CO2",
                  style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 20),
              const Text("Badge Earned:"),
              Text(habits, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Divider(height: 40),
              const Text("Did you know?", style: TextStyle(fontWeight: FontWeight.bold)),
              const Text("Walking just 2km a day can save up to 70kg of CO2 per year!",
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}