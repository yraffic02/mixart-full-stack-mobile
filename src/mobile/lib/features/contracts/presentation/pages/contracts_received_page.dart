import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/contract.dart';
import '../bloc/contracts_bloc.dart';
import 'contract_detail_page.dart';

class ContractsReceivedPage extends StatefulWidget {
  const ContractsReceivedPage({super.key});

  @override
  State<ContractsReceivedPage> createState() => _ContractsReceivedPageState();
}

class _ContractsReceivedPageState extends State<ContractsReceivedPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContractsBloc, ContractsState>(
      builder: (context, state) {
        if (state is ContractsLoading) {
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
                  onPressed: () => context.read<ContractsBloc>().add(
                    const ContractsLoadReceived(),
                  ),
                  child: const Text('Tentar novamente'),
                ),
              ],
            ),
          );
        }
        if (state is ContractsReceivedLoaded) {
          final list = state.contracts;
          if (list.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inbox_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nenhuma proposta recebida',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => context.read<ContractsBloc>().add(
              const ContractsLoadReceived(),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final c = list[i];
                return _ContractCard(
                  contract: c,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<ContractsBloc>(),
                        child: ContractDetailPage(contractId: c.id),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _ContractCard extends StatelessWidget {
  const _ContractCard({required this.contract, required this.onTap});

  final ContractListItem contract;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    String statusText = '';
    switch (contract.status) {
      case 'PENDING':
        statusText = 'Pendente';
        break;
      case 'ACCEPTED':
        statusText = 'Aceita';
        break;
      case 'REJECTED':
        statusText = 'Recusada';
        break;
    }
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(contract.contractorName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(DateFormatter.toBr(contract.eventDate)),
            Text(DateFormatter.currency(contract.proposedValue)),
            Chip(
              label: Text(statusText),
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
