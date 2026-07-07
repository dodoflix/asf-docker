# Plugins

Third-party plugin binaries aren't vendored in this repo (licensing +
they go stale). Download and drop them in here yourself:

- **[FreePackages](https://github.com/Citrinate/FreePackages)** — auto-claims free-to-keep games/DLC.
  Download the `.zip` from [latest release](https://github.com/Citrinate/FreePackages/releases/latest),
  extract to `plugins/FreePackages/`.

- **[ASFEnhance](https://github.com/chr233/ASFEnhance)** — extra commands (event items, licenses, etc).
  Download the `.zip` from [latest release](https://github.com/chr233/ASFEnhance/releases/latest),
  extract to `plugins/ASFEnhance/`.

- **Official ASF plugins** (ItemsMatcher, MobileAuthenticator, SteamTokenDumper) aren't
  included in the `ASF-generic` release this image builds from. Grab them from a
  self-contained ASF Docker image build (e.g. `ghcr.io/justarchinet/archisteamfarm`) at
  `/asf/plugins/*`, or build from the [ASF source](https://github.com/JustArchiNET/ArchiSteamFarm)
  yourself, and place each under `plugins/<PluginName>/`.

After adding any plugin, restart: `docker compose up -d --force-recreate`
