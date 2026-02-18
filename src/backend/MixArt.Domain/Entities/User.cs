using MixArt.Domain.Enums;

namespace MixArt.Domain.Entities;

public class User
{
    public Guid Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public string PasswordHash { get; set; } = string.Empty;
    public UserRole Role { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public ArtistProfile? ArtistProfile { get; set; }
    public ICollection<ContractRequest> ContractsAsContractor { get; set; } = new List<ContractRequest>();
}
