import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionService {
  // Encrypt message content using a custom key
  static String encryptMessage(String message, String key) {
    // Ensure the key is 32 bytes long (padding if necessary)
    final keyBytes = encrypt.Key.fromUtf8(key.padRight(32, ' '));
    final iv = encrypt.IV.fromLength(16); // Initialization Vector (fixed length)

    final encrypter = encrypt.Encrypter(encrypt.AES(keyBytes));
    final encrypted = encrypter.encrypt(message, iv: iv);

    return encrypted.base64; // Encrypted message in Base64 format
  }

  // Decrypt message content using a custom key
  static String decryptMessage(String encryptedMessage, String key) {
    // Ensure the key is 32 bytes long (padding if necessary)
    final keyBytes = encrypt.Key.fromUtf8(key.padRight(32, ' '));
    final iv = encrypt.IV.fromLength(16); // Same IV used during encryption

    final encrypter = encrypt.Encrypter(encrypt.AES(keyBytes));
    final decrypted = encrypter.decrypt64(encryptedMessage, iv: iv);

    return decrypted; // Decrypted message
  }

  // Default encryption using a predefined key (optional)
  static final defaultKey = encrypt.Key.fromUtf8('32-character-long-key-1234567890');
  static final defaultIv = encrypt.IV.fromLength(16);

  // Encrypt message content with the default key
  static String encryptMessageWithDefaultKey(String message) {
    final encrypter = encrypt.Encrypter(encrypt.AES(defaultKey));
    final encrypted = encrypter.encrypt(message, iv: defaultIv);
    return encrypted.base64; // Encrypted message in Base64 format
  }

  // Decrypt message content with the default key
  static String decryptMessageWithDefaultKey(String encryptedMessage) {
    final encrypter = encrypt.Encrypter(encrypt.AES(defaultKey));
    final decrypted = encrypter.decrypt64(encryptedMessage, iv: defaultIv);
    return decrypted; // Decrypted message
  }
}

