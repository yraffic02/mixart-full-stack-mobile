namespace MixArt.Domain.Entities;

public class Wallet
{
    public Guid Id { get; set; }
    public Guid ArtistId { get; set; }
    public decimal Balance { get; set; } = 0;

    public ArtistProfile Artist { get; set; } = null!;
    public ICollection<WalletTransaction> Transactions { get; set; } = new List<WalletTransaction>();
}
