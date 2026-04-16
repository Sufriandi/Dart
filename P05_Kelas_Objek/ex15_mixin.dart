import 'drink_ability_mixin.dart/barbarian.dart';
import 'drink_ability_mixin.dart/knight.dart';
void main(List<String> args) {
Knight k = Knight();
print('Knight minum : ${k.drink()}');
Barbarian b = Barbarian();
print('Barbarian minum : ${b.drink()}');
}