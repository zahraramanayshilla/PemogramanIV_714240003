import 'user.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';



class DataService {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://reqres.in/api',
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'x-api-key': 'reqres_b7c6d2cea2a04b22a379a799e186c53d',
      },
    ),
  );

  Future getUsers() async {
    try {
      final response = await dio.get('/users');

      debugPrint('STATUS : ${response.statusCode}');
      debugPrint('DATA : ${response.data}');
      return response.data;
    } catch (e) {
      debugPrint('ERROR : $e');
      return null;
    }
  }

  Future<UserCreate?> postUser(UserCreate user) async {
    try {
      final response = await dio.post(
        '/users',
        data: user.toMap(),
      );

      debugPrint('STATUS : ${response.statusCode}');
      debugPrint('DATA : ${response.data}');

      if (response.statusCode == 201) {
       return UserCreate.fromJson(response.data);
       }
      
      return null;
    } on DioException catch (e) {
      debugPrint ('DIO ERROR STATUS : ${e.response?.statusCode}');
      debugPrint ('DIO ERROR DATA : ${e.response?.data}');

      return null;
    } catch (e) {
      debugPrint('ERROR : $e');
      return null;
    }
  }

  Future<UserUpdate?> putUser(String idUser, UserUpdate user) async {
    try {
      final response = await dio.put('/users/$idUser', data: user.toMap());

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA : ${response.data}');

      if (response.statusCode == 200) {
        return UserUpdate.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
      debugPrint('DIO ERROR DATA : ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }
  
  Future<dynamic> deleteUser(String idUser) async {
  try {
    final response = await dio.delete('/users/$idUser');

    debugPrint('STATUS: ${response.statusCode}');
    debugPrint('DATA  : ${response.data}');

    // ReqRes mengembalikan 204 (No Content) untuk DELETE
    if (response.statusCode == 204) {
      return 'Delete user success'; // Mengembalikan string karena di reqres tidak ada body
    }

    return null;
  } on DioException catch (e) {
    // Melihat error detail dari server
    debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
    debugPrint('DIO ERROR DATA  : ${e.response?.data}');
    return null;
  } catch (e) {
    debugPrint('ERROR: $e');
    return null;
  }
}

Future<Iterable<User>?> getUserModel() async {
  try {
    final response = await dio.get('/users');

    if (response.statusCode == 200) {
      final users = (response.data['data'] as List)
          .map((user) => User.fromJson(user))
          .toList();

      return users;
    }

    return null;
  } on DioException catch (e) {
    debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
    debugPrint('DIO ERROR DATA  : ${e.response?.data}');
    return null;
  } catch (e) {
    debugPrint('ERROR: $e');
    return null;
  }
}
  
}
