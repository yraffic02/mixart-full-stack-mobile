using Microsoft.EntityFrameworkCore.Design;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Npgsql.EntityFrameworkCore.PostgreSQL;

namespace MixArt.Infrastructure;

public class DesignTimeDbContextFactory : IDesignTimeDbContextFactory<Data.AppDbContext>
{
    public Data.AppDbContext CreateDbContext(string[] args)
    {
        var basePath = Path.Combine(Directory.GetCurrentDirectory(), "..", "MixArt.API");
        var config = new ConfigurationBuilder()
            .SetBasePath(basePath)
            .AddJsonFile("appsettings.json", optional: true)
            .AddJsonFile("appsettings.Development.json", optional: true)
            .Build();

        var conn = config.GetConnectionString("DefaultConnection")
            ?? config.GetConnectionString("Default")
            ?? "Host=localhost;Port=5432;Database=mixart;Username=postgres;Password=postgres";
        var usePostgres = conn.Contains("Host=", StringComparison.OrdinalIgnoreCase);
        var optionsBuilder = new DbContextOptionsBuilder<Data.AppDbContext>();
        if (usePostgres)
            optionsBuilder.UseNpgsql(conn);
        else
            optionsBuilder.UseSqlServer(conn);
        return new Data.AppDbContext(optionsBuilder.Options);
    }
}
