using Microsoft.EntityFrameworkCore;
using MixArt.Domain.Entities;
using MixArt.Domain.Enums;
using MixArt.Infrastructure.Data;

namespace MixArt.API;

public static class DbSeeder
{
    public static async Task SeedAsync(AppDbContext db)
    {
        if (await db.Users.AnyAsync())
            return;

        var artistUser = new User
        {
            Id = Guid.NewGuid(),
            Name = "Artista Teste",
            Email = "artista@mixart.com",
            PasswordHash = BCrypt.Net.BCrypt.HashPassword("123456"),
            Role = UserRole.ARTIST,
            CreatedAt = DateTime.UtcNow
        };
        var contractorUser = new User
        {
            Id = Guid.NewGuid(),
            Name = "Contratante Teste",
            Email = "contratante@mixart.com",
            PasswordHash = BCrypt.Net.BCrypt.HashPassword("123456"),
            Role = UserRole.CONTRACTOR,
            CreatedAt = DateTime.UtcNow
        };

        db.Users.AddRange(artistUser, contractorUser);
        await db.SaveChangesAsync();

        var artistProfile = new ArtistProfile
        {
            Id = Guid.NewGuid(),
            UserId = artistUser.Id,
            StageName = "Dj Star",
            Description = "DJ profissional com 10 anos de experiência em festas e eventos."
        };
        db.ArtistProfiles.Add(artistProfile);
        await db.SaveChangesAsync();

        var wallet = new Wallet
        {
            Id = Guid.NewGuid(),
            ArtistId = artistProfile.Id,
            Balance = 0
        };
        db.Wallets.Add(wallet);
        await db.SaveChangesAsync();
    }
}
