using MixArt.Domain.Entities;

namespace MixArt.Application.Interfaces;

public interface IArtistRepository
{
    Task<ArtistProfile?> GetByIdAsync(Guid id, CancellationToken ct = default);
    Task<ArtistProfile?> GetByUserIdAsync(Guid userId, CancellationToken ct = default);
    Task<IReadOnlyList<ArtistProfile>> GetAllAsync(CancellationToken ct = default);
    Task AddAsync(ArtistProfile artist, CancellationToken ct = default);
}
