import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resqnet/features/messaging/message_provider.dart';

class SosScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final senderId = 'your_sender_id';  
    final receiverId = 'your_receiver_id';  
    return Scaffold(
      appBar: AppBar(title: Text('SOS')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Emergency SOS Screen',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final messageProvider = Provider.of<MessageProvider>(context, listen: false);
                
                // Call the updated sendSOS method from MessageProvider
                messageProvider.sendSOS(context ,senderId, receiverId);

                // Show confirmation to the user
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('SOS message sent!')),
                );
              },
              child: Text('Send SOS'),
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.red),
                padding: MaterialStateProperty.all(EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                textStyle: MaterialStateProperty.all(TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

