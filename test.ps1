param([string]$Toolchain = $env:ELNOVARIX_HOME)
$ErrorActionPreference = 'Stop'
if (!$Toolchain) { throw 'Set ELNOVARIX_HOME to a built compiler checkout' }
. "$Toolchain/tools/process.ps1"
$cases = Get-Content "$PSScriptRoot/cases.json" -Raw | ConvertFrom-Json -AsHashtable
$programs = @(Get-ChildItem "$PSScriptRoot/programs" -File)
if ($cases.Count -ne $programs.Count) { throw 'Expected one case per program' }
foreach ($file in $programs) {
    if (!$cases.Contains($file.Name)) { throw "Missing case for $file" }
    $inText,$expected = $cases[$file.Name]
    $dest = Join-Path ([IO.Path]::GetTempPath()) ("example-" + [guid]::NewGuid() + ".exe")
    try {
        & "$Toolchain/elnovarix.ps1" build $file.FullName $dest
        if ($LASTEXITCODE) { throw "Build failed for $file" }
        $r = Invoke-ElnBinary $dest ([Text.Encoding]::ASCII.GetBytes($inText))
        if ($r.Code -or $r.Diagnostic -or [Text.Encoding]::ASCII.GetString($r.Bytes) -cne $expected) {
            throw "Output mismatch for $file"
        }
        Write-Host "Passed $($file.Name)"
    } finally {
        if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest }
    }
}
