using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using MixArt.Application.Interfaces;
using MixArt.Application.Services;

namespace MixArt.API.Controllers;

[ApiController]
[Route("wallet")]
[Authorize(Roles = "ARTIST")]
public class WalletController : ControllerBase
{
    private readonly IWalletService _walletService;
    private readonly IArtistRepository _artistRepository;

    public WalletController(IWalletService walletService, IArtistRepository artistRepository)
    {
        _walletService = walletService;
        _artistRepository = artistRepository;
    }

    private Guid UserId => Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier) ?? Guid.Empty.ToString());

    /// <summary>Carteira do artista - saldo total</summary>
    [HttpGet]
    public async Task<IActionResult> Get(CancellationToken ct)
    {
        var artist = await _artistRepository.GetByUserIdAsync(UserId, ct);
        if (artist == null) return NotFound(new { message = "Perfil de artista não encontrado." });
        var wallet = await _walletService.GetByArtistIdAsync(artist.Id, ct);
        return wallet == null ? NotFound() : Ok(wallet);
    }

    /// <summary>Histórico de transações</summary>
    [HttpGet("transactions")]
    public async Task<IActionResult> GetTransactions(CancellationToken ct)
    {
        var artist = await _artistRepository.GetByUserIdAsync(UserId, ct);
        if (artist == null) return NotFound(new { message = "Perfil de artista não encontrado." });
        var list = await _walletService.GetTransactionsAsync(artist.Id, ct);
        return Ok(list);
    }
}
