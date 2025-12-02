import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:resqnet/models/message_model.dart';
import 'package:resqnet/core/encryption.dart';
import 'package:resqnet/core/constants.dart'; // <-- Make sure this exists and includes ENCRYPTION_KEY
import 'package:geolocator/geolocator.dart';

class MessageProvider with ChangeNotifier {
  final List<MessageModel> _messages = [];
  final List<MessageModel> _messageQueue = [];

  List<MessageModel> get messages => _messages;

  void sendMessage(String content, String receiverId, String senderId) {
    final newMessage = MessageModel(
      id: Uuid().v4(),
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: DateTime.now(),
      isSent: false,
      hopCount: 0,
      ttl: 5,
    );
    _messages.add(newMessage);
    _messageQueue.add(newMessage);
    notifyListeners();
  }

  void addMessage(MessageModel message) {
    if (_messages.any((m) => m.id == message.id)) return;
    _messages.add(message);
    notifyListeners();
  }

  void markMessageAsSent(String messageId) {
    final index = _messages.indexWhere((msg) => msg.id == messageId);
    if (index != -1) {
      _messages[index] = _messages[index].copyWith(isSent: true);
      notifyListeners();
    }
  }

  Future<void> trySendQueuedMessages(
    Future<bool> Function(MessageModel) sendFunction,
  ) async {
    List<MessageModel> toRemove = [];

    for (var message in _messageQueue) {
      bool sent = await sendFunction(message);
      if (sent) {
        toRemove.add(message);
        _messages.add(message);
        markMessageAsSent(message.id);
        notifyListeners();
      }
    }

    _messageQueue.removeWhere((msg) => toRemove.contains(msg));
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  List<MessageModel> get unsentMessages =>
      _messages.where((msg) => !msg.isSent).toList();

  void setMessages(List<MessageModel> newMessages) {
    _messages.clear();
    _messages.addAll(newMessages);
    notifyListeners();
  }

  /// Sends an SOS message and includes the current location
  void sendSOS(BuildContext context, String senderId, String receiverId) {
    getCurrentLocation().then((position) {
      final encryptedContent = EncryptionService.encryptMessage(
        "SOS! Help needed at my location.",
        ENCRYPTION_KEY, // ✅ Corrected usage
      );

      final sosMessage = MessageModel(
        id: Uuid().v4(),
        senderId: senderId,
        receiverId: receiverId,
        content: encryptedContent,
        timestamp: DateTime.now(),
        isSent: false,
        hopCount: 0,
        ttl: 5,
        latitude: position.latitude,
        longitude: position.longitude,
      );

      addMessage(sosMessage);
      _messageQueue.add(sosMessage);

      showSOSMessageConfirmation(context);

      Future.delayed(Duration(minutes: 5), () {
        if (!sosMessage.isSent) {
          print("SOS message expired: ${sosMessage.id}");
        }
      });
    }).catchError((e) {
      print('Error getting location: $e');
    });
  }

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    return await Geolocator.getCurrentPosition();
  }

  void showSOSMessageConfirmation(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('SOS message sent!')),
    );
  }
}
