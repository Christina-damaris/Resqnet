import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:provider/provider.dart';
import 'package:resqnet/features/mesh/bluetooth_controller.dart';
import 'package:resqnet/features/messaging/message_provider.dart';
import 'package:resqnet/models/message_model.dart';
import 'package:resqnet/screens/sos_screen.dart';
import 'package:uuid/uuid.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late BluetoothController btController;
  List<ScanResult> scanResults = [];

  @override
  void initState() {
    super.initState();

    btController = BluetoothController(
      onMessageReceived: (message) {
        final newMessage = MessageModel(
          id: Uuid().v4(),
          senderId: 'external_device',
          receiverId: 'this_device',
          content: message,
          timestamp: DateTime.now(),
          isSent: false,
          hopCount: 0,
          ttl: 5,
        );
        Provider.of<MessageProvider>(context, listen: false).addMessage(newMessage);
      },
    );

    btController.startScan((results) {
      setState(() {
        scanResults = results;
      });
    });
  }

  String getDeviceName(BluetoothDevice device) {
    return device.name.isNotEmpty ? device.name : 'Unnamed Device';
  }

  @override
  void dispose() {
    btController.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = Provider.of<MessageProvider>(context).messages;

    return Scaffold(
      backgroundColor: const Color(0xFFE6F0FF), // Light cool background
      appBar: AppBar(
        title: const Text('ResQNet'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 4,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              "Discovered Devices",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
            ),
          ),
          Expanded(
            child: scanResults.isEmpty
                ? const Center(
                    child: Text(
                      'No devices found.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    itemCount: scanResults.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final device = scanResults[index].device;
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        elevation: 3,
                        child: ListTile(
                          leading: const Icon(Icons.bluetooth, color: Colors.blueAccent),
                          title: Text(
                            getDeviceName(device),
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text('ID: ${device.id}'),
                          trailing: Text(
                            'RSSI: ${scanResults[index].rssi}',
                            style: const TextStyle(color: Colors.teal),
                          ),
                          onTap: () async {
                            try {
                              await btController.connectToDevice(device);
                              await btController.sendMessage(device, "Hello from ResQNet!");
                            } catch (e) {
                              print('Tap error: $e');
                            }
                          },
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Text(
              "Received Messages",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
            ),
          ),
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'No messages received yet.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    itemCount: messages.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        color: Colors.green[50],
                        child: ListTile(
                          leading: const Icon(Icons.message, color: Colors.green),
                          title: Text(msg.content),
                          subtitle: Text('From: ${msg.senderId}'),
                          trailing: Text(
                            msg.timestamp.toLocal().toString().split('.')[0],
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SosScreen()),
          );
        },
        backgroundColor: Colors.redAccent,
        icon: const Icon(Icons.warning_amber_rounded),
        label: const Text("Send SOS"),
      ),
    );
  }
}
