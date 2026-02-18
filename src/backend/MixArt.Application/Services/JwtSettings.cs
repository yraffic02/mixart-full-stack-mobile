namespace MixArt.Application.Services;

public class JwtSettings
{
    public const string SectionName = "Jwt";
    public string Secret { get; set; } = string.Empty;
    public string Issuer { get; set; } = "MixArt";
    public string Audience { get; set; } = "MixArt";
    public int ExpirationHours { get; set; } = 24;
}
