using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using MixArt.Application.Services;

namespace MixArt.API.Controllers;

[ApiController]
[Route("artists")]
[Authorize]
public class ArtistsController : ControllerBase
{
    private readonly IArtistService _artistService;

    public ArtistsController(IArtistService artistService) => _artistService = artistService;

    /// <summary>Listar todos os artistas</summary>
    [HttpGet]
    public async Task<IActionResult> GetAll(CancellationToken ct)
    {
        var artists = await _artistService.GetAllAsync(ct);
        return Ok(artists);
    }

    /// <summary>Detalhes do artista por ID</summary>
    [HttpGet("{id:guid}")]
    public async Task<IActionResult> GetById(Guid id, CancellationToken ct)
    {
        var artist = await _artistService.GetByIdAsync(id, ct);
        return artist == null ? NotFound() : Ok(artist);
    }
}
