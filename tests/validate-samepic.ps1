$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$failures = [System.Collections.Generic.List[string]]::new()

function Require-File {
    param([string]$RelativePath)
    $path = Join-Path $root $RelativePath
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        $failures.Add("Missing file: $RelativePath")
    }
}

function Require-Text {
    param(
        [string]$RelativePath,
        [string[]]$Patterns
    )

    $path = Join-Path $root $RelativePath
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        return
    }

    $content = Get-Content -Raw -LiteralPath $path
    foreach ($pattern in $Patterns) {
        if ($content -notmatch [regex]::Escape($pattern)) {
            $failures.Add("Missing '$pattern' in $RelativePath")
        }
    }
}

$deployableFiles = @(
    'SKILL.md',
    'agents/openai.yaml',
    'references/preflight-matrix.md',
    'LICENSE'
)

foreach ($file in $deployableFiles) {
    Require-File $file
}

Require-Text 'SKILL.md' @(
    'name: samepic',
    'description: Use when',
    'REQUIRED SUB-SKILL',
    'imagegen',
    'Green',
    'Yellow',
    'Red',
    'three',
    'exploration',
    'production asset',
    'precision edit',
    'real display size'
)

Require-Text 'references/preflight-matrix.md' @(
    'Critical fields',
    'Enforcement mechanism',
    'Prompt compiler',
    'Post-generation review',
    'Rationalization',
    'Red flags'
)

foreach ($file in $deployableFiles) {
    $path = Join-Path $root $file
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        continue
    }

    $content = Get-Content -Raw -LiteralPath $path
    if ($content -match '(?im)\b(TODO|TBD|placeholder)\b') {
        $failures.Add("Undeployed marker in $file")
    }
}

if ($failures.Count -gt 0) {
    Write-Host 'samepic validation: FAIL' -ForegroundColor Red
    $failures | ForEach-Object { Write-Host " - $_" }
    exit 1
}

Write-Host 'samepic validation: PASS' -ForegroundColor Green
Write-Host " - files: $($deployableFiles.Count)"
Write-Host ' - mandatory gates and workflow markers present'
exit 0
