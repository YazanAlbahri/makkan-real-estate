import 'package:flutter_riverpod/legacy.dart';

final likesProvider = StateNotifierProvider<LikesNotifier, Map<int, Map<String, dynamic>>>(
      (ref) => LikesNotifier(),
);

class LikesNotifier extends StateNotifier<Map<int, Map<String, dynamic>>> {
  LikesNotifier() : super({});

  void updateLike(int propertyId, bool liked, int count) {
    state = {
      ...state,
      propertyId: {
        'liked': liked,
        'count': count,
      }
    };
  }

  bool isLiked(int propertyId) {
    return state[propertyId]?['liked'] ?? false;
  }

  int getLikesCount(int propertyId, int defaultCount) {
    return state[propertyId]?['count'] ?? defaultCount;
  }
}