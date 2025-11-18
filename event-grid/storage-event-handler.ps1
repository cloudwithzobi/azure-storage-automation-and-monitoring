<#
.SYNOPSIS
    Example PowerShell script to handle Azure Storage events (Blob Created).

.DESCRIPTION
    This script shows how you might process an Event Grid event payload.
    In a real scenario, this logic could live inside:
    - An Azure Function (PowerShell)
    - A webhook endpoint
    - A background job
#>

param(
    [Parameter(Mandatory = $false)]
    [string]$EventJson
)

if (-not $EventJson) {
    Write-Host "No event JSON provided. Reading from stdin..." -ForegroundColor Yellow
    $EventJson = [Console]::In.ReadToEnd()
}

if (-not $EventJson) {
    Write-Host "No event payload found." -ForegroundColor Red
    exit 1
}

Write-Host "Raw event payload received:" -ForegroundColor Cyan
Write-Host $EventJson

$events = $EventJson | ConvertFrom-Json

foreach ($event in $events) {
    $eventType = $event.eventType
    $subject   = $event.subject
    $data      = $event.data

    Write-Host "Processing event type: $eventType" -ForegroundColor Green

    if ($eventType -eq "Microsoft.Storage.BlobCreated") {
        $url = $data.url
        Write-Host "New blob created at: $url" -ForegroundColor Cyan

        # This is where custom logic goes
        # - Log the event
        # - Call another script
        # - Trigger API
        # - Notify team
    }
    else {
        Write-Host "Unhandled event type: $eventType" -ForegroundColor DarkYellow
    }
}
