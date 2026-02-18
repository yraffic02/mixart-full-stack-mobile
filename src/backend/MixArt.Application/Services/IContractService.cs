using MixArt.Application.DTOs.Contracts;

namespace MixArt.Application.Services;

public interface IContractService
{
    Task<ContractDto> CreateAsync(Guid contractorId, CreateContractRequest request, CancellationToken ct = default);
    Task<IReadOnlyList<ContractListItemDto>> GetReceivedByArtistAsync(Guid artistId, CancellationToken ct = default);
    Task<ContractDto?> GetByIdAsync(Guid id, Guid userId, CancellationToken ct = default);
    Task<bool> AcceptAsync(Guid id, Guid artistId, CancellationToken ct = default);
    Task<bool> RejectAsync(Guid id, Guid artistId, CancellationToken ct = default);
}
