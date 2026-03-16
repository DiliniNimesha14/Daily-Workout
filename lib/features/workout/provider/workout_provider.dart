import 'package:flutter/material.dart';

class WorkoutProvider extends ChangeNotifier {
  String _selectedTag = 'Cardio';
  bool _isLoading = false;

  String get selectedTag => _selectedTag;
  bool get isLoading => _isLoading;

  void selectTag(String tag) {
    _selectedTag = tag;
    notifyListeners();
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
