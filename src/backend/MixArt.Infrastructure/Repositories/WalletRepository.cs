using MixArt.Application.Interfaces;
using MixArt.Domain.Entities;
using MixArt.Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace MixArt.Infrastructure.Repositories;

public class WalletRepository : IWalletRepository
{
    private readonly AppDbContext _db;

    public WalletRepository(AppDbContext db) => _db = db;

    public async Task<Wallet?> GetByIdAsync(Guid id, CancellationToken ct = default) =>
        await _db.Wallets.FindAsync(new object[] { id }, ct);

    public async Task<Wallet?> GetByArtistIdAsync(Guid artistId, CancellationToken ct = default) =>
        await _db.Wallets.FirstOrDefaultAsync(w => w.ArtistId == artistId, ct);

    public async Task AddAsync(Wallet wallet, CancellationToken ct = default)
    {
        await _db.Wallets.AddAsync(wallet, ct);
        await _db.SaveChangesAsync(ct);
    }

    public async Task UpdateAsync(Wallet wallet, CancellationToken ct = default)
    {
        _db.Wallets.Update(wallet);
        await _db.SaveChangesAsync(ct);
    }

    public async Task<IReadOnlyList<WalletTransaction>> GetTransactionsAsync(Guid walletId, CancellationToken ct = default) =>
        await _db.WalletTransactions
            .Where(t => t.WalletId == walletId)
            .OrderByDescending(t => t.CreatedAt)
            .ToListAsync(ct);
}
