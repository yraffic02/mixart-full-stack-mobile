using MixArt.Application.DTOs.Artists;

namespace MixArt.Application.Services;

public interface IArtistService
{
    Task<IReadOnlyList<ArtistDto>> GetAllAsync(CancellationToken ct = default);
    Task<ArtistDto?> GetByIdAsync(Guid id, CancellationToken ct = default);
}
