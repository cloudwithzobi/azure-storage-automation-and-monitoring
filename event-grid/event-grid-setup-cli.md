# Event Grid Setup – Azure CLI Example

These are example steps to connect a Storage Account to an Event Grid subscriber endpoint.

> NOTE: Replace names, resource group, and subscription with your own values.  
> This file is for learning and documentation, not production as-is.

```bash
# Variables (example)
resourceGroup="rg-storage-demo"
storageAccount="mystorageacct123"
endpointUrl="https://your-endpoint.example.com/api/events"  # e.g. Azure Function URL

# Create an Event Grid subscription for Blob Created events
az eventgrid event-subscription create \
  --name "storage-blob-created-sub" \
  --source-resource-id "/subscriptions/<subscription-id>/resourceGroups/$resourceGroup/providers/Microsoft.Storage/storageAccounts/$storageAccount" \
  --endpoint-type webhook \
  --endpoint "$endpointUrl" \
  --included-event-types Microsoft.Storage.BlobCreated
