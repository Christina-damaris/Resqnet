// /lib/features/messaging/send_message.dart

import 'package:uuid/uuid.dart';
import 'message_service.dart';
import '../models/message_model.dart';

class SendMessage {

  static void sendMessage(String senderId, String receiverId, String content) async {
    final message = MessageModel(
      id: const Uuid().v4(),                
      messageId: const Uuid().v4(),        
      senderId: senderId,
      receiverId: receiverId,
      content: content,
      timestamp: DateTime.now(),
      isSent: false,                        
      hopCount: 0,                          
      ttl: 5,                               
      latitude: null,
      longitude: null,
    );

    // Save the message in the database
    await MessageService.saveMessage(message);
    print("Message sent and saved to database: ${message.id}");
  }
}
