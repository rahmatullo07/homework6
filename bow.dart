import 'super.dart';
import 'main.dart';

void main() {
  final excalibur = Weapon(WeaponType.sword, 15);
  final mysticStaff = Weapon(WeaponType.staff, 10);
  final arthas = Warrior('Артас', 200, 20, excalibur);
  final jaina = Mage('Джайна', 120, 5, mysticStaff);

  print(arthas);
  print(jaina);
  print('Начало боя');

  arthas.attack(jaina);
  print('');
  jaina.attack(arthas);
}