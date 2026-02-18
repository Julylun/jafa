import 'package:flutter/material.dart';

class NodeModel {
  final int id;
  final String firstName;
  final String lastName;
  final bool alive;
  final String image;
  final NodeModel? dad;
  final NodeModel? mom;
  Offset position;
  bool isExpanded;
  bool isSelected;

  NodeModel({
    required this.id,
    required this.position,
    required this.firstName,
    required this.lastName,
    required this.alive,
    required this.image,
    this.dad,
    this.mom,
    this.isExpanded = false,
    this.isSelected = false,
  });

  factory NodeModel.fromJson(Map<String, dynamic> json) {
    return NodeModel(
      id: json['id'] as int,
      position: Offset(
        (json['positionX'] as num).toDouble(),
        (json['positionY'] as num).toDouble(),
      ),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      alive: json['alive'] as bool,
      image: json['image'] as String,
      mom: json['mom'] != null ? NodeModel.fromJson(json['mom']) : null,
      dad: json['dad'] != null ? NodeModel.fromJson(json['dad']) : null,
    );
  }
}
