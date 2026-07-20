import 'dart:async';

import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/service/dio_service.dart';
import '../../domain/repository/common_repository.dart';
import '../../presentation/utility/api_reponse.dart';
import '../modal/crud_item.dart';
import '../modal/media_upload.dart';

class CommonRepositoryImpl implements CommonRepository {
  final DioService dioService;

  CommonRepositoryImpl({required this.dioService});

  @override
  Future<ApiResponse<String>> executeAppLogin(
      String username, String password) async {
    try {
      final loginResponse = await dioService.post(ApiConstants.login, data: {
        "username": username,
        "password": password,
      });

      final token = loginResponse.data['access'];
      dioService.setAccessToken(token);

      return ApiResponse.success("Login successfully");
    } catch (e) {
      return ApiResponse.error(
        "An error occurred during ${ApiConstants.login}: $e",
      );
    }
  }

  @override
  Future<ApiResponse<CRUDItem>> createItem(CRUDItem item) async {
    try {
      final response = await dioService.post(
        ApiConstants.crudItems,
        data: item.toJson(),
      );
      return ApiResponse.success(CRUDItem.fromJson(response.data));
    } catch (e) {
      return ApiResponse.error("Failed to create item: $e");
    }
  }

  @override
  Future<ApiResponse<List<CRUDItem>>> fetchItems() async {
    try {
      final response = await dioService.get(ApiConstants.crudItems);
      final List<CRUDItem> items = [];
      for (int i = 0; i < response.data.length; i++) {
        final json = response.data[i];
        items.add(CRUDItem.fromJson(json));
      }
      return ApiResponse.success(items);
    } catch (e) {
      return ApiResponse.error("Failed to fetch items: $e");
    }
  }

  @override
  Future<ApiResponse<CRUDItem>> updateItem(CRUDItem item) async {
    try {
      if (item.id == null) {
        return ApiResponse.error("Cannot update item without an ID.");
      }
      final path = "${ApiConstants.crudItems}${item.id}/";
      final response = await dioService.put(path, data: item.toJson());
      return ApiResponse.success(CRUDItem.fromJson(response.data));
    } catch (e) {
      return ApiResponse.error("Failed to update item: $e");
    }
  }

  @override
  Future<ApiResponse<void>> deleteItem(int id) async {
    try {
      final path = "${ApiConstants.crudItems}$id/";
      await dioService.delete(path, data: id);
      return ApiResponse.success(null);
    } catch (e) {
      return ApiResponse.error("Failed to delete item: $e");
    }
  }

  @override
  Future<ApiResponse<List<MediaAsset>>> fetchMediaAssets() async {
    try {
      final response = await dioService.get(ApiConstants.mediaUpload);
      final list =
          (response.data as List).map((e) => MediaAsset.fromJson(e)).toList();

      return ApiResponse.success(list);
    } catch (e) {
      return ApiResponse.error("Failed to fetch media assets → $e");
    }
  }

  @override
  Future<ApiResponse<MediaAsset>> createMediaAsset({
    required String title,
    required String description,
    required FileUploadData fileData,
  }) async {
    try {
      final form = FormData.fromMap({
        "title": title,
        "description": description,
        "file": await MultipartFile.fromFile(
          fileData.path,
          filename: fileData.name,
          contentType: DioMediaType.parse(fileData.mimeType),
        ),
      });

      final res = await dioService.post(ApiConstants.mediaUpload, data: form);
      return ApiResponse.success(MediaAsset.fromJson(res.data));
    } catch (e) {
      return ApiResponse.error("Failed to create asset → $e");
    }
  }

  @override
  Future<ApiResponse<MediaAsset>> updateMediaAsset({
    required int id,
    required String title,
    required String description,
    FileUploadData? fileData,
  }) async {
    try {
      final data = {
        "title": title,
        "description": description,
      };

      final map = FormData.fromMap(data);

      if (fileData != null) {
        map.files.add(
          MapEntry(
            "file",
            await MultipartFile.fromFile(
              fileData.path,
              filename: fileData.name,
              contentType: DioMediaType.parse(fileData.mimeType),
            ),
          ),
        );
      }

      final res =
          await dioService.patch("${ApiConstants.mediaUpload}$id/", data: map);

      return ApiResponse.success(MediaAsset.fromJson(res.data));
    } catch (e) {
      return ApiResponse.error("Failed to update asset → $e");
    }
  }

  @override
  Future<ApiResponse<bool>> deleteMediaAsset(int id) async {
    try {
      await dioService.delete("${ApiConstants.mediaUpload}$id/");
      return ApiResponse.success(true);
    } catch (e) {
      return ApiResponse.error("Failed to delete asset → $e");
    }
  }
}
