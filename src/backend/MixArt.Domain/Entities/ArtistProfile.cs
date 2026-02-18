namespace MixArt.Domain.Entities;

public class ArtistProfile
{
    public Guid Id { get; set; }
    public Guid UserId { get; set; }
    public string StageName { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;

    public User User { get; set; } = null!;
    public Wallet? Wallet { get; set; }
    public ICollection<ContractRequest> ContractRequests { get; set; } = new List<ContractRequest>();
}
