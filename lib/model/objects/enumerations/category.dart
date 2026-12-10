enum Category {
  smartphone('Smartphone'),
  tablet('Tablet'),
  laptop('Laptop'),
  desktop('Computer fissi'),
  monitor('Monitor'),
  tv('TV'),
  audio('Audio'),
  wearable('Smartwatch'),
  camera('Fotocamere'),
  gaming('Gaming'),
  appliances('Elettrodomestici'),
  accessories('Accessori');

  final String displayName;
  const Category(this.displayName);
}
