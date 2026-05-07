import 'package:flutter/material.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  String distance = "0";
  String transportType = "Walking";
  bool usedReusableBottle = false;
  bool recycledWaste = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily Activity Form"), backgroundColor: Colors.green[100]),
      body: SingleChildScrollView( // Helps if screen is small
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Commute Info", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            TextField(
              decoration: const InputDecoration(
                labelText: "Kilometers (KM) Traveled Today",
                hintText: "e.g. 5.5",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (val) => distance = val,
            ),
            const SizedBox(height: 20),
            const Text("Transport Mode:"),
            RadioListTile(
              title: const Text("Walking/Bicycle (Zero Carbon)"),
              value: "Walking",
              groupValue: transportType,
              onChanged: (val) => setState(() => transportType = val!),
            ),
            RadioListTile(
              title: const Text("Petrol Bike (0.1kg per KM)"),
              value: "Petrol",
              groupValue: transportType,
              onChanged: (val) => setState(() => transportType = val!),
            ),
            const Divider(),
            const Text("Eco Habits:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            CheckboxListTile(
              title: const Text("I used a reusable water bottle"),
              value: usedReusableBottle,
              onChanged: (val) => setState(() => usedReusableBottle = val!),
            ),
            CheckboxListTile(
              title: const Text("I recycled my waste today"),
              value: recycledWaste,
              onChanged: (val) => setState(() => recycledWaste = val!),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.calculate),
                label: const Text("Generate My Eco Report"),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15)),
                onPressed: () {
                  double km = double.tryParse(distance) ?? 0;
                  double score = (transportType == "Petrol") ? km * 0.1 : 0;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(
                        score: score.toStringAsFixed(2),
                        habits: (usedReusableBottle && recycledWaste) ? "Eco-Warrior" : "Getting Started",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}