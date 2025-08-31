import 'package:flutter/material.dart';
import 'package:mtc/mainscreen/busroute.dart';

class BusRouteScreen extends StatefulWidget {
  const BusRouteScreen({super.key});

  @override
  State<BusRouteScreen> createState() => _BusRouteScreenState();
}

class _BusRouteScreenState extends State<BusRouteScreen> {
  String selected = "Prefers";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[50],
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text("Bus Routes", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildToggleButton("Prefers"),
              const SizedBox(width: 12),
              buildToggleButton("General"),
            ],
          ),
          const SizedBox(height: 30),
          Expanded(
            child: selected == "Prefers"
                ? buildPrefersView()
                : buildGeneralView(),
          ),
        ],
      ),
    );
  }

  Widget buildToggleButton(String label) {
    final bool isSelected = selected == label;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          selected = label;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.yellow[700] : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(label),
    );
  }

  Widget buildPrefersView() {
    return Center(
      child: Text(
        "Preferred Bus Routes",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget buildGeneralView() {
    return Center(
      child: Text(
        "General Bus Routes",
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
      ),
    );
  }
}