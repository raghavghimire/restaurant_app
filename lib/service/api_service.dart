// import 'package:dio/dio.dart';
// import 'package:food_app/service/localstrorage.dart';
// // import 'local_storage_service.dart';

// class ApiService {
//   Dio dio = Dio();

//   Future<Response> post(String endpoint, Map<String, dynamic> data) async {
//     final domain = await LocalStorageService.getData('domain');
//     final token = await LocalStorageService.getData('userToken');
//     final tenantId = await LocalStorageService.getData('tenantId');

//     dio.options.headers = {
//       'Authorization': token != null ? 'Bearer $token' : '',
//       'tenant-id': tenantId ?? '',
//       'Content-Type': 'application/json',
//     };

//     return dio.post('$domain$endpoint', data: data);
//   }

//   Future<Response> get(String endpoint) async {
//     final domain = await LocalStorageService.getData('domain');
//     final token = await LocalStorageService.getData('userToken');
//     final tenantId = await LocalStorageService.getData('tenantId');

//     dio.options.headers = {
//       'Authorization': token != null ? 'Bearer $token' : '',
//       'tenant-id': tenantId ?? '',
//       'Content-Type': 'application/json',
//     };

//     return dio.get('$domain$endpoint');
//   }
// }
