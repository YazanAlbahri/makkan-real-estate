import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../models/property.dart';
import '../providers/property_provider.dart';
import 'auth_notifier.dart';

class PublishPropertyNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> publish(Property property, List<XFile> images) async {
    state = const AsyncLoading();

    final service = ref.read(propertyServiceProvider);
    final authState = ref.read(authNotifierProvider);
    final token = authState.token;


    try {
      if (token == null) {
        throw Exception("Authentication token is missing. Please log in again.");
      }
      
      await service.publishProperty(property, images, token);
      
      // 🔹 تحديث قائمة العقارات بعد النشر بنجاح
      ref.invalidate(allProperty);
      
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
