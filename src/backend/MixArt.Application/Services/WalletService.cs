using MixArt.Application.DTOs.Wallet;
using MixArt.Application.Interfaces;

namespace MixArt.Application.Services;

public class WalletService : IWalletService
{
    private readonly IWalletRepository _walletRepository;
    private readonly IArtistRepository _artistRepository;

    public WalletService(IWalletRepository walletRepository, IArtistRepository artistRepository)
    {
        _walletRepository = walletRepository;
        _artistRepository = artistRepository;
    }

    public async Task<WalletDto?> GetByArtistIdAsync(Guid artistId, CancellationToken ct = default)
    {
        var wallet = await _walletRepository.GetByArtistIdAsync(artistId, ct);
        return wallet == null ? null : new WalletDto(wallet.Id, wallet.Balance);
    }

    public async Task<IReadOnlyList<WalletTransactionDto>> GetTransactionsAsync(Guid artistId, CancellationToken ct = default)
    {
        var wallet = await _walletRepository.GetByArtistIdAsync(artistId, ct);
        if (wallet == null) return Array.Empty<WalletTransactionDto>();

        var transactions = await _walletRepository.GetTransactionsAsync(wallet.Id, ct);
        return transactions.Select(t => new WalletTransactionDto(
            t.Id,
            t.Amount,
            t.CreatedAt,
            t.ContractRequestId
        )).ToList();
    }
}
