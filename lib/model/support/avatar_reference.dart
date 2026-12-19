
class AvatarReference {
  AvatarReference(this.photo);
  final String photo;

  static AvatarReference? fromMap(Map<String, dynamic>? data) {
    if (data == null) {
      return null;
    }
    final String? photo = data['photo'];
    if (photo == null) {
      return null;
    }
    return AvatarReference(photo);
  }

  Map<String, dynamic> toMap() {
    return {
      'photo': photo,
    };
  }
}