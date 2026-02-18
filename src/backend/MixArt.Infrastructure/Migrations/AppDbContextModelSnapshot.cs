using System;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Infrastructure;
using Microsoft.EntityFrameworkCore.Metadata;
using Microsoft.EntityFrameworkCore.Storage.ValueConversion;
using MixArt.Infrastructure.Data;
using Npgsql.EntityFrameworkCore.PostgreSQL.Metadata;

#nullable disable

namespace MixArt.Infrastructure.Migrations
{
    [DbContext(typeof(AppDbContext))]
    partial class AppDbContextModelSnapshot : ModelSnapshot
    {
        protected override void BuildModel(ModelBuilder modelBuilder)
        {
#pragma warning disable 612, 618
            modelBuilder
                .HasAnnotation("ProductVersion", "8.0.0")
                .HasAnnotation("Relational:MaxIdentifierLength", 63);

            NpgsqlModelBuilderExtensions.UseIdentityByDefaultColumns(modelBuilder);

            modelBuilder.Entity("MixArt.Domain.Entities.ArtistProfile", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uuid");

                b.Property<string>("Description")
                    .HasMaxLength(2000)
                    .HasColumnType("character varying(2000)");

                b.Property<string>("StageName")
                    .HasMaxLength(200)
                    .HasColumnType("character varying(200)");

                b.Property<Guid>("UserId")
                    .HasColumnType("uuid");

                b.HasKey("Id");

                b.HasIndex("UserId")
                    .IsUnique();

                b.ToTable("ArtistProfiles");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.ContractRequest", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uuid");

                b.Property<Guid>("ArtistId")
                    .HasColumnType("uuid");

                b.Property<Guid>("ContractorId")
                    .HasColumnType("uuid");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("timestamp without time zone");

                b.Property<int>("DurationHours")
                    .HasColumnType("integer");

                b.Property<DateTime>("EventDate")
                    .HasColumnType("timestamp without time zone");

                b.Property<string>("EventDescription")
                    .HasMaxLength(2000)
                    .HasColumnType("character varying(2000)");

                b.Property<string>("Observations")
                    .HasMaxLength(2000)
                    .HasColumnType("character varying(2000)");

                b.Property<decimal>("ProposedValue")
                    .HasColumnType("numeric(18,2)");

                b.Property<int>("Status")
                    .HasColumnType("integer");

                b.Property<DateTime?>("UpdatedAt")
                    .HasColumnType("timestamp without time zone");

                b.HasKey("Id");

                b.HasIndex("ArtistId");

                b.HasIndex("ContractorId");

                b.ToTable("ContractRequests");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.User", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uuid");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("timestamp without time zone");

                b.Property<string>("Email")
                    .HasMaxLength(256)
                    .HasColumnType("character varying(256)");

                b.Property<string>("Name")
                    .HasMaxLength(200)
                    .HasColumnType("character varying(200)");

                b.Property<string>("PasswordHash")
                    .HasColumnType("text");

                b.Property<int>("Role")
                    .HasColumnType("integer");

                b.HasKey("Id");

                b.HasIndex("Email")
                    .IsUnique();

                b.ToTable("Users");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.Wallet", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uuid");

                b.Property<Guid>("ArtistId")
                    .HasColumnType("uuid");

                b.Property<decimal>("Balance")
                    .HasColumnType("numeric(18,2)");

                b.HasKey("Id");

                b.HasIndex("ArtistId")
                    .IsUnique();

                b.ToTable("Wallets");
            });

            modelBuilder.Entity("MixArt.Domain.Entities.WalletTransaction", b =>
            {
                b.Property<Guid>("Id")
                    .ValueGeneratedOnAdd()
                    .HasColumnType("uuid");

                b.Property<decimal>("Amount")
                    .HasColumnType("numeric(18,2)");

                b.Property<Guid>("ContractRequestId")
                    .HasColumnType("uuid");

                b.Property<DateTime>("CreatedAt")
                    .HasColumnType("timestamp without time zone");

                b.Property<Guid>("WalletId")
                    .HasColumnType("uuid");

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
