namespace MixArt.Application.DTOs.Contracts;

public record ContractDto(
    Guid Id,
    string ContractorName,
    string ArtistName,
    DateTime EventDate,
    string EventDescription,
    int DurationHours,
    decimal ProposedValue,
    string? Observations,
    string Status,
    DateTime CreatedAt
);
