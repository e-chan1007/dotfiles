## Linux / macOS / WSL

```sh
sh -c "$(curl -fsLS get.chezmoi.io/lb)" -- init --apply e-chan1007
```

## Windows (PowerShell 7)

```powershell
winget install -e --id twpayne.chezmoi
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned
chezmoi init --apply e-chan1007
```
