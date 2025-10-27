import 'package:flutter/material.dart';
import '../components/homepageCompo/topbanner.dart';
import '../components/homepageCompo/latestcontest.dart';
import '../components/homepageCompo/classwiseinfo.dart';
import '../components/homepageCompo/levellist.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Hello, Sam 👋",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications_none, size: 28),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Banner
              const TopBanner(),
              const SizedBox(height: 25),

              // Latest contest
              const Text(
                "Latest Contest",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const LatestContest(),
              const SizedBox(height: 25),

              // Classwise info
              const Text(
                "Recommended for You",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              const ClassWiseInfo(),
              const SizedBox(height: 25),

              // Level list
              const LevelList(),
            ],
          ),
        ),
      ),
    );
  }
}