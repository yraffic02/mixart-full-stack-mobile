namespace MixArt.Application.DTOs.Wallet;

public record WalletTransactionDto(
    Guid Id,
    decimal Amount,
    DateTime CreatedAt,
    Guid ContractRequestId
);
