import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../contracts/presentation/bloc/contracts_bloc.dart';
import '../../../contracts/presentation/pages/contracts_received_page.dart';
import '../../../wallet/presentation/pages/wallet_page.dart';

class ArtistHomePage extends StatefulWidget {
  const ArtistHomePage({super.key});

  @override
  State<ArtistHomePage> createState() => _ArtistHomePageState();
}

class _ArtistHomePageState extends State<ArtistHomePage> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    // Recarrega os dados quando a página é exibida
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContractsBloc>().add(const ContractsLoadReceived());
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
      body: IndexedStack(
        index: _index,
        children: const [ContractsReceivedPage(), WalletPage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() => _index = i);
          // Recarrega quando muda de aba
          if (i == 0) {
            context.read<ContractsBloc>().add(const ContractsLoadReceived());
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.inbox_outlined),
            selectedIcon: Icon(Icons.inbox),
            label: 'Propostas',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: Icon(Icons.account_balance_wallet),
            label: 'Carteira',
          ),
        ],
      ),
    );
  }
}
