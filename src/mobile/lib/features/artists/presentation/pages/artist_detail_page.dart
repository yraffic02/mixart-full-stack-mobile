import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/artist.dart';
import '../bloc/artists_bloc.dart';
import '../../../contracts/presentation/pages/create_contract_page.dart';
import '../../../home/presentation/pages/contractor_home_page.dart';

class ArtistDetailPage extends StatefulWidget {
  const ArtistDetailPage({super.key, required this.artistId});

  final String artistId;

  @override
  State<ArtistDetailPage> createState() => _ArtistDetailPageState();
}

class _ArtistDetailPageState extends State<ArtistDetailPage> {
  Artist? _artist;

  @override
  void initState() {
    super.initState();
    context.read<ArtistsBloc>().add(ArtistLoadByIdRequested(widget.artistId));
  }

  void _handlePop() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ContractorHomePage()),
    );
    // Recarrega a lista de artistas
    context.read<ArtistsBloc>().add(const ArtistsLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handlePop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Perfil do Artista')),
        body: BlocConsumer<ArtistsBloc, ArtistsState>(
          listener: (context, state) {
            if (state is ArtistDetailLoaded) _artist = state.artist;
          },
          builder: (context, state) {
            if (state is ArtistsLoading ||
                _artist == null && state is! ArtistsError) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ArtistsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Voltar'),
                    ),
                  ],
                ),
              );
            }
            final artist = _artist!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            artist.stageName,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            artist.description.isEmpty
                                ? 'Sem descrição'
                                : artist.description,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CreateContractPage(artist: artist),
                      ),
                    ),
                    icon: const Icon(Icons.handshake),
                    label: const Text('Contratar'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
