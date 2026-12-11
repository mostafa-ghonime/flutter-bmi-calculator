import 'package:flutter/material.dart';

/// The two options the design offers for the body model.
enum Gender {
  female('FEMALE', Icons.female),
  male('MALE', Icons.male);

  const Gender(this.label, this.icon);

  final String label;
  final IconData icon;
}
