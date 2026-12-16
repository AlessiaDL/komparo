enum Store {

  amazon('Amazon.it', 'amazon.jpg'),
  unieuro('Unieuro', 'unieuro.png'),
  expert('Expert', 'expert.png'),
  euronics('Euronics', 'euronics.png'),
  mediaWorld('MediaWorld', 'mediaworld.png'),
  trony('Trony', 'trony.png'),

  apple('Apple', 'apple.png'),
  samsung('Samsung', 'samsung.jpg'),
  xiaomi('Xiaomi', 'xiaomi.png'),
  sony('Sony', 'sony.png'),
  lg('LG', 'lg.jpg'),
  huawei('Huawei', 'huawei.jpg'),
  lenovo('Lenovo', 'lenovo.png'),
  hp('HP', 'hp.png');

  final String displayName;
  final String imageFile;
  const Store(this.displayName, this.imageFile);

  String get imageAsset => 'assets/images/stores/$imageFile';
}
