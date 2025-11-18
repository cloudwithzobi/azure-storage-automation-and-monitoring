# Storage Metrics – What to Look At

When monitoring an Azure Storage Account, some of the most useful metrics are:

## 1. Transactions

- Shows how many operations are happening (reads, writes, deletes).
- Spikes can indicate busy periods or batch jobs.
- A sudden drop might indicate an outage or broken client.

## 2. Egress / Ingress

- **Ingress** = data going into the storage account.
- **Egress** = data leaving the storage account.
- Useful for:
  - Capacity planning
  - Understanding bandwidth usage
  - Estimating costs

## 3. Latency

- How long read/write operations take.
- If latency increases:
  - Check for throttling
  - Check for high load
  - Check app-side issues

## 4. Success / Error Rates

- Monitor for high rates of:
  - 4xx errors (client errors like auth issues, bad requests).
  - 5xx errors (server errors).
- Persistent errors should trigger alerts and investigation.

## 5. Throttling

- Often appears as HTTP 429 or specific throttling metrics.
- Means the service is limiting requests.
- Solutions:
  - Add retries with backoff in clients.
  - Reduce request rate.
  - Consider performance tiers or architecture changes.

In this project, metrics are part of the bigger story:
- **Logs** (Log Analytics) help you see detailed events.
- **Metrics** help you see overall health and trends.
- **Alerts** help you react automatically when thresholds are crossed.
