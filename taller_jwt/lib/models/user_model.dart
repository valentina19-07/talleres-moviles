class UserModel {
  final int id;
  final String name;
  final String email;
  final String token;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    print('PARSING JSON: $json');
    
    // El token puede estar en diferentes campos
    final token = json['access_token'] ?? 
                  json['token'] ?? 
                  json['jwt'] ?? '';

    // El usuario puede estar anidado o directo
    final userData = json['user'] ?? json['data'] ?? json;

    return UserModel(
      id: userData['id'] ?? 0,
      name: userData['name'] ?? '',
      email: userData['email'] ?? '',
      token: token,
    );
  }
}