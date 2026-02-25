import 'package:provider/provider.dart';
import '../features/auth/presentation/provider/auth_provider.dart';

final providers = [
  ChangeNotifierProvider<AuthProvider>(
    create: (_) => AuthProvider(),
  ),
];