import 'package:flutter/cupertino.dart';
import 'dart:ui';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // CupertinoApp donne le style Apple par défaut
    return const CupertinoApp(
      theme: CupertinoThemeData(brightness: Brightness.dark),
      home: AppleGlassPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppleGlassPage extends StatelessWidget {
  const AppleGlassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Stack(
        children: [
          // Fond dégradé style Aura
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF5D3FD3), Color(0xFF121212)],
              ),
            ),
          ),
          // La carte en verre
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  width: 300,
                  height: 180,
                  decoration: BoxDecoration(
                    color: const Color(0x1AFFFFFF), // 10% blanc (Liquid Glass)
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: const Color(0x33FFFFFF)),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.apple_logo, size: 50, color: Color(0xFFFFFFFF)),
                      SizedBox(height: 10),
                      Text("iOS Style on Windows", 
                        style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 18, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}