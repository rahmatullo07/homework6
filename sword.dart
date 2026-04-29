import 'main.dart';

abstract class Character {
  String name;
  int hp;
  int baseDamage;
  Weapon weapon;

  Character(this.name, this.hp, this.baseDamage, this.weapon);

  void takeDamage(int damage) {
    hp -= damage;
    print('$name получил $damage урона. Осталось HP: $hp');
  }

  void attack(Character target) {
    int totalDamage = baseDamage + weapon.bonusDamage;
    print('$name атакует ${target.name}!');
    target.takeDamage(totalDamage);
  }

  @override
  String toString() {
    return 'Персонаж: $name | HP: $hp | Урон: $baseDamage | Оружие: $weapon';
  }
}