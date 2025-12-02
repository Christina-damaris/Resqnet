import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/messaging/message_service.dart';
import '../features/messaging/message_provider.dart';
import '../models/message_model.dart';

class InboxScreen extends StatefulWidget {
  @override
  _InboxScreenState createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    try {
      final messages = await MessageService.loadMessages();
      if (messages.isNotEmpty) {
        Provider.of<MessageProvider>(context, listen: false).setMessages(messages);
      }
    } catch (e) {
      print('Error loading messages: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final messages = Provider.of<MessageProvider>(context).messages;

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/inbox_bg.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Dark blue overlay
          Positioned.fill(
            child: Container(
              color: Color(0xFF0D1B2A).withOpacity(0.85),
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Text('Inbox', style: TextStyle(color: Colors.white)),
                  iconTheme: IconThemeData(color: Colors.white),
                ),
                Expanded(
                  child: messages.isEmpty
                      ? Center(
                          child: Text(
                            'No messages yet.',
                            style: TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            final msg = messages[index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Color(0xFF1B263B).withOpacity(0.85),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    msg.content,
                                    style: TextStyle(color: Colors.white, fontSize: 16),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'From: ${msg.senderId} → To: ${msg.receiverId}',
                                    style: TextStyle(color: Colors.white60, fontSize: 12),
                                  ),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: Text(
                                      msg.timestamp.toLocal().toString().split('.')[0],
                                      style: TextStyle(color: Colors.white38, fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

