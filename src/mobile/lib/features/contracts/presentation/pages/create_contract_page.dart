import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixart_app/core/utils/currency_formatter.dart';
import 'package:mixart_app/core/utils/real_input_formatter.dart';
import 'package:mixart_app/features/artists/presentation/bloc/artists_bloc.dart';

import '../../../artists/domain/entities/artist.dart';
import '../../../../core/utils/date_formatter.dart';
import '../bloc/contracts_bloc.dart';
import '../../../home/presentation/pages/contractor_home_page.dart';

class CreateContractPage extends StatefulWidget {
  const CreateContractPage({super.key, required this.artist});

  final Artist artist;

  @override
  State<CreateContractPage> createState() => _CreateContractPageState();
}

class _CreateContractPageState extends State<CreateContractPage> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _eventDate;
  final _descriptionController = TextEditingController();
  final _durationController = TextEditingController(text: '4');
  final _valueController = TextEditingController();
  final _observationsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _eventDate = DateTime.now().add(const Duration(days: 7));
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _durationController.dispose();
    _valueController.dispose();
    _observationsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _eventDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _eventDate = picked);
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final duration = int.tryParse(_durationController.text) ?? 0;
      if (duration <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Duração e valor devem ser maiores que zero'),
          ),
        );
        return;
      }
      final value = _valueController.text.replaceAll('R\$', '').replaceAll('.', '').replaceAll(',', '.').trim();
      final valueParsed =
          double.tryParse(value) ?? 0;
      if (valueParsed <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Informe um valor válido')),
        );
        return;
      }
      context.read<ContractsBloc>().add(
        ContractCreate(
          artistId: widget.artist.id,
          eventDate: DateTime(
            _eventDate.year,
            _eventDate.month,
            _eventDate.day,
            12,
            0,
          ),
          eventDescription: _descriptionController.text.trim(),
          durationHours: duration,
          proposedValue: valueParsed,
          observations: _observationsController.text.trim().isEmpty
              ? null
              : _observationsController.text.trim(),
        ),
      );
    }
  }

  void _handlePop() {
        Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ContractorHomePage()),
    );
    // Recarrega a lista de artistas
    context.read<ArtistsBloc>().add(const ArtistsLoadRequested());
  }

  final formatter = CurrencyTextInputFormatter.currency(
    locale: 'pt_BR',
    symbol: 'R\$ ',
    decimalDigits: 2,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contratar ${widget.artist.stageName}')),
      body: BlocConsumer<ContractsBloc, ContractsState>(
        listener: (context, state) {
          if (state is ContractCreateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Proposta enviada com sucesso!')),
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
          final loading = state is ContractsLoading;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Data do evento'),
                    subtitle: Text(DateFormatter.toBr(_eventDate)),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: _pickDate,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Descrição do evento',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Informe a descrição'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _durationController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Duração (horas)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      if (n == null || n <= 0) {
                        return 'Informe a duração em horas';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _valueController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [RealInputFormatter()],
                    decoration: const InputDecoration(
                      labelText: 'Valor proposto (R\$)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Informe o valor';

                      final cleaned = v
                          .replaceAll('R\$', '')
                          .replaceAll('.', '')
                          .replaceAll(',', '.')
                          .trim();

                      final value = double.tryParse(cleaned);

                      if (value == null || value <= 0) {
                        return 'Informe o valor';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _observationsController,
                    decoration: const InputDecoration(
                      labelText: 'Observações (opcional)',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: loading ? null : _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: loading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Enviar proposta'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
