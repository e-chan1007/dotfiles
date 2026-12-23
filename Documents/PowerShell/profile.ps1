$env:POWERSHELL_TELEMETRY_OPTOUT = 1

if (Test-Path "$HOME\.local\bin")   { $env:PATH = "$HOME\.local\bin;$env:PATH" }
if (Test-Path "$HOME\.proto\shims") { $env:PATH = "$HOME\.proto\shims;$env:PATH" }
if (Test-Path "$HOME\.proto\bin")   { $env:PATH = "$HOME\.proto\bin;$env:PATH" }

if ([Environment]::UserInteractive -and -not [Console]::IsOutputRedirected) {
    if (Get-Command starship -ErrorAction SilentlyContinue) {
        Invoke-Expression (&starship init powershell --print-full-init | Out-String)
    }
}
