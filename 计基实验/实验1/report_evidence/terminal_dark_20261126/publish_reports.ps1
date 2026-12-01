$ErrorActionPreference = 'Stop'
$taskWork = $PSScriptRoot
$qa = Get-Content -LiteralPath (Join-Path $taskWork 'qa_audit.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($qa.status -ne 'ready_for_publish') { throw 'Visual QA has not passed.' }
$taskReports = Get-Content -LiteralPath (Join-Path $taskWork 'replacement_audit.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$expectedLabs = @(1, 2, 3, 5)
if ($taskReports.Count -ne 4) { throw 'Expected exactly four reports.' }
foreach ($report in $taskReports) {
    if ([int]$report.lab -notin $expectedLabs) { throw 'Unexpected destination.' }
    $expectedFolder = 'C:\Users\hwx\Desktop\计算机基础\计基实验\实验' + [int]$report.lab
    $resolvedTarget = [IO.Path]::GetFullPath([string]$report.target)
    if ([IO.Path]::GetDirectoryName($resolvedTarget) -cne $expectedFolder) { throw 'Destination outside the authorized lab folder.' }
    if ((Get-FileHash -LiteralPath $resolvedTarget -Algorithm SHA256).Hash.ToLowerInvariant() -ne $report.source_sha256) {
        throw 'The original report changed during editing. Refusing to overwrite.'
    }
    if ((Get-FileHash -LiteralPath $report.output -Algorithm SHA256).Hash.ToLowerInvariant() -ne $report.output_sha256) {
        throw 'The checked output changed after QA.'
    }
}
foreach ($report in $taskReports) {
    Copy-Item -LiteralPath $report.output -Destination $report.target -Force
    if ((Get-FileHash -LiteralPath $report.target -Algorithm SHA256).Hash.ToLowerInvariant() -ne $report.output_sha256) {
        throw 'Saved file verification failed.'
    }
    Write-Output ('Saved lab' + $report.lab + ': ' + $report.target)
}
$qa.status = 'published'
$qa | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath (Join-Path $taskWork 'qa_audit.json') -Encoding UTF8
