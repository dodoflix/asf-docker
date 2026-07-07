FROM mcr.microsoft.com/dotnet/aspnet:10.0

RUN apt-get update && apt-get install -y --no-install-recommends unzip curl ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ARG ASF_VERSION=6.3.7.0
RUN curl -sL -o /tmp/asf.zip "https://github.com/JustArchiNET/ArchiSteamFarm/releases/download/${ASF_VERSION}/ASF-generic.zip" \
    && unzip -o /tmp/asf.zip -d /app \
    && rm /tmp/asf.zip

ENTRYPOINT ["dotnet", "/app/ArchiSteamFarm.dll", "--no-restart", "--system-required", "--path", "/app"]
