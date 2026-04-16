import 'dart:io';

class NegativeError implements Exception {
  String message;
  NegativeError([this.message = 'Nilai negatif tidak diperbolehkan']);
}

void main(List<String> args) {
  int a;
  try {
    stdout.write('Masukkan bilangan non-negatif: ');
    a = int.parse(stdin.readLineSync() ?? '0');
    if (a < 0) {
      throw NegativeError();
    }
    print('Anda memasukkan nilai $a.');
  } on FormatException catch (exception) {
    print('SALAH: nilai yang dimasukkan bukan bilangan.');
  } on NegativeError catch (exception) {
    print('SALAH: anda memasukkan nilai negatif.');
  } catch (exception) {
    print('SALAH: terjadi eksepsi bertipe $exception.');
  }
}
