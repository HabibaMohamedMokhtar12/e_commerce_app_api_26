class SignupRequestModel {
  static const String defaultAvatar = "https://i.pravatar.cc/300";
  String? name;
  String? email;
  String? password;

  SignupRequestModel({this.name, this.email, this.password});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['name'] = name;
    data['email'] = email;
    data['password'] = password;
    data['avatar'] = defaultAvatar;
    return data;
  }
}
