import 'drink_ability_mixin.dart';
import '../abstrak_interface/hero.dart';

class Knight extends Hero with DrinkAbilityMixin {
@override
String drink() => 'Srup... Srup... Srup...';
}