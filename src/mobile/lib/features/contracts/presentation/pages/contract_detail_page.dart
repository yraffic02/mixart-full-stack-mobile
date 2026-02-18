import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/contract.dart';
import '../bloc/contracts_bloc.dart';
import '../../../home/presentation/pages/artist_home_page.dart';

class ContractDetailPage extends StatefulWidget {
  const ContractDetailPage({super.key, required this.contractId});

  final String contractId;

  @override
  State<ContractDetailPage> createState() => _ContractDetailPageState();
}

class _ContractDetailPageState extends State<ContractDetailPage> {
  Contract? _contract;

  @override
  void initState() {
    super.initState();
    context.read<ContractsBloc>().add(ContractLoadById(widget.contractId));
  }

  void _handlePop() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ArtistHomePage()),
    );
    // Recarrega as propostas recebidas
    context.read<ContractsBloc>().add(const ContractsLoadReceived());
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
        appBar: AppBar(title: const Text('Detalhe da proposta')),
        body: BlocConsumer<ContractsBloc, ContractsState>(
          listener: (context, state) {
            if (state is ContractDetailLoaded) _contract = state.contract;
            if (state is ContractActionSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Ação realizada com sucesso!')),
              );
              _handlePop();
            }
            if (state is ContractsError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is ContractsLoading ||
                _contract == null && state is! ContractsError) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ContractsError) {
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
            final c = _contract!;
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
                          _InfoRow(
                            label: 'Contratante',
                            value: c.contractorName,
                          ),
                          _InfoRow(label: 'Artista', value: c.artistName),
                          _InfoRow(
                            label: 'Data',
                            value: DateFormatter.toBr(c.eventDate),
                          ),
                          _InfoRow(
                            label: 'Duração',
                            value: '${c.durationHours} horas',
                          ),
                          _InfoRow(
                            label: 'Valor',
                            value: DateFormatter.currency(c.proposedValue),
                          ),
                          _InfoRow(label: 'Status', value: c.status),
                          const SizedBox(height: 16),
                          Text(
                            'Descrição',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(c.eventDescription),
                          if (c.observations != null &&
                              c.observations!.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Text(
                              'Observações',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(c.observations!),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (c.isPending) ...[
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.tonal(
                            onPressed: () {
                              context.read<ContractsBloc>().add(
                                ContractReject(c.id),
                              );
                            },
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.errorContainer,
                            ),
                            child: const Text('Recusar'),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              context.read<ContractsBloc>().add(
                                ContractAccept(c.id),
                              );
                            },
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text('Aceitar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
