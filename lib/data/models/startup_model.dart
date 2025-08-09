import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ---------- MODEL ----------
class Startup {
  final String id;
  final String title;
  final String tagline;
  final String description;
  final int votes;
  final double rating;
  final int ratingCount;
  final bool isVoted;
  final DateTime createdAt;

  const Startup({
    required this.id,
    required this.title,
    required this.tagline,
    required this.description,
    this.votes = 0,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.isVoted = false,
    required this.createdAt,
  });

  Startup copyWith({
    String? id,
    String? title,
    String? tagline,
    String? description,
    int? votes,
    double? rating,
    int? ratingCount,
    bool? isVoted,
    DateTime? createdAt,
  }) {
    return Startup(
      id: id ?? this.id,
      title: title ?? this.title,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      votes: votes ?? this.votes,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      isVoted: isVoted ?? this.isVoted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Convert Startup to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'tagline': tagline,
      'description': description,
      'votes': votes,
      'rating': rating,
      'ratingCount': ratingCount,
      'isVoted': isVoted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create Startup from JSON
  factory Startup.fromJson(Map<String, dynamic> json) {
    return Startup(
      id: json['id'] as String,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      description: json['description'] as String,
      votes: json['votes'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['ratingCount'] as int? ?? 0,
      isVoted: json['isVoted'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}


/// this approach works but not optimize. As value notifier rebuild every listen, so for optimize performance we need to utilise rivepod of provider state managements.
//
// import 'package:flutter/cupertino.dart';
//
// class Startup {
//   final String id;
//   final String title;
//   final String tagline;
//   final String description;
//   final int votes;
//   ///it could be 0 -10 as by assignment instructor.
//   final double rating; // From 0.0 to 100.0
//   final int ratingCount; // Number of users who rated
//   final bool isVoted;
//
//   const Startup({
//     required this.id,
//     required this.title,
//     required this.tagline,
//     required this.description,
//     this.votes = 0,
//     this.rating = 0.0,
//     this.ratingCount = 0,
//     this.isVoted = false,
//   });
//
//   // Optional: Create from JSON
//   factory Startup.fromJson(Map<String, dynamic> json) {
//     return Startup(
//       id: json['id'],
//       title: json['title'],
//       tagline: json['tagline'],
//       description: json['description'],
//       votes: json['votes'] ?? 0,
//       rating: (json['rating'] ?? 0.0).toDouble(),
//       ratingCount: json['ratingCount'] ?? 0,
//       isVoted: json['isVoted'] ?? false,
//     );
//   }
//
//   // Optional: Convert to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'tagline': tagline,
//       'description': description,
//       'votes': votes,
//       'rating': rating,
//       'ratingCount': ratingCount,
//       'isVoted': isVoted,
//     };
//   }
//
//   // Optional: Copy with method
//   Startup copyWith({
//     String? id,
//     String? title,
//     String? tagline,
//     String? description,
//     int? votes,
//     double? rating,
//     int? ratingCount,
//     bool? isVoted,
//   }) {
//     return Startup(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       tagline: tagline ?? this.tagline,
//       description: description ?? this.description,
//       votes: votes ?? this.votes,
//       rating: rating ?? this.rating,
//       ratingCount: ratingCount ?? this.ratingCount,
//       isVoted: isVoted ?? this.isVoted,
//     );
//   }
// }
//
//
// // State
// class StartupState {
//   final Map<String, Startup> startups;
//
//   const StartupState({this.startups = const {}});
//
//   List<Startup> get all => startups.values.toList();
//
//   Startup? getById(String id) => startups[id];
//
//   StartupState addStartup(Startup startup) {
//     return copyWith(
//       startups: {
//         ...startups,
//         startup.id: startup,
//       },
//     );
//   }
//
//   StartupState updateStartup(Startup updated) {
//     if (!startups.containsKey(updated.id)) return this;
//     return copyWith(
//       startups: {
//         ...startups,
//         updated.id: updated,
//       },
//     );
//   }
//
//   StartupState removeStartup(String id) {
//     final newMap = Map<String, Startup>.from(startups)..remove(id);
//     return copyWith(startups: newMap);
//   }
//
//   StartupState copyWith({
//     Map<String, Startup>? startups,
//   }) {
//     return StartupState(
//       startups: startups ?? this.startups,
//     );
//   }
// }
//
// // Global ValueNotifier
// class StartupRepository {
//   static final ValueNotifier<StartupState> notifier =
//   ValueNotifier(StartupState(
//     startups: Map.fromEntries(
//       _generateInitialStartups().map((s) => MapEntry(s.id, s)),
//     ),
//   ));
//
//   static ValueNotifier<StartupState> get listenable => notifier;
//
//   static void add(Startup startup) {
//     notifier.value = notifier.value.addStartup(startup);
//   }
//
//   static void update(Startup updated) {
//     notifier.value = notifier.value.updateStartup(updated);
//   }
//
//   static void remove(String id) {
//     notifier.value = notifier.value.removeStartup(id);
//   }
//
//   static Startup? getById(String id) {
//     return notifier.value.getById(id);
//   }
//
//   static List<Startup> get all => notifier.value.all;
// }
//
// // Fake realistic startup data
// List<Startup> _generateInitialStartups() {
//   return [
//     Startup(
//       id: '1',
//       title: 'EcoWise',
//       tagline: 'Powering a greener tomorrow',
//       description: 'EcoWise connects individuals with local sustainability initiatives.',
//       votes: 23,
//       rating: 84.2,
//       ratingCount: 18,
//       isVoted: false,
//     ),
//     Startup(
//       id: '2',
//       title: 'FoodLoop',
//       tagline: 'No food left behind',
//       description: 'A food rescue app that redistributes surplus food to charities.',
//       votes: 47,
//       rating: 92.1,
//       ratingCount: 36,
//       isVoted: true,
//     ),
//     Startup(
//       id: '3',
//       title: 'MindBloom',
//       tagline: 'Mental wellness simplified',
//       description: 'MindBloom provides personalized meditation and therapy sessions.',
//       votes: 58,
//       rating: 88.7,
//       ratingCount: 44,
//       isVoted: false,
//     ),
//     Startup(
//       id: '4',
//       title: 'SkillForge',
//       tagline: 'Upskill your future',
//       description: 'An AI-powered learning platform for emerging technologies.',
//       votes: 39,
//       rating: 79.9,
//       ratingCount: 28,
//       isVoted: false,
//     ),
//     Startup(
//       id: '5',
//       title: 'PetNet',
//       tagline: 'Smart care for your pets',
//       description: 'Automated pet health tracking and remote monitoring tools.',
//       votes: 22,
//       rating: 74.5,
//       ratingCount: 19,
//       isVoted: true,
//     ),
//     Startup(
//       id: '6',
//       title: 'FarmLink',
//       tagline: 'Fresh produce, direct from farms',
//       description: 'A logistics platform connecting local farmers to urban buyers.',
//       votes: 65,
//       rating: 90.3,
//       ratingCount: 50,
//       isVoted: false,
//     ),
//     Startup(
//       id: '7',
//       title: 'ByteBudget',
//       tagline: 'Finance tracking made fun',
//       description: 'Helps Gen Z manage personal finance through gamification.',
//       votes: 31,
//       rating: 78.2,
//       ratingCount: 26,
//       isVoted: true,
//     ),
//     Startup(
//       id: '8',
//       title: 'HomeHive',
//       tagline: 'Smarter shared living',
//       description: 'A platform to manage co-living spaces and shared bills.',
//       votes: 18,
//       rating: 70.6,
//       ratingCount: 15,
//       isVoted: false,
//     ),
//     Startup(
//       id: '9',
//       title: 'HealthRoute',
//       tagline: 'Your health, your map',
//       description: 'Smart route planner for people with health limitations.',
//       votes: 24,
//       rating: 82.9,
//       ratingCount: 21,
//       isVoted: false,
//     ),
//     Startup(
//       id: '10',
//       title: 'CodeCampX',
//       tagline: 'Learn. Build. Launch.',
//       description: 'Remote bootcamps for underserved communities.',
//       votes: 43,
//       rating: 85.0,
//       ratingCount: 33,
//       isVoted: true,
//     ),
//   ];
// }