using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using MixArt.Application.DTOs.Auth;
using MixArt.Application.Interfaces;
using MixArt.Domain.Entities;
using MixArt.Domain.Enums;

namespace MixArt.Application.Services;

public class AuthService : IAuthService
{
    private readonly IUserRepository _userRepository;
    private readonly IArtistRepository _artistRepository;
    private readonly IWalletRepository _walletRepository;
    private readonly JwtSettings _jwtSettings;

    public AuthService(
        IUserRepository userRepository,
        IArtistRepository artistRepository,
        IWalletRepository walletRepository,
        IOptions<JwtSettings> jwtSettings)
    {
        _userRepository = userRepository;
        _artistRepository = artistRepository;
        _walletRepository = walletRepository;
        _jwtSettings = jwtSettings.Value;
    }

    public async Task<LoginResponse> RegisterAsync(RegisterRequest request, CancellationToken ct = default)
    {
        if (await _userRepository.GetByEmailAsync(request.Email, ct) != null)
            throw new InvalidOperationException("Email já cadastrado.");

        var user = new User
        {
            Id = Guid.NewGuid(),
            Name = request.Name,
            Email = request.Email.ToLowerInvariant(),
            PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.Password),
            Role = request.Role
        };

        await _userRepository.AddAsync(user, ct);

        if (request.Role == UserRole.ARTIST)
        {
            var artist = new ArtistProfile
            {
                Id = Guid.NewGuid(),
                UserId = user.Id,
                StageName = request.StageName ?? request.Name,
                Description = request.Description ?? string.Empty
            };
            await _artistRepository.AddAsync(artist, ct);

            var wallet = new Wallet
            {
                Id = Guid.NewGuid(),
                ArtistId = artist.Id,
                Balance = 0
            };
            await _walletRepository.AddAsync(wallet, ct);
        }

        var token = GenerateJwt(user);
        return new LoginResponse(token, user.Name, user.Email, user.Role.ToString(), user.Id);
    }

    public async Task<LoginResponse?> LoginAsync(LoginRequest request, CancellationToken ct = default)
    {
        var user = await _userRepository.GetByEmailAsync(request.Email.ToLowerInvariant(), ct);
        if (user == null)
            return null;

        if (!BCrypt.Net.BCrypt.Verify(request.Password, user.PasswordHash))
            return null;

        var token = GenerateJwt(user);
        return new LoginResponse(token, user.Name, user.Email, user.Role.ToString(), user.Id);
    }

    private string GenerateJwt(User user)
    {
        var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_jwtSettings.Secret));
        var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);

        var claims = new[]
        {
            new Claim(ClaimTypes.NameIdentifier, user.Id.ToString()),
            new Claim(ClaimTypes.Email, user.Email),
            new Claim(ClaimTypes.Name, user.Name),
            new Claim(ClaimTypes.Role, user.Role.ToString())
        };

        var token = new JwtSecurityToken(
            issuer: _jwtSettings.Issuer,
            audience: _jwtSettings.Audience,
            claims: claims,
            expires: DateTime.UtcNow.AddHours(_jwtSettings.ExpirationHours),
            signingCredentials: creds
        );

        return new JwtSecurityTokenHandler().WriteToken(token);
    }
}
