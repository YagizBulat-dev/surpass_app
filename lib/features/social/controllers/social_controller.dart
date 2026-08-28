import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../features/auth/controllers/auth_controller.dart';

class SocialState {
  final int followersCount;
  final int followingCount;
  final List<SocialPost> posts;
  final List<SocialChallenge> challenges;

  const SocialState({
    required this.followersCount,
    required this.followingCount,
    required this.posts,
    required this.challenges,
  });

  factory SocialState.zero() => const SocialState(
        followersCount: 0,
        followingCount: 0,
        posts: [],
        challenges: [],
      );

  bool get hasData => posts.isNotEmpty || followersCount > 0 || followingCount > 0;

  SocialState copyWith({
    int? followersCount,
    int? followingCount,
    List<SocialPost>? posts,
    List<SocialChallenge>? challenges,
  }) {
    return SocialState(
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      posts: posts ?? this.posts,
      challenges: challenges ?? this.challenges,
    );
  }

  Map<String, dynamic> toJson() => {
        'followersCount': followersCount,
        'followingCount': followingCount,
        'posts': posts.map((p) => p.toJson()).toList(),
        'challenges': challenges.map((c) => c.toJson()).toList(),
      };

  factory SocialState.fromJson(Map<String, dynamic> json) => SocialState(
        followersCount: json['followersCount'] ?? 0,
        followingCount: json['followingCount'] ?? 0,
        posts: (json['posts'] as List<dynamic>?)
                ?.map((p) => SocialPost.fromJson(p as Map<String, dynamic>))
                .toList() ??
            [],
        challenges: (json['challenges'] as List<dynamic>?)
                ?.map((c) =>
                    SocialChallenge.fromJson(c as Map<String, dynamic>))
                .toList() ??
            [],
      );
}

class SocialPost {
  final String id;
  final String authorName;
  final String content;
  final DateTime createdAt;
  final int likes;
  final int comments;

  const SocialPost({
    required this.id,
    required this.authorName,
    required this.content,
    required this.createdAt,
    required this.likes,
    required this.comments,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'authorName': authorName,
        'content': content,
        'createdAt': createdAt.toIso8601String(),
        'likes': likes,
        'comments': comments,
      };

  factory SocialPost.fromJson(Map<String, dynamic> json) => SocialPost(
        id: json['id'] ?? '',
        authorName: json['authorName'] ?? '',
        content: json['content'] ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String? ?? DateTime.now().toIso8601String()),
        likes: json['likes'] ?? 0,
        comments: json['comments'] ?? 0,
      );
}

class SocialChallenge {
  final String id;
  final String name;
  final int participants;
  final double progress;

  const SocialChallenge({
    required this.id,
    required this.name,
    required this.participants,
    required this.progress,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'participants': participants,
        'progress': progress,
      };

  factory SocialChallenge.fromJson(Map<String, dynamic> json) =>
      SocialChallenge(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        participants: json['participants'] ?? 0,
        progress: (json['progress'] ?? 0).toDouble(),
      );
}

class SocialController extends StateNotifier<SocialState> {
  final Ref _ref;

  SocialController(this._ref) : super(SocialState.zero()) {
    _loadSocial();
  }

  Future<void> _loadSocial() async {
    final userId = _ref.read(currentUserIdProvider);
    if (userId == null) {
      state = SocialState.zero();
      return;
    }

    final firestore = _ref.read(firestoreServiceProvider);
    final data = await firestore.readDoc(firestore.socialDoc(userId));

    if (data != null) {
      state = SocialState.fromJson(data);
      return;
    }

    state = SocialState.zero();
  }

  Future<void> refresh() async {
    state = SocialState.zero();
    await _loadSocial();
  }
}

final socialControllerProvider =
    StateNotifierProvider<SocialController, SocialState>((ref) {
  return SocialController(ref);
});
