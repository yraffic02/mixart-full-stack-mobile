using MixArt.Domain.Enums;

namespace MixArt.Application.DTOs.Auth;

public record RegisterRequest(
    string Name,
    string Email,
    string Password,
    UserRole Role,
    string? StageName = null,
    string? Description = null
);
