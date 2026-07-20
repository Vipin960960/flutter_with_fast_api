import '../../data/modal/crud_item.dart';
import '../../data/modal/media_upload.dart';
import '../../presentation/utility/api_reponse.dart';

abstract class CommonRepository {
  Future<ApiResponse<String>> executeAppLogin(
    String username,
    String password,
  );

  // CRUD Operations
  Future<ApiResponse<CRUDItem>> createItem(CRUDItem item);
  Future<ApiResponse<List<CRUDItem>>> fetchItems();
  Future<ApiResponse<CRUDItem>> updateItem(CRUDItem item);
  Future<ApiResponse<void>> deleteItem(int id);

  // MEDIA CRUD
  Future<ApiResponse<List<MediaAsset>>> fetchMediaAssets();

  Future<ApiResponse<MediaAsset>> createMediaAsset({
    required String title,
    required String description,
    required FileUploadData fileData,
  });

  Future<ApiResponse<MediaAsset>> updateMediaAsset({
    required int id,
    required String title,
    required String description,
    FileUploadData? fileData,
  });

  Future<ApiResponse<bool>> deleteMediaAsset(int id);
}
