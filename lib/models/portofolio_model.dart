import '../utils/constant.dart';

class PortofolioData {
  final ProfileModel profile;
  final List<EducationModel> educations;
  final List<SkillModel> skills;
  final List<ProjectModel> projects;

  PortofolioData({
    required this.profile,
    required this.educations,
    required this.skills,
    required this.projects,
  });

  factory PortofolioData.fromJson(Map<String, dynamic> json) {
    return PortofolioData(
      profile: ProfileModel.fromJson(json['profile']),
      educations: (json['educations'] as List).map((e) => EducationModel.fromJson(e)).toList(),
      skills: (json['skills'] as List).map((e) => SkillModel.fromJson(e)).toList(),
      projects: (json['projects'] as List).map((e) => ProjectModel.fromJson(e)).toList(),
    );
  }
}

class ProfileModel {
  final String name;
  final String nickname; // Tambahan
  final String title;
  final String email;
  final String location;
  final String instagram; // Tambahan
  final String github; // Tambahan
  final String bio; // Tambahan
  final String? photo;

  ProfileModel({
    required this.name,
    required this.nickname,
    required this.title,
    required this.email,
    required this.location,
    required this.instagram,
    required this.github,
    required this.bio,
    this.photo,
  });

  String get photoUrl => (photo != null && photo!.isNotEmpty) 
      ? '${AppConstants.baseUrl}/storage/$photo' 
      : '';

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      name: json['name'] ?? '',
      nickname: json['nickname'] ?? '',
      title: json['title'] ?? '',
      email: json['email'] ?? '',
      location: json['location'] ?? '',
      instagram: json['instagram'] ?? '',
      github: json['github'] ?? '',
      bio: json['bio'] ?? '',
      photo: json['photo'],
    );
  }
}

// Model Education, Skill, dan Project tetap sama
class EducationModel {
  final String year;
  final String institution;
  final String major;
  EducationModel({required this.year, required this.institution, required this.major});
  factory EducationModel.fromJson(Map<String, dynamic> json) => EducationModel(
    year: json['year'] ?? '',
    institution: json['institution'] ?? '',
    major: json['major'] ?? '',
  );
}

class SkillModel {
  final String name;
  SkillModel({required this.name});
  factory SkillModel.fromJson(Map<String, dynamic> json) => SkillModel(name: json['name'] ?? '');
}

class ProjectModel {
  final String title;
  final String description;
  ProjectModel({required this.title, required this.description});
  factory ProjectModel.fromJson(Map<String, dynamic> json) => ProjectModel(
    title: json['title'] ?? '',
    description: json['description'] ?? '',
  );
}