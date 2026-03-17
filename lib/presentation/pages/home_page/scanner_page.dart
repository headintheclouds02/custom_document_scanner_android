import 'package:flutter/material.dart';
import 'package:document_scanner_plugin/document_scanner_plugin.dart';

const iedRed = Color(0xFFE30613);

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [

          /// OVERLAY SCURO
          Container(color: Colors.black),

          /// CONTENUTO
          SafeArea(
            child: Column(
              children: [

                /// TOP BAR (STILE IED)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// TESTO GUIDA
                const Text(
                  "Inquadra il documento",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 30),

                /// AREA SCAN
                Expanded(
                  child: Center(
                    child: Container(
                      width: 260,
                      height: 360,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.8),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),

                /// BOTTOM BAR
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    children: [

                      if (loading)
                        const CircularProgressIndicator(color: Colors.white)
                      else
                        GestureDetector(
                          onTap: () async {
                            setState(() => loading = true);

                            final path = await DocumentScannerPlugin.openScanner();

                            setState(() => loading = false);

                            if (path != null && mounted) {
                              Navigator.pop(context, path);
                            }
                          },
                          child: Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(
                              color: iedRed,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),

                      const SizedBox(height: 16),

                      const Text(
                        "Scansiona",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}