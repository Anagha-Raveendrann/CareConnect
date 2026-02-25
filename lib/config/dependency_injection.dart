import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/auth/data/datasource/auth_remote_datasource.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/verify_otp.dart';
import '../features/auth/presentation/provider/auth_provider.dart';

class DependencyInjection {
  // Provide a typed list for MultiProvider
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(
      create: (_) => AuthProvider(
        VerifyOtp(
          AuthRepositoryImpl(
            AuthRemoteDatasource(),
          ),
        ),
      ),
    ),
  ];
}