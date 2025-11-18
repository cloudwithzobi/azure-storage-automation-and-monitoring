<#
.SYNOPSIS
    AzCopy-based migration script for copying files to an Azure Blob Storage container.

.DESCRIPTION
    This script uses AzCopy to copy files from a local folder to an Azure Storage Account
    blob container. It is written for demonstration and learning purposes.

    You must have:
    - AzCopy installed and available in your PATH.
    - A destination SAS URL for the container, or a destination URL + SAS token.
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$SourcePath,

    [Parameter(Mandatory = $true)]
    [string]$DestinationUrl,  # e.g. "https://mystorageaccount.blob.core.windows.net/mycontainer"

    [Parameter(Mandatory = $true)]
    [string]$SasToken         # e.g. "?sv=2023-01-01&ss=b&srt=sco&sp=rlx...."
)

# Normalize paths
$fullSourcePath = (Resolve-Path -Path $SourcePath).Path

Write-Host "Source:      $fullSourcePath" -ForegroundColor Cyan
Write-Host "Destination: $DestinationUrl" -ForegroundColor Cyan

# Combine URL + SAS
$destWithSas = "$DestinationUrl$SasToken"

# Build AzCopy command
$arguments = @(
    "copy",
    "`"$fullSourcePath`"",
    "`"$destWithSas`"",
    "--recursive=true"
)

Write-Host "Running AzCopy..." -ForegroundColor Yellow
Write-Host "azcopy $($arguments -join ' ')" -ForegroundColor DarkGray

azcopy @arguments

if ($LASTEXITCODE -eq 0) {
    Write-Host "AzCopy migration completed successfully." -ForegroundColor Green
}
else {
    Write-Host "AzCopy encountered an error. Exit code: $LASTEXITCODE" -ForegroundColor Red
}
