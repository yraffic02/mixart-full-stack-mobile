namespace MixArt.Application.DTOs.Contracts;

public record CreateContractRequest(
    Guid ArtistId,
    DateTime EventDate,
    string EventDescription,
    int DurationHours,
    decimal ProposedValue,
    string? Observations = null
);
