import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'draggable_block.dart';
import 'cat_stage.dart';
import 'story_path_model.dart';

class MiniCodePage extends StatelessWidget {
  const MiniCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StoryPathModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Build Cat Story',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.blueAccent,
          actions: [
            Consumer<StoryPathModel>(
              builder: (context, model, _) => IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: model.storyPath.isEmpty && model.selectedCat == null ? null : () => model.clearPath(),
                tooltip: 'Reset Path',
              ),
            ),
          ],
        ),
        body: Row(
          children: [
            // Toolbox: Cat Characters and Logic
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.yellow[50],
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cat Character',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    DraggableBlock(
                      action: 'cat1',
                      icon: Image.asset('assets/icons/cat1.png', width: 50, height: 50),
                      color: Colors.green,
                    ),
                    DraggableBlock(
                      action: 'cat2',
                      icon: Image.asset('assets/icons/cat2.png', width: 50, height: 50),
                      color: Colors.orange,
                    ),
                    DraggableBlock(
                      action: 'cat3',
                      icon: Image.asset('assets/icons/cat3.png', width: 50, height: 50),
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Logic',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    DraggableBlock(
                      action: 'run',
                      icon: const SizedBox.shrink(), // No image, just text
                      color: Colors.purple,
                      isLogic: true,
                    ),
                    DraggableBlock(
                      action: 'work',
                      icon: const SizedBox.shrink(), // No image, just text
                      color: Colors.red,
                      isLogic: true,
                    ),
                    DraggableBlock(
                      action: 'wait 30s',
                      icon: const SizedBox.shrink(), // No image, just text
                      color: Colors.teal,
                      isLogic: true,
                    ),
                  ],
                ),
              ),
            ),
            // Main Content: Display and Logic Drag and Drop
            Expanded(
              flex: 3,
              child: Container(
                color: Colors.lightBlue[50],
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Story: Cat will work for 3s then run for 3s then wait for 3s',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Display',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      flex: 2,
                      child: _buildDisplay(),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Logic drag and drop',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      flex: 1,
                      child: _buildLogicCanvas(),
                    ),
                    const SizedBox(height: 16),
                    Consumer<StoryPathModel>(
                      builder: (context, model, _) => ElevatedButton(
                        onPressed: model.selectedCat == null || model.storyPath.isEmpty ? null : () => model.runStory(),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'play',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisplay() {
    return Consumer<StoryPathModel>(
      builder: (context, model, _) => DragTarget<String>(
        onAcceptWithDetails: (details) {
          final action = details.data;
          if (action.startsWith('cat')) {
            model.addCat(action);
          }
        },
        builder: (context, candidateData, rejectedData) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: Center(
              child: model.selectedCat != null
                  ? Image.asset('assets/icons/${model.selectedCat}.png', width: 100, height: 100)
                  : const Text('Drag a cat here!', style: TextStyle(color: Colors.grey)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLogicCanvas() {
    return Consumer<StoryPathModel>(
      builder: (context, model, _) => DragTarget<String>(
        onAcceptWithDetails: (details) {
          final action = details.data;
          if (!action.startsWith('cat') && model.selectedCat != null) {
            model.addAction(action);
          }
        },
        builder: (context, candidateData, rejectedData) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 2),
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            child: model.selectedCat == null
                ? const Center(child: Text('Select a cat first!', style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: model.storyPath.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8),
                        child: _actionToWidget(model.storyPath[index]),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }

  Widget _actionToWidget(String action) {
    switch (action) {
      case 'run':
        return Container(
          padding: const EdgeInsets.all(8),
          color: Colors.purple.withOpacity(0.2),
          child: const Text('run', style: TextStyle(fontSize: 16)),
        );
      case 'work':
        return Container(
          padding: const EdgeInsets.all(8),
          color: Colors.red.withOpacity(0.2),
          child: const Text('work', style: TextStyle(fontSize: 16)),
        );
      case 'wait 30s':
        return Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal.withOpacity(0.2),
          child: const Text('wait 30s', style: TextStyle(fontSize: 16)),
        );
      case 'cat1':
      case 'cat2':
      case 'cat3':
        return Image.asset('assets/icons/$action.png', width: 40, height: 40);
      default:
        return const Icon(Icons.error, size: 40, color: Colors.red);
    }
  }
}