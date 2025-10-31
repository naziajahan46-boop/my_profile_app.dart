class UserProfile {
  final String name;
  final String profession;
  final String email;
  final String phone;
  final String location;
  final String linkedinUrl;
  final String githubUrl;
  final List<String> education;
  final List<String> skills;
  final List<String> hobbies;

  const UserProfile({
    required this.name,
    required this.profession,
    required this.email,
    required this.phone,
    required this.location,
    required this.linkedinUrl,
    required this.githubUrl,
    required this.education,
    required this.skills,
    required this.hobbies,
  });

  // Static method to create a dummy profile instance
  static UserProfile get dummyProfile => const UserProfile(
    name: "Nazia Jahan",
    profession: "Student",
    email: "naziajahan46@gmail.com.com",
    phone: "0355-5857806",
    location: "Muhammad Abad Danyore",
    linkedinUrl: "https://www.linkedin.com/in/nazia-jahan-digital-marketing/",
    githubUrl: "https://github.com/naziajahan46-boop",
    education: [
      "Matric. Science - Diamond Jubilee High School Danyore",
      "FSC. Computer Science - Public School And College Jutial Gilgit",
    ],
    skills: [
      "Flutter", "Dart", "HTML", "CSS",
      "PYTHON", "Data Analytics",
    ],
    hobbies: [
      "Hiking", "Photography", "Reading Sci-Fi", "Coding Side Projects",
    ],
  );
}