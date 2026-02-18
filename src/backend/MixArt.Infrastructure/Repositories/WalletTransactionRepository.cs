using MixArt.Application.Interfaces;
using MixArt.Domain.Entities;
using MixArt.Infrastructure.Data;

namespace MixArt.Infrastructure.Repositories;

public class WalletTransactionRepository : IWalletTransactionRepository
{
    private readonly AppDbContext _db;

    public WalletTransactionRepository(AppDbContext db) => _db = db;

    public async Task AddAsync(WalletTransaction transaction, CancellationToken ct = default)
    {
        await _db.WalletTransactions.AddAsync(transaction, ct);
        await _db.SaveChangesAsync(ct);
    }
}
