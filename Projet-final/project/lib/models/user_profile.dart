class UserProfile {
  String name;
  String fullName;
  int age;
  double currentWaterLiters;
  double targetWaterLiters;
  int currentSteps;
  int targetSteps;
  double targetWeightKg;
  bool isDarkMode;

  UserProfile({
    this.name = 'raouf',
    this.fullName = 'raouf RM',
    this.age = 22,
    this.currentWaterLiters = 1.5,
    this.targetWaterLiters = 2.0,
    this.currentSteps = 6420,
    this.targetSteps = 10000,
    this.targetWeightKg = 68.0,
    this.isDarkMode = false,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'fullName': fullName,
        'age': age,
        'currentWaterLiters': currentWaterLiters,
        'targetWaterLiters': targetWaterLiters,
        'currentSteps': currentSteps,
        'targetSteps': targetSteps,
        'targetWeightKg': targetWeightKg,
        'isDarkMode': isDarkMode,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] ?? 'raouf',
        fullName: json['fullName'] ?? 'raouf RM',
        age: json['age'] ?? 22,
        currentWaterLiters: (json['currentWaterLiters'] as num?)?.toDouble() ?? 1.5,
        targetWaterLiters: (json['targetWaterLiters'] as num?)?.toDouble() ?? 2.0,
        currentSteps: json['currentSteps'] ?? 6420,
        targetSteps: json['targetSteps'] ?? 10000,
        targetWeightKg: (json['targetWeightKg'] as num?)?.toDouble() ?? 68.0,
        isDarkMode: json['isDarkMode'] ?? false,
      );
}