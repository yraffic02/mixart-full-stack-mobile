namespace MixArt.Application.DTOs.Contracts;

public record ContractListItemDto(
    Guid Id,
    string ContractorName,
    DateTime EventDate,
    decimal ProposedValue,
    string Status
);
