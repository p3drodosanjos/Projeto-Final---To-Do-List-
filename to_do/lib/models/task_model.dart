import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String? id;
  final String userId;
  final String title;
  final String description;
  final String observation;
  final bool isCompleted;
  final DateTime? createdAt;

  const Task({
    this.id,
    required this.userId,
    required this.title,
    required this.description,
    this.observation = '',
    this.isCompleted = false,
    this.createdAt,
  });

  Task copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? observation,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      observation: observation ?? this.observation,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'observation': observation,
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    final timestamp = map['createdAt'];
    return Task(
      id: id,
      userId: map['userId'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      observation: map['observation'] as String? ?? '',
      isCompleted: map['isCompleted'] as bool? ?? false,
      createdAt: timestamp is Timestamp
          ? timestamp.toDate()
          : timestamp is DateTime
          ? timestamp
          : null,
    );
  }
}
