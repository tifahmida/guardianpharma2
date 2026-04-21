import 'dart:ui';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String role = "pharmacist"; // pharmacist or regulatory

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌄 BACKGROUND (same as WelcomeScreen)
          Positioned.fill(
            child: Image.asset(
              'assets/images/guardianpharmapills.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // 🌑 OVERLAY
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)),
          ),

          SafeArea(
            child: Column(
              children: [
                _topBar(),
                const SizedBox(height: 10),
                _roleSwitch(),
                const SizedBox(height: 10),
                Expanded(
                  child: role == "regulatory"
                      ? _regulatoryView()
                      : _pharmacistView(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // TOP BAR
  // =========================
  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: const [
          Icon(Icons.local_pharmacy, color: Colors.white),
          SizedBox(width: 10),
          Text(
            "GuardianPharma",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // ROLE SWITCH (TEMP)
  // =========================
  Widget _roleSwitch() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: role,
        dropdownColor: Colors.black,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.white),
        items: const [
          DropdownMenuItem(value: "pharmacist", child: Text("Pharmacist")),
          DropdownMenuItem(
            value: "regulatory",
            child: Text("Regulatory Authority"),
          ),
        ],
        onChanged: (value) {
          setState(() {
            role = value!;
          });
        },
      ),
    );
  }

  // =========================
  // 👨‍⚕️ PHARMACIST DASHBOARD
  // =========================
  Widget _pharmacistView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("🧾 Sales & Dispensing"),

        _tile("Sell Medicine", Icons.point_of_sale),
        _tile("Scan Barcode", Icons.qr_code_scanner),
        _tile("Transaction History", Icons.receipt_long),

        const SizedBox(height: 16),

        _sectionTitle("📦 Inventory Management"),

        _tile("Inventory", Icons.inventory),
        _tile("Add Medicine", Icons.add_box),
        _tile("Carton Tracking", Icons.widgets),

        const SizedBox(height: 16),

        _sectionTitle("⚠️ Safety & Control Systems"),

        _tile("Expiry Alerts", Icons.warning_amber),
        _tile("FEFO System", Icons.autorenew),

        // 🔥 ADDED LETHAL DOSE FEATURE
        _tile("Lethal Dose Protection", Icons.health_and_safety),

        const SizedBox(height: 16),

        _sectionTitle("🔍 Smart Tools"),

        _tile("Substitute Finder", Icons.search),
        _tile("Medicine Lookup", Icons.medication),
      ],
    );
  }

  // =========================
  // 🧑‍⚖️ REGULATORY AUTHORITY DASHBOARD
  // =========================
  Widget _regulatoryView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _sectionTitle("📊 Monitoring & Audit"),

        _inspectTile("Violation Logs", Icons.report),
        _inspectTile("Suspicious Activity", Icons.warning),
        _inspectTile("Audit Reports", Icons.description),

        const SizedBox(height: 16),

        _sectionTitle("🏥 Compliance & Verification"),

        _inspectTile("Pharmacy Verification", Icons.verified),
        _inspectTile("Medicine Traceability", Icons.track_changes),
        _inspectTile("Stock Authenticity Check", Icons.fact_check),
      ],
    );
  }

  // =========================
  // SECTION TITLE
  // =========================
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // =========================
  // PHARMACIST TILE
  // =========================
  Widget _tile(String title, IconData icon) {
    return Card(
      color: Colors.white.withOpacity(0.12),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.white,
        ),
        onTap: () {},
      ),
    );
  }
}

// =========================
// REGULATORY TILE
// =========================
class _inspectTile extends StatelessWidget {
  final String title;
  final IconData icon;

  const _inspectTile(this.title, this.icon);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      child: ListTile(
        leading: Icon(icon, color: Colors.redAccent),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.white,
        ),
      ),
    );
  }
}
