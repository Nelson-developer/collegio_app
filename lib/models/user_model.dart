
class UserModel {
  final int? id;
  final String name;
  final String email;
  final String course;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.course,
  });

  // Convert JSON into a UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      course: json['course'],
    );
  }

  // Convert UserModel into JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'course': course,
    };
  }
}
