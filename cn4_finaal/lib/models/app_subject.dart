import 'package:flutter/material.dart';

// Each subject is an object created from this class (OOP).
class AppSubject {
  final String id;
  final String name;
  final IconData icon;

  const AppSubject({
    required this.id,
    required this.name,
    required this.icon,
  });
}

const List<AppSubject> appSubjects = [
  AppSubject(
    id: 'cloud',
    name: 'Cloud Computing',
    icon: Icons.cloud_outlined,
  ),
  AppSubject(
    id: 'mobile_application',
    name: 'Mobile Application',
    icon: Icons.phone_android,
  ),
  AppSubject(
    id: 'crypto_network_security',
    name: 'Cryptography & Network Security',
    icon: Icons.security_outlined,
  ),
  AppSubject(
    id: 'wireless',
    name: 'Wireless',
    icon: Icons.wifi,
  ),
  AppSubject(
    id: 'queueing_theory',
    name: 'Queueing Theory',
    icon: Icons.account_tree_outlined,
  ),
  AppSubject(
    id: 'tasks',
    name: 'Tasks',
    icon: Icons.assignment_outlined,
  ),
];