import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final savedPropertiesProvider = StateNotifierProvider<SavedPropertiesNotifier, Set<int>>((ref) {
  return SavedPropertiesNotifier();
});

class SavedPropertiesNotifier extends StateNotifier<Set<int>> {
  SavedPropertiesNotifier() : super({});

  void toggleSave(int propertyId) {
    if (state.contains(propertyId)) {
      state = {...state}..remove(propertyId); // إزالة العقار إذا كان محفوظًا
    } else {
      state = {...state}..add(propertyId); // إضافة العقار إلى القائمة
    }
  }

  bool isSaved(int propertyId) {
    return state.contains(propertyId);
  }
}
