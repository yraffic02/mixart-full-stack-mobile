using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Metadata;
using Microsoft.EntityFrameworkCore.Migrations;
using MixArt.Infrastructure.Data;

#nullable disable

namespace MixArt.Infrastructure.Migrations
{
    [DbContext(typeof(AppDbContext))]
    [Migration("20250217000000_Initial")]
    public partial class Initial : Migration
    {
        protected override void BuildTargetModel(ModelBuilder modelBuilder)
        {
#pragma warning disable 612, 618
            modelBuilder
                .HasAnnotation("ProductVersion", "8.0.0")
                .HasAnnotation("Relational:MaxIdentifierLength", 128);

            SqlServerModelBuilderExtensions.UseIdentityColumns(modelBuilder);

            modelBuilder.Entity("MixArt.Domain.Entities.ArtistProfile", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uniqueidentifier");

                b.Property<string>("Description")
                    .HasMaxLength(2000)
                    .HasColumnType("nvarchar(2000)");

                b.Property<string>("StageName")
                    .HasMaxLength(200)
                    .HasColumnType("nvarchar(200)");

                b.Property<Guid>("UserId")
                    .HasColumnType("uniqueidentifier");

                b.HasKey("Id");

                b.HasIndex("UserId")
                    .IsUnique();

                b.ToTable("ArtistProfiles");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.ContractRequest", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uniqueidentifier");

                b.Property<Guid>("ArtistId")
                    .HasColumnType("uniqueidentifier");

                b.Property<Guid>("ContractorId")
                    .HasColumnType("uniqueidentifier");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("datetime2");

                b.Property<int>("DurationHours")
                    .HasColumnType("int");

                b.Property<DateTime>("EventDate")
                    .HasColumnType("datetime2");

                b.Property<string>("EventDescription")
                    .HasMaxLength(2000)
                    .HasColumnType("nvarchar(2000)");

                b.Property<string>("Observations")
                    .HasMaxLength(2000)
                    .HasColumnType("nvarchar(2000)");

                b.Property<decimal>("ProposedValue")
                    .HasColumnType("decimal(18,2)");

                b.Property<int>("Status")
                    .HasColumnType("int");

                b.Property<DateTime?>("UpdatedAt")
                    .HasColumnType("datetime2");

                b.HasKey("Id");

                b.HasIndex("ArtistId");

                b.HasIndex("ContractorId");

                b.ToTable("ContractRequests");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.User", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uniqueidentifier");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("datetime2");

                b.Property<string>("Email")
                    .HasMaxLength(256)
                    .HasColumnType("nvarchar(256)");

                b.Property<string>("Name")
                    .HasMaxLength(200)
                    .HasColumnType("nvarchar(200)");

                b.Property<string>("PasswordHash")
                    .HasColumnType("nvarchar(max)");

                b.Property<int>("Role")
                    .HasColumnType("int");

                b.HasKey("Id");

                b.HasIndex("Email")
                    .IsUnique();

                b.ToTable("Users");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.Wallet", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uniqueidentifier");

                b.Property<Guid>("ArtistId")
                    .HasColumnType("uniqueidentifier");

                b.Property<decimal>("Balance")
                    .HasColumnType("decimal(18,2)");

                b.HasKey("Id");

                b.HasIndex("ArtistId")
                    .IsUnique();

                b.ToTable("Wallets");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.WalletTransaction", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uniqueidentifier");

                b.Property<decimal>("Amount")
                    .HasColumnType("decimal(18,2)");

                b.Property<Guid>("ContractRequestId")
                    .HasColumnType("uniqueidentifier");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("datetime2");

                b.Property<Guid>("WalletId")
                    .HasColumnType("uniqueidentifier");

                b.HasKey("Id");

                b.HasIndex("ContractRequestId")
                    .IsUnique();

                b.HasIndex("WalletId");

                b.ToTable("WalletTransactions");
            });
#pragma warning restore 612, 618
        }
    }
}
