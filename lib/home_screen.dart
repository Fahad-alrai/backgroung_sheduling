import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Background Scheduling Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // One-time task
                Workmanager().registerOneOffTask(
                  "oneTimeTask",
                  "simpleTask",
                );
              },
              child: const Text("Run One-Time Task"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Periodic task (min 15 min)
                Workmanager().registerPeriodicTask(
                  "periodicTask",
                  "simpleTask",
                  frequency: const Duration(minutes: 15),
                );
              },
              child: const Text("Start Periodic Task"),
            ),
          ],
        ),
      ),
    );
  }
}
