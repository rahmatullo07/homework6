enum WeaponType { sword, staff, bow, axe }

class Weapon {
  final WeaponType type;
  final int bonusDamage;

  Weapon(this.type, this.bonusDamage);

  @override
  String toString() => '${type.name} (+${bonusDamage} dmg)';
}