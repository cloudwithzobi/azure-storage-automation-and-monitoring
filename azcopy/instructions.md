# AzCopy Migration Script – Instructions

## 1. Prerequisites

- AzCopy installed and available in your PATH.
- A Storage Account and Blob container created.
- A SAS token with write permissions for the destination container.

## 2. Example Usage

```powershell
# Example variables
$source = "C:\Data\ToUpload"
$destUrl = "https://mystorageaccount.blob.core.windows.net/mycontainer"
$sas = "?sv=2023-01-01&ss=b&srt=sco&sp=rwlx&se=2025-12-31T23:59:59Z&sig=XXXX"

# Run the script
.\azcopy-migration.ps1 -SourcePath $source -DestinationUrl $destUrl -SasToken $sas
