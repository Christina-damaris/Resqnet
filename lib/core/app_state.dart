import 'package:flutter/material.dart';
import '../models/message_model.dart';

class AppState extends ChangeNotifier {
  String deviceId = '';
  List<String> nearbyDevices = [];
  List<MessageModel> _messages = [];

  List<MessageModel> get messages => _messages;

  void updateNearbyDevices(List<String> devices) {
    nearbyDevices = devices;
    notifyListeners();
  }

  void addMessage(String sender, String message) {
    _messages.add(
      MessageModel(
        sender: sender,
        message: message,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}

