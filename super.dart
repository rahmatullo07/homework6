import 'main.dart';
import 'sword.dart';

class Warrior extends Character {
  final Weapon weapon;
  Warrior(String name, int hp, int baseDamage, this.weapon) 
    : super(name, hp, baseDamage, weapon);

  @override
  void attack(Character target) {
    int criticalHit = (baseDamage * 1.5).toInt() + weapon.bonusDamage;
    print('$name делает мощный рубящий удар мечом!');
    target.takeDamage(criticalHit);
  }
}

class Mage extends Character {
  final Weapon weapon;
  Mage(String name, int hp, int baseDamage, this.weapon) 
    : super(name, hp, baseDamage, weapon);

  @override
  void attack(Character target) {
    int magicDamage = baseDamage + weapon.bonusDamage + 20;
    print('$name произносит заклинание и выпускает огненный шар!');
    target.takeDamage(magicDamage);
  }
}