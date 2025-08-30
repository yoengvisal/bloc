part of 'encrypt_cubit.dart';

abstract class EncryptState {}

class EncryptInitial extends EncryptState {}

class EncryptSuccess extends EncryptState {
  final String encryptedText;
  EncryptSuccess(this.encryptedText);
}

class DecryptSuccess extends EncryptState {
  final String decryptedText;
  DecryptSuccess(this.decryptedText);
}

class EncryptError extends EncryptState {
  final String message;
  EncryptError(this.message);
}
