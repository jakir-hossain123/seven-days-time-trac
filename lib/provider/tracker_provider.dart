// lib/providers/tracker_provider.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/activity_model.dart';

class TrackerProvider extends ChangeNotifier {
  // ডাটা লিস্ট
  List<Activity> _activities = [];
  List<Activity> get activities => _activities;

  // থিম স্টেট
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  // থিম বদলানোর ফাংশন
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners(); // UI-কে জানিয়ে দেয় যে থিম বদলেছে
  }

  // নতুন কাজ যোগ করার ফাংশন
  void addActivity(String taskDesc) {
    String currentTime = DateFormat('hh:mm a').format(DateTime.now());
    _activities.add(Activity(time: currentTime, task: taskDesc));
    notifyListeners(); // UI-কে জানায় নতুন ডাটা এসেছে, লিস্ট আপডেট করো
  }
}