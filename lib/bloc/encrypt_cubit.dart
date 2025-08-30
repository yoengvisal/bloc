
import 'package:bloc/bloc.dart';
import '../core/helper/helper.dart' as helper;

part 'encrypt_state.dart';

class EncryptCubit extends Cubit<EncryptState> {
  EncryptCubit() : super(EncryptInitial());

  void encryptText(String plainText) {
    try {
      final encrypted = helper.encryptText(plainText);
      emit(EncryptSuccess(encrypted));
    } catch (e) {
      emit(EncryptError('Encryption failed: $e'));
    }
  }

  void decryptText(String encryptedText) {
    try {
      final decrypted = helper.decryptText(encryptedText);
      emit(DecryptSuccess(decrypted));
    } catch (e) {
      emit(EncryptError('Decryption failed: $e'));
    }
  }
}
