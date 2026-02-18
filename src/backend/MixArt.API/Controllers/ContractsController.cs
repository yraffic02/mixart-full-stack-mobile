using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using MixArt.Application.DTOs.Contracts;
using MixArt.Application.Interfaces;
using MixArt.Application.Services;

namespace MixArt.API.Controllers;

[ApiController]
[Route("contracts")]
[Authorize]
public class ContractsController : ControllerBase
{
    private readonly IContractService _contractService;
    private readonly IArtistRepository _artistRepository;

    public ContractsController(IContractService contractService, IArtistRepository artistRepository)
    {
        _contractService = contractService;
        _artistRepository = artistRepository;
    }

    private Guid UserId => Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier) ?? Guid.Empty.ToString());

    /// <summary>Criar proposta (apenas CONTRACTOR)</summary>
    [HttpPost]
    [Authorize(Roles = "CONTRACTOR")]
    public async Task<IActionResult> Create([FromBody] CreateContractRequest request, CancellationToken ct)
    {
        try
        {
            var contract = await _contractService.CreateAsync(UserId, request, ct);
            return CreatedAtAction(nameof(GetById), new { id = contract.Id }, contract);
        }
        catch (InvalidOperationException ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>Listar propostas recebidas (apenas ARTIST)</summary>
    [HttpGet("received")]
    [Authorize(Roles = "ARTIST")]
    public async Task<IActionResult> GetReceived(CancellationToken ct)
    {
        var artist = await _artistRepository.GetByUserIdAsync(UserId, ct);
        if (artist == null) return NotFound(new { message = "Perfil de artista não encontrado." });
        var list = await _contractService.GetReceivedByArtistAsync(artist.Id, ct);
        return Ok(list);
    }

    /// <summary>Detalhes do contrato por ID</summary>
    [HttpGet("{id:guid}")]
    public async Task<IActionResult> GetById(Guid id, CancellationToken ct)
    {
        var contract = await _contractService.GetByIdAsync(id, UserId, ct);
        return contract == null ? NotFound() : Ok(contract);
    }

    /// <summary>Aceitar proposta (apenas ARTIST)</summary>
    [HttpPut("{id:guid}/accept")]
    [Authorize(Roles = "ARTIST")]
    public async Task<IActionResult> Accept(Guid id, CancellationToken ct)
    {
        var artist = await _artistRepository.GetByUserIdAsync(UserId, ct);
        if (artist == null) return NotFound(new { message = "Perfil de artista não encontrado." });
        var ok = await _contractService.AcceptAsync(id, artist.Id, ct);
        return ok ? Ok(new { message = "Proposta aceita com sucesso." }) : BadRequest(new { message = "Não foi possível aceitar a proposta." });
    }

    /// <summary>Recusar proposta (apenas ARTIST)</summary>
    [HttpPut("{id:guid}/reject")]
    [Authorize(Roles = "ARTIST")]
    public async Task<IActionResult> Reject(Guid id, CancellationToken ct)
    {
        var artist = await _artistRepository.GetByUserIdAsync(UserId, ct);
        if (artist == null) return NotFound(new { message = "Perfil de artista não encontrado." });
        var ok = await _contractService.RejectAsync(id, artist.Id, ct);
        return ok ? Ok(new { message = "Proposta recusada." }) : BadRequest(new { message = "Não foi possível recusar a proposta." });
    }
}
