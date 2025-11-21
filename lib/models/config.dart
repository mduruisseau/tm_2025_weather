import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Config extends Equatable {
  final Color primaryColor;

  const Config({this.primaryColor = const Color(0xFF2196F3)});

  Config copyWith({Color? primaryColor}) =>
      Config(primaryColor: primaryColor ?? this.primaryColor);

  @override
  List<Object?> get props => [primaryColor];
}
