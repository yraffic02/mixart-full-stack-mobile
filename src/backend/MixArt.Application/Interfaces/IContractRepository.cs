using MixArt.Domain.Entities;

namespace MixArt.Application.Interfaces;

public interface IContractRepository
{
    Task<ContractRequest?> GetByIdAsync(Guid id, CancellationToken ct = default);
    Task<ContractRequest?> GetByIdWithDetailsAsync(Guid id, CancellationToken ct = default);
    Task<IReadOnlyList<ContractRequest>> GetReceivedByArtistAsync(Guid artistId, CancellationToken ct = default);
    Task AddAsync(ContractRequest contract, CancellationToken ct = default);
    Task UpdateAsync(ContractRequest contract, CancellationToken ct = default);
}
