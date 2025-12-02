class MessageModel {
  final String id;  // Renamed from messageId to match rest of your app
  final String senderId;
  final String receiverId;
  final String content;
  final DateTime timestamp;
  final bool isSent;

  final int hopCount;
  final int ttl;
  final double? latitude;
  final double? longitude;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.timestamp,
    required this.isSent,
    required this.hopCount,
    required this.ttl,
    this.latitude,
    this.longitude,
  });

  MessageModel copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? content,
    DateTime? timestamp,
    bool? isSent,
    int? hopCount,
    int? ttl,
    double? latitude,
    double? longitude,
  }) {
    return MessageModel(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      isSent: isSent ?? this.isSent,
      hopCount: hopCount ?? this.hopCount,
      ttl: ttl ?? this.ttl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senderid': senderId,
      'receiverid': receiverId,
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'isSent': isSent ? 1 : 0,
      'hopCount': hopCount,
      'ttl': ttl,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  static MessageModel fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'],
      senderId: map['senderid'],
      receiverId: map['receiverid'],
      content: map['content'],
      timestamp: DateTime.parse(map['timestamp']),
      isSent: map['isSent'] == 1,
      hopCount: map['hopCount'],
      ttl: map['ttl'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}
