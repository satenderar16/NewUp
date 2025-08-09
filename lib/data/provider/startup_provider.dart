import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/startup_model.dart';

/// ---------- PROVIDER ----------
final startupProvider = StateNotifierProvider<StartupNotifier, StartupState>(
      (ref) => StartupNotifier(),
);




/// ---------- STATE ----------

class StartupState {
  final List<Startup> startups; // ordered list
  final Map<String, Startup> startupMap; // fast lookup
  final bool isLoading;
  final String? error;

  const StartupState({
    required this.startups,
    required this.startupMap,
    this.isLoading = false,
    this.error,
  });

  factory StartupState.initial() => StartupState(
    startups: [],
    startupMap: {},
    isLoading: true,
  );

  StartupState copyWith({
    List<Startup>? startups,
    Map<String, Startup>? startupMap,
    bool? isLoading,
    String? error,
  }) {
    return StartupState(
      startups: startups ?? this.startups,
      startupMap: startupMap ?? this.startupMap,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}



class StartupNotifier extends StateNotifier<StartupState> {
  static const String idsKey = "startups_ids";
  late final SharedPreferences prefs;

  StartupNotifier() : super(StartupState.initial()) {
    _init();
  }

  /// Initialize prefs & load data
  Future<void> _init() async {
    state = state.copyWith(isLoading: true);
    try {
      prefs = await SharedPreferences.getInstance();

      final storedIds = prefs.getStringList(idsKey);
      if (storedIds != null && storedIds.isNotEmpty) {
        // Load all startups from prefs
        final startups = <Startup>[];
        for (final id in storedIds) {
          final jsonStr = prefs.getString("startup_$id");
          if (jsonStr != null) {
            startups.add(Startup.fromJson(jsonDecode(jsonStr)));
          }
        }
        setStartups(startups);
      } else {
        // Seed with initialStartups
        setStartups(initialStartups);
        await _saveAll(initialStartups);
      }

      state = state.copyWith(isLoading: false);
    } catch (e, stack) {
      debugPrint("Error initializing startups: $e");
      debugPrintStack(stackTrace: stack);
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// Save all startups at once (initial seeding only)
  Future<void> _saveAll(List<Startup> startups) async {
    try {
      final ids = startups.map((s) => s.id).toList();
      await prefs.setStringList(idsKey, ids);
      for (final s in startups) {
        await prefs.setString("startup_${s.id}", jsonEncode(s.toJson()));
      }
    } catch (e, stack) {
      state = state.copyWith(error: e.toString());
      debugPrint("Error saving all startups: $e");
      debugPrintStack(stackTrace: stack);
    }
  }

  /// Save one startup (safe async)
  Future<void> _saveSingle(Startup startup) async {
    try {
      final ids = prefs.getStringList(idsKey) ?? [];
      if (!ids.contains(startup.id)) {
        ids.add(startup.id);
        await prefs.setStringList(idsKey, ids);
      }
      await prefs.setString("startup_${startup.id}", jsonEncode(startup.toJson()));
    } catch (e, stack) {
      state = state.copyWith(error: e.toString());
      debugPrint("Error saving single startup: $e");
      debugPrintStack(stackTrace: stack);
    }
  }

  void setStartups(List<Startup> startups) {
    state = state.copyWith(
      startups: startups,
      startupMap: {for (final s in startups) s.id: s},
      isLoading: false,
      error: null,
    );
  }

  bool addStartup(Startup newStartup) {
    if (state.startupMap.containsKey(newStartup.id)) return false;

    state.startups.add(newStartup);
    state.startupMap[newStartup.id] = newStartup;
    state = state.copyWith();
    _saveSingle(newStartup);
    return true;
  }

  void updateStartup(String id, Startup updated) {
    final index = state.startups.indexWhere((s) => s.id == id);
    if (index == -1) return;

    state.startups[index] = updated;
    state.startupMap[id] = updated;
    state = state.copyWith();
    _saveSingle(updated);
  }

  void toggleVoteForStartup(String id) {
    final startup = state.startupMap[id];
    debugPrint("toggle called");
    if (startup == null) return;

    final updated = startup.copyWith(
      isVoted: !startup.isVoted,
      votes: startup.isVoted
          ? (startup.votes > 0 ? startup.votes - 1 : 0)
          : startup.votes + 1,
    );

    updateStartup(id, updated);
  }

  /// just for demo ,
    final initialStartups = [
      Startup(
        id: 'abridge',
        title: 'Abridge',
        tagline: 'AI-powered clinical note automation',
        description: 'Automates transcription of clinical notes for healthcare.',
        votes: 131,
        rating: 85.6,
        ratingCount: 45,
        createdAt: DateTime(2025, 8, 1, 10, 15),
      ),
      Startup(
        id: 'anysphere',
        title: 'Anysphere',
        tagline: 'AI coding assistant – Cursor',
        description: 'Helps developers with AI-powered coding assistance.',
        votes: 131,
        rating: 78.3,
        ratingCount: 33,
        createdAt: DateTime(2025, 7, 28, 14, 40),
      ),
      Startup(
        id: 'attention',
        title: 'Attention',
        tagline: 'CRM automation with NLP',
        description: 'Uses language models to automate CRM workflows.',
        votes: 54,
        rating: 72.1,
        ratingCount: 21,
        createdAt: DateTime(2025, 7, 22, 9, 5),
      ),
      Startup(
        id: 'clasp',
        title: 'Clasp',
        tagline: 'Talent acquisition solutions',
        description: 'Helps firms secure difficult-to-fill roles efficiently.',
        votes: 78,
        rating: 80.5,
        ratingCount: 28,
        createdAt: DateTime(2025, 7, 20, 16, 30),
      ),
      Startup(
        id: 'codametrix',
        title: 'CodaMetrix',
        tagline: 'AI medical coding',
        description: 'Automates medical coding with AI to reduce errors.',
        votes: 64,
        rating: 88.2,
        ratingCount: 37,
        createdAt: DateTime(2025, 7, 18, 11, 45),
      ),
      Startup(
        id: 'cohere_health',
        title: 'Cohere Health',
        tagline: 'Automated pre-authorization workflows',
        description: 'Streamlines medical pre-authorizations using AI.',
        votes: 121,
        rating: 92.4,
        ratingCount: 50,
        createdAt: DateTime(2025, 7, 15, 8, 20),
      ),
      Startup(
        id: 'coram_ai',
        title: 'Coram AI',
        tagline: 'AI for security systems',
        description: 'Enhances security surveillance with AI-driven insights.',
        votes: 99,
        rating: 69.7,
        ratingCount: 15,
        createdAt: DateTime(2025, 7, 10, 17, 0),
      ),
      Startup(
        id: 'cortica',
        title: 'Cortica',
        tagline: 'Comprehensive autism care',
        description: 'Supports children with autism via AI-enabled services.',
        votes: 99,
        rating: 76.0,
        ratingCount: 25,
        createdAt: DateTime(2025, 7, 5, 13, 50),
      ),
      Startup(
        id: 'decagon',
        title: 'Decagon',
        tagline: 'AI customer support agents',
        description: 'Deploys AI agents to handle customer inquiries.',
        votes: 102,
        rating: 83.1,
        ratingCount: 40,
        createdAt: DateTime(2025, 7, 3, 15, 0),
      ),
      Startup(
        id: 'harvey',
        title: 'Harvey',
        tagline: 'Generative AI for legal workflows',
        description: 'Automates legal document drafting and analysis.',
        votes: 150,
        rating: 95.3,
        ratingCount: 55,
        createdAt: DateTime(2025, 6, 30, 9, 10),
      ),
      Startup(
        id: 'perplexity_ai',
        title: 'Perplexity AI',
        tagline: 'AI-powered search engine',
        description: 'Conversational search backed by LLMs, millions of users.',
        votes: 200,
        rating: 91.7,
        ratingCount: 60,
        createdAt: DateTime(2025, 6, 25, 19, 45),
      ),
      Startup(
        id: 'zerotier',
        title: 'ZeroTier',
        tagline: 'Virtual network infrastructure',
        description: 'Simplifies network setup with virtual overlay networks.',
        votes: 75,
        rating: 79.9,
        ratingCount: 30,
        createdAt: DateTime(2025, 6, 20, 12, 5),
      ),
      Startup(
        id: 'scale_ai',
        title: 'Scale AI',
        tagline: 'AI data labeling & infrastructure',
        description: 'Supports AI model training with high-quality labels.',
        votes: 130,
        rating: 87.5,
        ratingCount: 47,
        createdAt: DateTime(2025, 6, 15, 18, 25),
      ),
      Startup(
        id: 'cradlewise',
        title: 'Cradlewise',
        tagline: 'Smart baby crib',
        description: 'Monitors & soothes babies using smart sensor tech.',
        votes: 56,
        rating: 74.4,
        ratingCount: 18,
        createdAt: DateTime(2025, 6, 10, 14, 0),
      ),
      Startup(
        id: 'deeplgram',
        title: 'Deepgram',
        tagline: 'Automatic speech recognition',
        description: 'Speech-to-text services powered by deep learning.',
        votes: 112,
        rating: 89.0,
        ratingCount: 42,
        createdAt: DateTime(2025, 6, 8, 10, 50),
      ),
      Startup(
        id: 'photo_room',
        title: 'PhotoRoom',
        tagline: 'Easy photo editing for creators',
        description: 'Removes backgrounds and stylizes photos instantly.',
        votes: 92,
        rating: 81.6,
        ratingCount: 35,
        createdAt: DateTime(2025, 6, 5, 16, 35),
      ),
      Startup(
        id: 'preply',
        title: 'Preply',
        tagline: 'Language learning marketplace',
        description: 'Connects students with tutors for online lessons.',
        votes: 109,
        rating: 85.9,
        ratingCount: 38,
        createdAt: DateTime(2025, 6, 1, 11, 25),
      ),
      Startup(
        id: 'ai_fi',
        title: 'AiFi',
        tagline: 'Autonomous retail solutions',
        description: 'Provides cashierless checkout and smart store tech.',
        votes: 65,
        rating: 70.5,
        ratingCount: 20,
        createdAt: DateTime(2025, 5, 28, 9, 40),
      ),
      Startup(
        id: 'spy',
        title: 'Perplexity AI',
        tagline: 'AI-powered search engine',
        description: 'Conversational search backed by LLMs.',
        votes: 180,
        rating: 90.2,
        ratingCount: 58,
        createdAt: DateTime(2025, 5, 25, 13, 0),
      ),
      Startup(
        id: 'neysa',
        title: 'Neysa',
        tagline: 'AI acceleration cloud platform',
        description: 'Offers GPU cloud and MLOps for generative AI. Raised 50M.',
        votes: 95,
        rating: 83.7,
        ratingCount: 33,
        createdAt: DateTime(2025, 5, 20, 8, 55),
      ),
    ];
  }

