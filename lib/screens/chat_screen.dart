import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ChatScreen extends StatefulWidget {
  final BluetoothDevice connectedDevice;

  ChatScreen({required this.connectedDevice});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _messages = [];

  StreamSubscription<String>? _messageSubscription;

  @override
  void initState() {
    super.initState();

    
    _messageSubscription = BluetoothController.instance.messageStream.listen((msg) async {
      
      await DatabaseHelper.instance.insertMessage(msg, 'remote');

      setState(() => _messages.add("Them: $msg"));
    });
  }

  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      
      await BluetoothController.instance.sendMessage(widget.connectedDevice, text);

   
      setState(() => _messages.add("Me: $text"));
      _controller.clear();

     
      await DatabaseHelper.instance.insertMessage(text, 'me');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _messageSubscription?.cancel(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (_, index) => ListTile(
                title: Text(_messages[index]),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(hintText: "Type a message..."),
                ),
              ),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: _sendMessage,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

