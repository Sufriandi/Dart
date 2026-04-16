import 'dart:io';
void main(List<String> args) {
int a, b, c;
try {
stdout.write('Masukkan nilai a: ');
a = int.parse(stdin.readLineSync() ?? '0');
stdout.write('Masukkan nilai b: ');
  
b = int.parse(stdin.readLineSync() ?? '0');
c = a ~/ b;
print('$a ~/ $b = $c');
} on FormatException catch (exception, stackTrace) {
print('SALAH: nilai yang dimasukkan bukan bilangan.');
} on IntegerDivisionByZeroException catch (exception, stackTrace) {
print('SALAH: terjadi pembagian dengan nilai nol.');
} catch (exception, stackTrace) {
print('SALAH: terjadi eksepsi bertipe $exception.');
} finally {
print('Selesai...');
}
}