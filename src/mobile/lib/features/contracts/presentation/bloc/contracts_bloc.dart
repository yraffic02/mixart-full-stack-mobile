import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/contract.dart';
import '../../domain/repositories/contract_repository.dart';

part 'contracts_event.dart';
part 'contracts_state.dart';

class ContractsBloc extends Bloc<ContractsEvent, ContractsState> {
  ContractsBloc(this._repository) : super(const ContractsInitial()) {
    on<ContractsLoadReceived>(_onLoadReceived);
    on<ContractLoadById>(_onLoadById);
    on<ContractCreate>(_onCreate);
    on<ContractAccept>(_onAccept);
    on<ContractReject>(_onReject);
  }

  final ContractRepository _repository;

  Future<void> _onLoadReceived(
    ContractsLoadReceived event,
    Emitter<ContractsState> emit,
  ) async {
    emit(const ContractsLoading());
    try {
      final list = await _repository.getReceivedContracts();
      emit(ContractsReceivedLoaded(list));
    } catch (e) {
      emit(ContractsError(e.toString()));
    }
  }

  Future<void> _onLoadById(
    ContractLoadById event,
    Emitter<ContractsState> emit,
  ) async {
    emit(const ContractsLoading());
    try {
      final contract = await _repository.getContractById(event.id);
      emit(contract != null
          ? ContractDetailLoaded(contract)
          : const ContractsError('Contrato não encontrado'));
    } catch (e) {
      emit(ContractsError(e.toString()));
    }
  }

  Future<void> _onCreate(
    ContractCreate event,
    Emitter<ContractsState> emit,
  ) async {
    emit(const ContractsLoading());
    try {
      await _repository.createContract(
        artistId: event.artistId,
        eventDate: event.eventDate,
        eventDescription: event.eventDescription,
        durationHours: event.durationHours,
        proposedValue: event.proposedValue,
        observations: event.observations,
      );
      emit(const ContractCreateSuccess());
    } catch (e) {
      emit(ContractsError(e.toString()));
    }
  }

  Future<void> _onAccept(
    ContractAccept event,
    Emitter<ContractsState> emit,
  ) async {
    emit(const ContractsLoading());
    try {
      await _repository.acceptContract(event.id);
      emit(const ContractActionSuccess());
    } catch (e) {
      emit(ContractsError(e.toString()));
    }
  }

  Future<void> _onReject(
    ContractReject event,
    Emitter<ContractsState> emit,
  ) async {
    emit(const ContractsLoading());
    try {
      await _repository.rejectContract(event.id);
      emit(const ContractActionSuccess());
    } catch (e) {
      emit(ContractsError(e.toString()));
    }
  }
}
