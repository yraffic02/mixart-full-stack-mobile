# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY MixArt.sln .
COPY src/backend src/backend

RUN dotnet restore src/backend/MixArt.API/MixArt.API.csproj

RUN dotnet publish src/backend/MixArt.API/MixArt.API.csproj -c Release -o /app/publish --no-restore

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 80

ENTRYPOINT ["dotnet", "MixArt.API.dll"]
