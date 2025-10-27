import 'dart:async';
import 'package:flutter/material.dart';

class LatestContest extends StatefulWidget {
  const LatestContest({super.key});

  @override
  State<LatestContest> createState() => _LatestContestState();
}

class _LatestContestState extends State<LatestContest> {
  final PageController _controller = PageController();
  int _page = 0;
  final List<String> _contestImages = [
    'assets/contest1.jpg',
    'assets/contest2.jpg',
    'assets/contest3.jpg',
  ];

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) return;
      _page = (_page + 1) % _contestImages.length;
      _controller.animateToPage(
        _page,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: PageView.builder(
        controller: _controller,
        itemCount: _contestImages.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(_contestImages[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }
}