import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/event.dart';
import '../models/model_profile.dart';
import '../models/announcement.dart';
import '../models/club.dart';

class ApiService {
  // Update this to your backend URL
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  String? _token;

  // Set authentication token
  void setToken(String token) {
    _token = token;
  }

  // Get headers with authentication
  Map<String, String> _getHeaders() {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // ==================== EVENTS ====================

  Future<List<Event>> getEvents() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/events'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Event.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load events');
      }
    } catch (e) {
      throw Exception('Error fetching events: $e');
    }
  }

  Future<Event> getEventById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/events/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return Event.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load event');
      }
    } catch (e) {
      throw Exception('Error fetching event: $e');
    }
  }

  Future<Event> createEvent(Map<String, dynamic> eventData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/events/'),
        headers: _getHeaders(),
        body: json.encode(eventData),
      );

      if (response.statusCode == 200) {
        return Event.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create event: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating event: $e');
    }
  }

  Future<Event> updateEvent(int id, Map<String, dynamic> eventData) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/events/$id'),
        headers: _getHeaders(),
        body: json.encode(eventData),
      );

      if (response.statusCode == 200) {
        return Event.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update event: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error updating event: $e');
    }
  }

  Future<void> deleteEvent(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/events/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete event: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error deleting event: $e');
    }
  }

  // ==================== MODELS ====================

  Future<List<ModelProfile>> getModels() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/models'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => ModelProfile.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load models');
      }
    } catch (e) {
      throw Exception('Error fetching models: $e');
    }
  }

  Future<Map<String, dynamic>> likeModel(int modelId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/models/$modelId/like'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to like model');
      }
    } catch (e) {
      throw Exception('Error liking model: $e');
    }
  }

  Future<Map<String, dynamic>> unlikeModel(int modelId) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/models/$modelId/like'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to unlike model');
      }
    } catch (e) {
      throw Exception('Error unliking model: $e');
    }
  }

  Future<ModelProfile> createModel(Map<String, dynamic> modelData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/models/'),
        headers: _getHeaders(),
        body: json.encode(modelData),
      );

      if (response.statusCode == 200) {
        return ModelProfile.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create model: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating model: $e');
    }
  }

  Future<void> deleteModel(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/models/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete model: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error deleting model: $e');
    }
  }

  // ==================== ANNOUNCEMENTS ====================

  Future<List<Announcement>> getAnnouncements() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/announcements'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Announcement.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load announcements');
      }
    } catch (e) {
      throw Exception('Error fetching announcements: $e');
    }
  }

  Future<Announcement> createAnnouncement(
      Map<String, dynamic> announcementData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/announcements/'),
        headers: _getHeaders(),
        body: json.encode(announcementData),
      );

      if (response.statusCode == 200) {
        return Announcement.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create announcement: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating announcement: $e');
    }
  }

  Future<Announcement> updateAnnouncement(
      int id, Map<String, dynamic> announcementData) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/announcements/$id'),
        headers: _getHeaders(),
        body: json.encode(announcementData),
      );

      if (response.statusCode == 200) {
        return Announcement.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update announcement: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error updating announcement: $e');
    }
  }

  Future<void> deleteAnnouncement(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/announcements/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete announcement: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error deleting announcement: $e');
    }
  }

  // ==================== CLUBS ====================

  Future<List<Club>> getClubs({String? category, bool? isActive}) async {
    try {
      var uri = Uri.parse('$baseUrl/clubs/');

      Map<String, String> queryParams = {};
      if (category != null) queryParams['category'] = category;
      if (isActive != null) queryParams['is_active'] = isActive.toString();

      if (queryParams.isNotEmpty) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final response = await http.get(uri, headers: _getHeaders());

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Club.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load clubs');
      }
    } catch (e) {
      throw Exception('Error fetching clubs: $e');
    }
  }

  Future<Club> getClubById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/clubs/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return Club.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load club');
      }
    } catch (e) {
      throw Exception('Error fetching club: $e');
    }
  }

  Future<List<String>> getClubCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/clubs/categories/list'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<String>();
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<Club> createClub(Map<String, dynamic> clubData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/clubs/'),
        headers: _getHeaders(),
        body: json.encode(clubData),
      );

      if (response.statusCode == 200) {
        return Club.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create club: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating club: $e');
    }
  }

  Future<Club> updateClub(int id, Map<String, dynamic> clubData) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/clubs/$id'),
        headers: _getHeaders(),
        body: json.encode(clubData),
      );

      if (response.statusCode == 200) {
        return Club.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update club: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error updating club: $e');
    }
  }

  Future<void> deleteClub(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/clubs/$id'),
        headers: _getHeaders(),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete club: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error deleting club: $e');
    }
  }

  // ==================== AUTHENTICATION ====================

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _token = data['access_token'];
        return data;
      } else {
        throw Exception('Login failed');
      }
    } catch (e) {
      throw Exception('Error logging in: $e');
    }
  }

  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String name,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
          'name': name,
        }),
      );

      if (response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        throw Exception('Registration failed');
      }
    } catch (e) {
      throw Exception('Error registering: $e');
    }
  }

  void logout() {
    _token = null;
  }
}
