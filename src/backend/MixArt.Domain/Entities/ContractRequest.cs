using MixArt.Domain.Enums;

namespace MixArt.Domain.Entities;

public class ContractRequest
{
    public Guid Id { get; set; }
    public Guid ContractorId { get; set; }
    public Guid ArtistId { get; set; }
    public DateTime EventDate { get; set; }
    public string EventDescription { get; set; } = string.Empty;
    public int DurationHours { get; set; }
    public decimal ProposedValue { get; set; }
    public string? Observations { get; set; }
    public ContractStatus Status { get; set; } = ContractStatus.PENDING;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime? UpdatedAt { get; set; }

    public User Contractor { get; set; } = null!;
    public ArtistProfile Artist { get; set; } = null!;
    public WalletTransaction? WalletTransaction { get; set; }
}
