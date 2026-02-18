import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../artists/presentation/bloc/artists_bloc.dart';
import '../../../artists/presentation/pages/artists_list_page.dart';

class ContractorHomePage extends StatefulWidget {
  const ContractorHomePage({super.key});

  @override
  State<ContractorHomePage> createState() => _ContractorHomePageState();
}

class _ContractorHomePageState extends State<ContractorHomePage> {
  @override
  void initState() {
    super.initState();
    // Recarrega a lista quando a página é exibida
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ArtistsBloc>().add(const ArtistsLoadRequested());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MixArt'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(const AuthLogoutRequested());
            },
          ),
        ],
      ),
      body: const ArtistsListPage(),
    );
  }
}
