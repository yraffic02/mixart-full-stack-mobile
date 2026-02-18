import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/artists/presentation/bloc/artists_bloc.dart';
import 'features/contracts/presentation/bloc/contracts_bloc.dart';
import 'features/home/presentation/pages/artist_home_page.dart';
import 'features/home/presentation/pages/contractor_home_page.dart';
import 'features/wallet/presentation/bloc/wallet_bloc.dart';

class MixArtApp extends StatelessWidget {
  const MixArtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>()..add(const AuthCheckRequested()),
        ),
        BlocProvider(create: (_) => sl<ArtistsBloc>()),
        BlocProvider(create: (_) => sl<ContractsBloc>()),
        BlocProvider(create: (_) => sl<WalletBloc>()),
      ],
      child: MaterialApp(
        title: 'MixArt',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.dark(
            primary: const Color(0xFFD4AF37),
            onPrimary: const Color(0xFF0D0D0D),
            secondary: const Color(0xFF00D9FF),
            onSecondary: const Color(0xFF0D0D0D),
            tertiary: const Color(0xFF10B981),
            surface: const Color(0xFF1A1A1A),
            onSurface: const Color(0xFFF5F5F5),
            surfaceContainerHighest: const Color(0xFF252525),
            error: const Color(0xFFE74C3C),
            onError: Colors.white,
            background: const Color(0xFF0D0D0D),
            onBackground: const Color(0xFFF5F5F5),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF0D0D0D),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0D0D0D),
            foregroundColor: Color(0xFFD4AF37),
            elevation: 0,
            centerTitle: true,
          ),
          cardTheme: CardThemeData(
            color: const Color(0xFF1A1A1A),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          useMaterial3: true,
        ),
        home: BlocListener<AuthBloc, AuthState>(
          listenWhen: (prev, curr) => curr is AuthError || curr is AuthUnauthenticated,
          listener: (context, state) {
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
            if (state is AuthUnauthenticated) {
              Navigator.of(context).popUntil((route) => route.isFirst);
            }
          },
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthLoading || state is AuthInitial) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
              if (state is AuthAuthenticated) {
                if (state.user.isContractor) {
                  return const ContractorHomePage();
                }
                return const ArtistHomePage();
              }
              if (state is AuthUnauthenticated) {
                return const LoginPage();
              }
              return const LoginPage();
            },
          ),
        ),
      ),
    );
  }
}
