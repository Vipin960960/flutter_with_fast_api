import '../../data/modal/crud_item.dart';
import '../../data/modal/media_upload.dart';
import '../../presentation/utility/api_reponse.dart';
import '../repository/common_repository.dart';

class CommonUseCase {
  CommonRepository repository;

  CommonUseCase({required this.repository});

  Future<ApiResponse<String>> appLogin(String username, String password) {
    return repository.executeAppLogin(username, password);
  }

  // CRUD Use Cases
  Future<ApiResponse<CRUDItem>> createItem(
      String name, String description, owner) {
    final newItem =
        CRUDItem(name: name, description: description, owner: owner);
    return repository.createItem(newItem);
  }

  Future<ApiResponse<List<CRUDItem>>> fetchItems() {
    return repository.fetchItems();
  }

  Future<ApiResponse<CRUDItem>> updateItem(CRUDItem item) {
    return repository.updateItem(item);
  }

  Future<ApiResponse<void>> deleteItem(int id) {
    return repository.deleteItem(id);
  }

  // === MEDIA CRUD ===
  Future<ApiResponse<List<MediaAsset>>> fetchMediaAssets() {
    return repository.fetchMediaAssets();
  }

  Future<ApiResponse<MediaAsset>> createMediaAsset({
    required String title,
    required String description,
    required FileUploadData fileData,
  }) {
    return repository.createMediaAsset(
      title: title,
      description: description,
      fileData: fileData,
    );
  }

  Future<ApiResponse<MediaAsset>> updateMediaAsset({
    required int id,
    required String title,
    required String description,
    FileUploadData? fileData,
  }) {
    return repository.updateMediaAsset(
      id: id,
      title: title,
      description: description,
      fileData: fileData,
    );
  }

  Future<ApiResponse<bool>> deleteMediaAsset(int id) {
    return repository.deleteMediaAsset(id);
  }
}
