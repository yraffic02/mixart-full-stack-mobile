using Microsoft.EntityFrameworkCore;
using MixArt.Domain.Entities;

namespace MixArt.Infrastructure.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public DbSet<User> Users => Set<User>();
    public DbSet<ArtistProfile> ArtistProfiles => Set<ArtistProfile>();
    public DbSet<ContractRequest> ContractRequests => Set<ContractRequest>();
    public DbSet<Wallet> Wallets => Set<Wallet>();
    public DbSet<WalletTransaction> WalletTransactions => Set<WalletTransaction>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<User>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasIndex(x => x.Email).IsUnique();
            e.Property(x => x.Email).HasMaxLength(256);
            e.Property(x => x.Name).HasMaxLength(200);
        });

        modelBuilder.Entity<ArtistProfile>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.User).WithOne(x => x.ArtistProfile).HasForeignKey<ArtistProfile>(x => x.UserId);
            e.Property(x => x.StageName).HasMaxLength(200);
            e.Property(x => x.Description).HasMaxLength(2000);
        });

        modelBuilder.Entity<ContractRequest>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.Contractor).WithMany(x => x.ContractsAsContractor).HasForeignKey(x => x.ContractorId);
            e.HasOne(x => x.Artist).WithMany(x => x.ContractRequests).HasForeignKey(x => x.ArtistId);
            e.Property(x => x.EventDescription).HasMaxLength(2000);
            e.Property(x => x.Observations).HasMaxLength(2000);
            e.Property(x => x.ProposedValue).HasPrecision(18, 2);
        });

        modelBuilder.Entity<Wallet>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.Artist).WithOne(x => x.Wallet).HasForeignKey<Wallet>(x => x.ArtistId);
            e.Property(x => x.Balance).HasPrecision(18, 2);
        });

        modelBuilder.Entity<WalletTransaction>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.Wallet).WithMany(x => x.Transactions).HasForeignKey(x => x.WalletId);
            e.HasOne(x => x.ContractRequest).WithOne(x => x.WalletTransaction).HasForeignKey<WalletTransaction>(x => x.ContractRequestId);
            e.Property(x => x.Amount).HasPrecision(18, 2);
        });
    }
}
