import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:quote_project/features/quotes/data/repository/quote_repository.dart';
import 'package:quote_project/features/quotes/homepage.dart';
import 'package:quote_project/features/daily_quote/bloc/daily_quote_bloc.dart';
import 'package:quote_project/features/quotes/qoute_bloc/quote_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/supase_client.dart';
import 'dark_mode_theme/cubit/theme_cubit.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/bloc/auth_state.dart';
import 'features/auth/data/repository/auth_repo.dart';
import 'features/auth/ui/auth_gate.dart';
import 'features/my_collection/bloc/collection_bloc.dart';
import 'features/my_collection/data/repository/collection_repo.dart';

final getIt = GetIt.asNewInstance();


Future<void> main()async {

  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.init();

  getIt.registerSingleton<SupabaseClient>(
    Supabase.instance.client,
  );
  getIt.registerLazySingleton<AuthRepository>(
        () => AuthRepository(getIt<SupabaseClient>()),
  );
  getIt.registerLazySingleton<QuoteRepository>(
        () => QuoteRepository(getIt()),
  );  getIt.registerLazySingleton<CollectionRepository>(
        () => CollectionRepository(   ),
  );
  getIt.registerSingleton<AuthBloc>(
    AuthBloc(getIt<AuthRepository>()),
  );



  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),

        BlocProvider(create: (_) => AuthBloc(getIt<AuthRepository>())),
        BlocProvider(create: (_) => QuoteBloc(getIt())),
        BlocProvider(create: (_) => CollectionBloc(getIt())),
        BlocProvider(create: (_) => DailyQuoteBloc()..add(LoadDailyQuote())),

      ],
      child: const MyApp(),
    ),
  );}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, bool>(
      builder: (context, isDark) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: isDark ? ThemeData.dark() : ThemeData.light(),
          home: BlocListener<AuthBloc, AuthenticationState>(
            listenWhen: (p, c) => p.isAuthenticated != c.isAuthenticated,
            listener: (context, state) {
              if (state.isAuthenticated) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => HomePage()),
                      (_) => false,
                );
              }
            },
            child: AuthView(),
          ),
        );
      },
    );
  }
}



