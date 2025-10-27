import 'package:flutter/foundation.dart';

class StoryPathModel extends ChangeNotifier {
  final List<String> _storyPath = [];
  String? _selectedCat;
  bool _isRunning = false;

  List<String> get storyPath => _storyPath;
  String? get selectedCat => _selectedCat;
  bool get isRunning => _isRunning;

  void addCat(String cat) {
    if (_selectedCat == null) {
      _selectedCat = cat;
      notifyListeners();
    }
  }

  void addAction(String action) {
    if (_selectedCat != null) {
      _storyPath.add(action);
      notifyListeners();
    }
  }

  void runStory() {
    if (_selectedCat != null && _storyPath.isNotEmpty) {
      _isRunning = true;
      notifyListeners();
      // Simulate animation duration (e.g., 3s for now, can be extended based on actions)
      Future.delayed(const Duration(seconds: 3), () {
        _isRunning = false;
        notifyListeners();
      });
    }
  }

  void clearPath() {
    _storyPath.clear();
    _selectedCat = null;
    _isRunning = false;
    notifyListeners();
  }
}