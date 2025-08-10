import 'package:flutter/material.dart';

class ServiceModel {
  final String title;
  final String description;
  final String? imageAsset;
  final IconData icon;
  final List<String> imageList;

  ServiceModel({
    required this.title,
    required this.description,
    this.imageAsset,
    required this.icon,
    this.imageList = const [],
  });
}

final services = [
  ServiceModel(
    title: 'Mobile App Dev',
    description:
        'Crafting high-performance, user-friendly mobile applications using Dart, Kotlin, and Flutter, tailored for Android platforms to drive engagement and growth.',
    imageAsset: 'assets/images/mobile1.png',
    icon: Icons.phonelink_setup_rounded,
  ),
  ServiceModel(
    title: 'Native Android Dev',
    description:
        'Creating robust, scalable, and optimized Android applications using Kotlin, tailored to meet your business needs and enhance user engagement.',
    icon: Icons.android_rounded,
  ),
  ServiceModel(
    title: 'Cross-Platform App Dev',
    description:
        'Building seamless, high-performance mobile apps for both Android and iOS using Flutter and Dart, ensuring a consistent user experience across platforms.',
    imageList: [
      'assets/images/mobile2.png',
      'assets/images/mobile5.jpg',
      'assets/images/mobile.jpg',
      'assets/images/mobile4.jpg',
    ],
    icon: Icons.devices_rounded,
  ),
  ServiceModel(
    title: 'UI/UX Design Mobile Apps',
    description:
        'Designing intuitive, visually appealing, and user-centric interfaces for mobile applications, optimized for Flutter and Android platforms.',
    icon: Icons.design_services,
  ),
];
