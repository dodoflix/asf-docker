# ASF Docker Setup

Dockerized [ArchiSteamFarm](https://github.com/JustArchiNET/ArchiSteamFarm) using the
**generic** (framework-dependent) build instead of the usual self-contained/trimmed
release — required if you want to run third-party plugins that use Harmony patching
(e.g. ASFEnhance), which break under trimmed builds with `MissingMethodException`.

## Setup

1. Clone this repo, `cd` into it.
2. Copy the example configs and fill in real values:
   ```
   cp config/ASF.json.example config/ASF.json
   cp config/BotName.json.example config/YourBotName.json
   ```
   - Edit `config/ASF.json`: set a real `IPCPassword` (don't leave it as `CHANGE_ME` —
     the IPC web UI binds to `0.0.0.0`, reachable on your whole network otherwise).
   - Edit `config/YourBotName.json`: set your real `SteamLogin`/`SteamPassword`.
   - Rename the file to match your bot's name (this is also the bot's name in ASF).
3. (Optional) Grab plugins — see [plugins/README.md](plugins/README.md).
4. Start it:
   ```
   docker compose up -d
   ```
5. Open `http://localhost:1242`, log in with your `IPCPassword`.
6. First login with 2FA (mobile app or email code) needs a real TTY once:
   ```
   docker compose up -d  # if not already running
   docker attach asf
   ```
   Approve on your phone / enter the code, then detach with `Ctrl+P` `Ctrl+Q`
   (**not** `Ctrl+C` — that stops the container). After this, ASF caches the
   session and won't ask again on restart.

## Notes

- `Headless: true` in `ASF.json` — required for Docker (no console for ASF to
  prompt on); login prompts only work through the attached TTY described above,
  or the IPC UI once headless-input support catches up.
- IPC binds `0.0.0.0` by design (`config/IPC.config`) so it's reachable from
  other devices on your network — put a firewall rule in front of port 1242
  if that's not what you want.
- `config/*.json` (except the `.example` ones) and the `plugins/*/` binaries
  are gitignored — never commit real credentials or vendored plugin DLLs.

## License

Whatever you want to slap here — this is just glue around ASF and third-party
plugins, all of which have their own licenses.
