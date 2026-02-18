using MixArt.Application.DTOs.Wallet;

namespace MixArt.Application.Services;

public interface IWalletService
{
    Task<WalletDto?> GetByArtistIdAsync(Guid artistId, CancellationToken ct = default);
    Task<IReadOnlyList<WalletTransactionDto>> GetTransactionsAsync(Guid artistId, CancellationToken ct = default);
}
