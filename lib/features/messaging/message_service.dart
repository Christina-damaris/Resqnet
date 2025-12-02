// /lib/features/messaging/message_service.dart

import '../../core/db_helper.dart';
import '../../models/message_model.dart';

class MessageService {
  // Save message to the database
  static Future<void> saveMessage(MessageModel message) async {
    bool isStored = await DatabaseHelper.isMessageStored(message.id);
    
    if (!isStored) {
      // Insert the message into the database
      await DatabaseHelper.insertMessage(message);
      print("Message saved: ${message.id}");
    } else {
      print("Message already stored: ${message.id}");
    }
  }

  // Load all messages from the database
  static Future<List<MessageModel>> loadMessages() async {
    return await DatabaseHelper.getAllMessages();
  }
}
