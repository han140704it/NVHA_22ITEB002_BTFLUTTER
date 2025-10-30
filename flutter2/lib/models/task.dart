

class Task {
  String name;
  bool isCompleted;

  Task({required this.name, this.isCompleted = false});
  Map<String, dynamic> toJson() => {
    'name': name,
    'isCompleted': isCompleted,
  };
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      name: json['name'] as String,
      isCompleted: json['isCompleted'] as bool,
    );
  }
}