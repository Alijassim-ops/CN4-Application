import 'dart:async';
import 'package:flutter/material.dart';
import '../services/time_service.dart';
import 'home_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  DateTime? baghdadTime;
  bool loading = true;
  String? error;
  Timer? clockTimer;

  @override
  void initState() {
    super.initState();
    loadBaghdadTime();

    clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && baghdadTime != null) {
        setState(() {
          baghdadTime = baghdadTime!.add(const Duration(seconds: 1));
        });
      }
    });
  }

  Future<void> loadBaghdadTime() async {
    setState(() {
      loading = true;
      error = null;
    });

    try {
      final result = await TimeService().getBaghdadTime();

      if (mounted) {
        setState(() {
          baghdadTime = result;
          loading = false;
          error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          loading = false;
          error = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  @override
  void dispose() {
    clockTimer?.cancel();
    super.dispose();
  }

  String two(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final time = baghdadTime;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: Color(0xFF71877B),
                  child: Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 52,
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'CN4',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF34443B),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Fourth Year - Computer Networks',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 28),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'BAGHDAD - IRAQ',
                          style: TextStyle(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF71877B),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          time == null
                              ? (loading ? '...' : '--:--:--')
                              : '${two(time.hour % 12 == 0 ? 12 : time.hour % 12)}:${two(time.minute)}:${two(time.second)} ${time.hour >= 12 ? 'PM' : 'AM'}',
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF34443B),
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          time == null
                              ? 'YYYY/MM/DD'
                              : '${time.year}/${two(time.month)}/${two(time.day)}',
                          style: const TextStyle(
                            fontSize: 20,
                            color: Color(0xFF59675E),
                          ),
                        ),

                        if (error != null) ...[
                          const SizedBox(height: 8),

                          Text(
                            error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),

                          TextButton(
                            onPressed: loadBaghdadTime,
                            child: const Text('Retry'),
                          ),
                        ],

                        if (loading && time == null)
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: CircularProgressIndicator(),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF71877B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomePage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Enter',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}