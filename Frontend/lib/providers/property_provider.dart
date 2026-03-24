import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:your_property/models/property.dart';

import '../client/dio_client.dart';
import '../models/app_user.dart';
import '../models/message.dart';
import '../models/property_filter.dart';
import '../notifier/auth_notifier.dart';
import '../notifier/publish_property_notifier.dart';


class ApiService {

  Future<List<Property>> getRecommendedProperties() async {
    Dio dio = DioClient().dio;

    Response r = await dio.get('recommended-properties');

    if (r.statusCode == 200) {
      final List<Property> properties = [];

      properties.addAll(
        (r.data as List).map((e) => Property.fromJson(e)),
      );

      return properties;
    }

    throw Exception("Failed to load recommended properties");
  }

  Future<List<Property>> getAllProperty() async {
    Dio dio = DioClient().dio;
    try {
      Response r = await dio.get('properties');
      if (r.statusCode == 200) {
        final List<Property> allProperty = [];
        
        // Laravel Pagination handling
        List<dynamic> temp;
        if (r.data is Map && r.data.containsKey('data')) {
          temp = r.data['data'];
        } else {
          temp = r.data;
        }
        
        allProperty.addAll(temp.map((e) => Property.fromJson(e)));
        return allProperty;
      } else {
        throw Exception('Loading Error');
      }
    } catch (e) {
      print("Error fetching properties: $e");
      throw Exception('$e');
    }
  }

  Future<bool> deleteProperty(int propertyId, String token) async {
    Dio dio = DioClient().dio;

    try {
      final response = await dio.delete(
        'properties/$propertyId',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return response.statusCode == 200;
    } catch (e) {
      print("Error deleting property: $e");
      return false;
    }
  }

  Future<Property?> publishProperty(
      Property property,
      List<XFile> images,
      String token,
      ) async {
    Dio dio = Dio(BaseOptions(
      baseUrl: "http://10.0.2.2:8000/api/",
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    ));

    try {
      // 1️⃣ إرسال بيانات العقار
      final propertyResponse = await dio.post(
        'properties',
        data: {
          'type': property.type,
          'rooms': property.rooms,
          'location': property.location,
          'area': property.area,
          'property_for': property.propertyFor,
          'price': property.price,
        },
      );

      if (propertyResponse.statusCode != 201 && propertyResponse.statusCode != 200) {
        throw Exception("Failed to create property.");
      }

      final createdProperty = Property.fromJson(propertyResponse.data);

      // 2️⃣ رفع الصور
      if (images.isNotEmpty) {
        FormData formData = FormData();
        for (var image in images) {
          formData.files.add(
            MapEntry(
              'images[]', 
              await MultipartFile.fromFile(
                image.path,
                filename: image.name,
              ),
            ),
          );
        }

        await dio.post(
          'properties/${createdProperty.id}/images',
          data: formData,
          options: Options(
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
              "Content-Type": "multipart/form-data",
            },
          ),
        );
      }

      return createdProperty;
    } on DioException catch (e) {
      print("Dio Error during publish: ${e.response?.data}");
      if (e.response?.statusCode == 401) {
         throw Exception("Session expired. Please log out and log in again.");
      }
      throw Exception(e.response?.data['message'] ?? "Server error occurred");
    } catch (e) {
      print("General Error during publish: $e");
      rethrow;
    }
  }

