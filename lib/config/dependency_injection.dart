import 'package:care_connect/core/network/dio_client.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../features/auth/data/datasource/auth_remote_datasource.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/verify_otp.dart';
import '../features/auth/presentation/provider/auth_provider.dart';

class DependencyInjection {
  static List<SingleChildWidget> providers = [
    Provider<ApiClient>(
      create: (_) => ApiClient(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProvider(
        VerifyOtp(
          AuthRepositoryImpl(
            AuthRemoteDatasource(
              dio: context.read<ApiClient>().dio,
            ),
          ),
        ),
      ),
    ),
  ];
}