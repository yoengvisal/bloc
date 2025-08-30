import 'package:encrypt/encrypt.dart' as encrypt;

// Replace with your own 32-character key and 16-character IV for production
const _keyString = 'my32lengthsupersecretnooneknows1';
const _ivString = '8bytesiv12345678';

final _key = encrypt.Key.fromUtf8(_keyString);
final _iv = encrypt.IV.fromUtf8(_ivString);
final _encrypter = encrypt.Encrypter(encrypt.AES(_key));

String encryptText(String plainText) {
	final encrypted = _encrypter.encrypt(plainText, iv: _iv);
	return encrypted.base64;
}

String decryptText(String encryptedText) {
	final decrypted = _encrypter.decrypt64(encryptedText, iv: _iv);
	return decrypted;
}