  // 🔹  دالة تسجيل الخروج للسيرفر
  Future<void> logout(String token) async {
    Dio dio = DioClient().dio;
    try {
      await dio.post(
        'logout',
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      print("Logout error on server: $e");
      // نستمر في تسجيل الخروج محلياً حتى لو فشل السيرفر
    }
  }

  // 🔹 دوال المراسلة ...
  Future<int> getOrCreateConversation(int propertyId, String token) async {
    Dio dio = DioClient().dio;
    Response r = await dio.post(
      'conversations',
      data: {'property_id': propertyId},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return r.data['id'];
  }

  Future<List<dynamic>> fetchConversationMessages(int conversationId, String token) async {
    Dio dio = DioClient().dio;
    Response r = await dio.get(
      'conversations/$conversationId/messages',
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return r.data;
  }

  Future<void> sendChatMessage(int conversationId, String message, String token) async {
    Dio dio = DioClient().dio;
    await dio.post(
      'conversations/$conversationId/messages',
      data: {'message': message},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future<List<dynamic>> fetchInbox(String token) async {
    Dio dio = DioClient().dio;
    Response r = await dio.get(
      'inbox',
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return r.data;
  }
}


Future<Map<String, dynamic>> toggleLike(int propertyId) async {
  Dio dio = DioClient().dio;

  final response = await dio.post('properties/$propertyId/like');

  return response.data;
}

final propertyProvider = Provider<ApiService>((ref) => ApiService());


final allProperty = FutureProvider<List<Property>>((ref) {
  return ref.watch(propertyProvider).getAllProperty();
});

final propertyFilterProvider = StateProvider<PropertyFilter?>((ref) => null);

final dioProvider = Provider((ref) {
  return Dio();
});

final propertyServiceProvider = Provider((ref) {
  return ApiService();
});

final recommendedPropertiesProvider =
FutureProvider<List<Property>>((ref) {
  return ref.watch(propertyProvider).getRecommendedProperties();
});


final publishPropertyProvider =
    AsyncNotifierProvider<PublishPropertyNotifier, void>(
        PublishPropertyNotifier.new);

final filteredPropertiesProvider = FutureProvider<List<Property>>((ref) async {
  final filter = ref.watch(propertyFilterProvider);
  final allPropertiesAsync = ref.watch(allProperty);

  if (allPropertiesAsync is AsyncLoading || allPropertiesAsync is AsyncError) {
    return [];
  }
  final allProperties = allPropertiesAsync.value ?? [];
  if (filter == null) {
    return allProperties;
  }
  return allProperties.where((property) {
    final matchCity =
        filter.location == null ||
            property.location?.toLowerCase() == filter.location!.toLowerCase();

    final matchFor =
        filter.propertyFor == null ||
            property.propertyFor?.toLowerCase() ==
                filter.propertyFor!.toLowerCase();

    final matchType =
        filter.propertyTypes == null ||
            filter.propertyTypes!
                .map((e) => e.toLowerCase())
                .contains(property.type?.toLowerCase());

    final matchMinPrice =
        filter.minPrice == null ||
            (property.price != null &&
                property.price! >= filter.minPrice!);

    final matchMaxPrice =
        filter.maxPrice == null ||
            (property.price != null &&
                property.price! <= filter.maxPrice!);

    final matchRooms =
        filter.rooms == null ||
            filter.rooms == "Any" ||
            property.rooms.toString() == filter.rooms;

    print("FILTER bedrooms: ${filter.rooms}");
    print("PROPERTY rooms: ${property.rooms}");

    return matchCity &&
        matchFor &&
        matchType &&
        matchMinPrice &&
        matchMaxPrice &&
        matchRooms;
  }).toList();
});

final conversationMessagesProvider =
FutureProvider.family<List<Message>, int>((ref, conversationId) async {
  final token = ref.read(authNotifierProvider).token!;
  final data = await ApiService().fetchConversationMessages(conversationId, token);

  return data.map<Message>((e) => Message.fromJson(e)).toList();
});

final chatProvider = Provider((ref) => ApiService());

final myPropertiesProvider = FutureProvider<List<Property>>((ref) async {
  final authState = ref.watch(authNotifierProvider);
  final user = authState.user;

  if (user == null) return [];

  final allProperties = await ref.watch(allProperty.future);

  final myProps = allProperties
      .where((property) => property.personId == user.id)
      .toList();
      
  return myProps;
});
