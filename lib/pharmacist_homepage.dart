import 'package:flutter/material.dart';
import 'package:guardianpharma/login_page.dart';

class PharmacistHome extends StatelessWidget {
  const PharmacistHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌄 BACKGROUND
          Positioned.fill(
            child: Image.asset(
              'assets/images/guardianpharmapills.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // 🌑 OVERLAY
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.40)),
          ),

          SafeArea(
            child: Column(
              children: [
                _topBar(context),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _headerBox(),

                      const SizedBox(height: 16),

                      _section("🧾 Sales & Dispensing"),
                      _tile("Sell Medicine", Icons.point_of_sale),
                      _tile("Scan Barcode", Icons.qr_code_scanner),
                      _tile("Transaction History", Icons.receipt_long),

                      const SizedBox(height: 12),

                      _section("📦 Inventory Management"),
                      _tile("Inventory List", Icons.inventory),
                      _tile("Add Medicine", Icons.add_box),
                      _tile("Carton Tracking", Icons.widgets),

                      const SizedBox(height: 12),

                      _section("⚠️ Safety & Control"),
                      _tile("Expiry Alerts", Icons.warning_amber),
                      _tile("FEFO System", Icons.autorenew),
                      _tile("Lethal Dose Protection", Icons.health_and_safety),

                      const SizedBox(height: 12),

                      _section("🔍 Smart Tools"),
                      _tile("Substitute Finder", Icons.search),
                      _tile("Medicine Lookup", Icons.medication),
                    ],
                  ),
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
  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              Icon(Icons.local_pharmacy, color: Colors.white),
              SizedBox(width: 10),
              Text(
                "GuardianPharma",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const MyLogin()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================
  // 🔥 NEW PROFESSIONAL HEADER
  // =========================
  Widget _headerBox() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10),
        ],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.medical_services, color: Colors.greenAccent),
          SizedBox(width: 10),
          Text(
            "PHARMACIST DASHBOARD",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // SECTION TITLE
  // =========================
  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // =========================
  // TILE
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
