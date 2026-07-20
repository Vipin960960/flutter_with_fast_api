import '../../data/repository/common_repository_impl.dart';
import '../../domain/usecase/common_usecase.dart';
import 'dio_service.dart';

final dioService = DioService();
final repository = CommonRepositoryImpl(dioService: dioService);
final commonUseCase = CommonUseCase(repository: repository);
