import 'package:alive/presentation/viewmodels/auth_viewmodel.dart';
import 'package:alive/presentation/viewmodels/home_viewmodel.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/stream_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/stream_repository_impl.dart';
import 'domain/usecases/get_streams_usecase.dart';
import 'domain/usecases/sign_in_with_google_usecase.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = AuthRepositoryImpl(AuthRemoteDataSource());
  final streamRepository = StreamRepositoryImpl(StreamRemoteDataSource());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(
            SignInWithGoogleUseCase(authRepository),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(
            GetStreamsUseCase(streamRepository),
          ),
        ),
      ],
      child: const AliveApp(),
    ),
  );
}
