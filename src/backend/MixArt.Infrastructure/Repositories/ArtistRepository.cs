using MixArt.Application.Interfaces;
using MixArt.Domain.Entities;
using MixArt.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace MixArt.Infrastructure.Repositories;

public class ArtistRepository : IArtistRepository
{
    private readonly AppDbContext _db;

    public ArtistRepository(AppDbContext db) => _db = db;

    public async Task<ArtistProfile?> GetByIdAsync(Guid id, CancellationToken ct = default) =>
        await _db.ArtistProfiles.FindAsync(new object[] { id }, ct);

    public async Task<ArtistProfile?> GetByUserIdAsync(Guid userId, CancellationToken ct = default) =>
        await _db.ArtistProfiles.FirstOrDefaultAsync(a => a.UserId == userId, ct);

    public async Task<IReadOnlyList<ArtistProfile>> GetAllAsync(CancellationToken ct = default) =>
        await _db.ArtistProfiles.ToListAsync(ct);

    public async Task AddAsync(ArtistProfile artist, CancellationToken ct = default)
    {
        await _db.ArtistProfiles.AddAsync(artist, ct);
        await _db.SaveChangesAsync(ct);
    }
}
