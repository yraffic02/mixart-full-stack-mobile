using MixArt.Application.DTOs.Artists;
using MixArt.Application.Interfaces;

namespace MixArt.Application.Services;

public class ArtistService : IArtistService
{
    private readonly IArtistRepository _artistRepository;

    public ArtistService(IArtistRepository artistRepository)
    {
        _artistRepository = artistRepository;
    }

    public async Task<IReadOnlyList<ArtistDto>> GetAllAsync(CancellationToken ct = default)
    {
        var artists = await _artistRepository.GetAllAsync(ct);
        return artists.Select(a => new ArtistDto(a.Id, a.StageName, a.Description)).ToList();
    }

    public async Task<ArtistDto?> GetByIdAsync(Guid id, CancellationToken ct = default)
    {
        var artist = await _artistRepository.GetByIdAsync(id, ct);
        return artist == null ? null : new ArtistDto(artist.Id, artist.StageName, artist.Description);
    }
}
