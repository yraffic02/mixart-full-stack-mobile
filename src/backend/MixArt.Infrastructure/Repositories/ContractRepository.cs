using MixArt.Application.Interfaces;
using MixArt.Domain.Entities;
using MixArt.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace MixArt.Infrastructure.Repositories;

public class ContractRepository : IContractRepository
{
    private readonly AppDbContext _db;

    public ContractRepository(AppDbContext db) => _db = db;

    public async Task<ContractRequest?> GetByIdAsync(Guid id, CancellationToken ct = default) =>
        await _db.ContractRequests.FindAsync(new object[] { id }, ct);

    public async Task<ContractRequest?> GetByIdWithDetailsAsync(Guid id, CancellationToken ct = default) =>
        await _db.ContractRequests
            .Include(c => c.Contractor)
            .Include(c => c.Artist)
                .ThenInclude(a => a.User)
            .FirstOrDefaultAsync(c => c.Id == id, ct);

    public async Task<IReadOnlyList<ContractRequest>> GetReceivedByArtistAsync(Guid artistId, CancellationToken ct = default) =>
        await _db.ContractRequests
            .Include(c => c.Contractor)
            .Where(c => c.ArtistId == artistId)
            .OrderByDescending(c => c.CreatedAt)
            .ToListAsync(ct);

    public async Task AddAsync(ContractRequest contract, CancellationToken ct = default)
    {
        await _db.ContractRequests.AddAsync(contract, ct);
        await _db.SaveChangesAsync(ct);
    }

    public async Task UpdateAsync(ContractRequest contract, CancellationToken ct = default)
    {
        _db.ContractRequests.Update(contract);
        await _db.SaveChangesAsync(ct);
    }
}
