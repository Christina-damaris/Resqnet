import 'dart:async';
import 'dart:convert';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:resqnet/features/messaging/message_provider.dart';

class BluetoothController {
  Function(String)? onMessageReceived;
  Function(bool)? onConnectionChanged;

  static final BluetoothController _instance = BluetoothController._internal();

  factory BluetoothController({
    Function(String)? onMessageReceived,
    Function(bool)? onConnectionChanged,
  }) {
    _instance.onMessageReceived = onMessageReceived;
    _instance.onConnectionChanged = onConnectionChanged;
    return _instance;
  }

  BluetoothController._internal();

  BluetoothDevice? _connectedDevice;
  BluetoothDevice? get connectedDevice => _connectedDevice;

  final StreamController<String> _messageStreamController = StreamController.broadcast();
  Stream<String> get messageStream => _messageStreamController.stream;

  void startScan(Function(List<ScanResult>) onResults) {
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));

    FlutterBluePlus.scanResults.listen((results) {
      for (var result in results) {
        final name = result.advertisementData.localName.isNotEmpty
            ? result.advertisementData.localName
            : result.device.name;

        print("Found device: $name (${result.device.id}) with RSSI: ${result.rssi}");

        // Custom filter for specific device
        if (result.device.id.id == '62:F5:D2:A3:CD:CE') {
          print('Device Name: ${result.device.name}');
        }
      }
      onResults(results);
    });
  }

  void stopScan() {
    FlutterBluePlus.stopScan();
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    try {
      await device.connect(autoConnect: false);
      _connectedDevice = device;
      print('Connected to ${device.name}');
      onConnectionChanged?.call(true);
      await listenForMessages(device);
    } catch (e) {
      print('Connection error: $e');
    }
  }

  Future<void> disconnect() async {
    if (_connectedDevice != null) {
      try {
        await _connectedDevice!.disconnect();
        print('Disconnected from device');
        onConnectionChanged?.call(false);
        _connectedDevice = null;
      } catch (e) {
        print('Disconnection error: $e');
      }
    }
  }

  Future<bool> sendMessage(BluetoothDevice device, String message) async {
    try {
      print('Sending message to ${device.name}: $message');
      // Actual send implementation needed here
      return true;
    } catch (e) {
      print('Send error: $e');
      return false;
    }
  }

  Future<void> listenForMessages(BluetoothDevice device) async {
    // Implement message listening via Bluetooth characteristics here
  }

  Future<void> trySendQueuedMessages(
    MessageProvider messageProvider,
    BluetoothDevice device,
  ) async {
    await messageProvider.trySendQueuedMessages((msg) async {
      return await sendMessage(device, msg.content);
    });
  }
}
