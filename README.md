# gemini-workspace (Windows Prebuilt Releases)

Automated Windows prebuilt distribution for [`cunninghamcard-bit/gemini-workspace`](https://github.com/cunninghamcard-bit/gemini-workspace) with Windows-specific fixes (`patches/win-fix.patch`) and Scoop/UniGetUI auto-update support.

## Included Windows Patches

- `src/agy-command-runner.ts`: Prefer `pwsh` / `powershell.exe` on Windows and use `taskkill /pid <pid> /T /F` for process tree cleanup.
- `src/agy-tool-schemas.ts`: Emit dynamic OS and shell hints instead of hardcoding macOS/zsh.
- `src/skills.ts`: Emit dynamic platform wording in local skills instructions.

## Automation

GitHub Actions checks upstream `main` every 3 hours (`7 */3 * * *` UTC), applies `patches/win-fix.patch`, runs `pnpm typecheck` and `pnpm build`, prunes devDependencies, and publishes `gemini-workspace-win-x64.zip` as a GitHub Release.
