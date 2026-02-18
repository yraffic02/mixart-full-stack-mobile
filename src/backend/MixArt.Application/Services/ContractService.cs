using MixArt.Application.DTOs.Contracts;
using MixArt.Application.Interfaces;
using MixArt.Domain.Enums;

namespace MixArt.Application.Services;

public class ContractService : IContractService
{
    private readonly IContractRepository _contractRepository;
    private readonly IArtistRepository _artistRepository;
    private readonly IWalletRepository _walletRepository;
    private readonly IWalletTransactionRepository _walletTransactionRepository;

    public ContractService(
        IContractRepository contractRepository,
        IArtistRepository artistRepository,
        IWalletRepository walletRepository,
        IWalletTransactionRepository walletTransactionRepository)
    {
        _contractRepository = contractRepository;
        _artistRepository = artistRepository;
        _walletRepository = walletRepository;
        _walletTransactionRepository = walletTransactionRepository;
    }

    public async Task<ContractDto> CreateAsync(Guid contractorId, CreateContractRequest request, CancellationToken ct = default)
    {
        var artist = await _artistRepository.GetByIdAsync(request.ArtistId, ct)
            ?? throw new InvalidOperationException("Artista não encontrado.");

        var contract = new Domain.Entities.ContractRequest
        {
            Id = Guid.NewGuid(),
            ContractorId = contractorId,
            ArtistId = request.ArtistId,
            EventDate = ToUtc(request.EventDate),
            EventDescription = request.EventDescription,
            DurationHours = request.DurationHours,
            ProposedValue = request.ProposedValue,
            Observations = request.Observations,
            Status = ContractStatus.PENDING
        };

        await _contractRepository.AddAsync(contract, ct);

        var created = await _contractRepository.GetByIdWithDetailsAsync(contract.Id, ct)
            ?? throw new InvalidOperationException("Contrato não encontrado após criação.");

        return MapToDto(created);
    }

    public async Task<IReadOnlyList<ContractListItemDto>> GetReceivedByArtistAsync(Guid artistId, CancellationToken ct = default)
    {
        var contracts = await _contractRepository.GetReceivedByArtistAsync(artistId, ct);
        return contracts.Select(c => new ContractListItemDto(
            c.Id,
            c.Contractor.Name,
            c.EventDate,
            c.ProposedValue,
            c.Status.ToString()
        )).ToList();
    }

    public async Task<ContractDto?> GetByIdAsync(Guid id, Guid userId, CancellationToken ct = default)
    {
        var contract = await _contractRepository.GetByIdWithDetailsAsync(id, ct);
        if (contract == null) return null;

        var artistUser = contract.Artist.User;
        if (contract.ContractorId != userId && artistUser.Id != userId)
            return null;

        return MapToDto(contract);
    }

    public async Task<bool> AcceptAsync(Guid id, Guid artistId, CancellationToken ct = default)
    {
        var contract = await _contractRepository.GetByIdWithDetailsAsync(id, ct);
        // artistId é o ArtistProfile.Id (enviado pelo controller)
        if (contract == null || contract.ArtistId != artistId || contract.Status != ContractStatus.PENDING)
            return false;

        contract.Status = ContractStatus.ACCEPTED;
        contract.UpdatedAt = DateTime.UtcNow;
        await _contractRepository.UpdateAsync(contract, ct);

        var wallet = await _walletRepository.GetByArtistIdAsync(contract.ArtistId, ct);
        if (wallet != null)
        {
            wallet.Balance += contract.ProposedValue;
            await _walletRepository.UpdateAsync(wallet, ct);

            var transaction = new Domain.Entities.WalletTransaction
            {
                Id = Guid.NewGuid(),
                WalletId = wallet.Id,
                ContractRequestId = contract.Id,
                Amount = contract.ProposedValue
            };
            await _walletTransactionRepository.AddAsync(transaction, ct);
        }

        return true;
    }

    public async Task<bool> RejectAsync(Guid id, Guid artistId, CancellationToken ct = default)
    {
        var contract = await _contractRepository.GetByIdAsync(id, ct);
        if (contract == null || contract.ArtistId != artistId || contract.Status != ContractStatus.PENDING)
            return false;

        contract.Status = ContractStatus.REJECTED;
        contract.UpdatedAt = DateTime.UtcNow;
        await _contractRepository.UpdateAsync(contract, ct);
        return true;
    }

    private static DateTime ToUtc(DateTime value) =>
        value.Kind == DateTimeKind.Utc ? value : DateTime.SpecifyKind(value, DateTimeKind.Utc);

    private static ContractDto MapToDto(Domain.Entities.ContractRequest c) => new(
        c.Id,
        c.Contractor.Name,
        c.Artist.StageName,
        c.EventDate,
        c.EventDescription,
        c.DurationHours,
        c.ProposedValue,
        c.Observations,
        c.Status.ToString(),
        c.CreatedAt
    );
}
