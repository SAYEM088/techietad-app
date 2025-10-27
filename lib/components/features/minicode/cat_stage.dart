import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'story_path_model.dart';

class CatStage extends StatefulWidget {
  const CatStage({super.key});

  @override
  _CatStageState createState() => _CatStageState();
}

class _CatStageState extends State<CatStage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _moveAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3), // Fixed duration for now
      vsync: this,
    );
    _moveAnimation = Tween<double>(begin: 0, end: 200).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoryPathModel>(
      builder: (context, model, _) {
        if (model.isRunning) {
          _controller.reset();
          _controller.forward();
        }
        return Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.green[100],
            border: Border.all(color: Colors.green),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              if (model.selectedCat != null)
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return Positioned(
                      left: _moveAnimation.value,
                      top: 50,
                      child: Image.asset(
                        'assets/icons/${model.selectedCat}.png',
                        width: 50,
                        height: 50,
                      ),
                    );
                  },
                ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 20,
                  color: Colors.brown, // Ground
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}