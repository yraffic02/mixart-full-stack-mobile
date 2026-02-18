using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using MixArt.Application.DTOs.Auth;
using MixArt.Application.Services;

namespace MixArt.API.Controllers;

[ApiController]
[Route("auth")]
[AllowAnonymous]
public class AuthController : ControllerBase
{
    private readonly IAuthService _authService;

    public AuthController(IAuthService authService) => _authService = authService;

    /// <summary>Registrar novo usuário (ARTIST ou CONTRACTOR)</summary>
    [HttpPost("register")]
    public async Task<IActionResult> Register([FromBody] RegisterRequest request, CancellationToken ct)
    {
        try
        {
            var result = await _authService.RegisterAsync(request, ct);
            return Ok(result);
        }
        catch (InvalidOperationException ex) when (ex.Message.Contains("já cadastrado"))
        {
            return Conflict(new { message = ex.Message });
        }
    }

    /// <summary>Login - retorna JWT e dados do usuário</summary>
    [HttpPost("login")]
    public async Task<IActionResult> Login([FromBody] LoginRequest request, CancellationToken ct)
    {
        var result = await _authService.LoginAsync(request, ct);
        return result == null ? Unauthorized(new { message = "Email ou senha inválidos." }) : Ok(result);
    }
}
