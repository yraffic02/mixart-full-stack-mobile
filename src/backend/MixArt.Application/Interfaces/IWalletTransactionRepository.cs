using MixArt.Domain.Entities;

namespace MixArt.Application.Interfaces;

public interface IWalletTransactionRepository
{
    Task AddAsync(WalletTransaction transaction, CancellationToken ct = default);
}
