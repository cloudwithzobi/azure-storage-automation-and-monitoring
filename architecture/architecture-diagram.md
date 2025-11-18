# Architecture Diagram (Text Description)

This project follows a simple event-driven storage architecture:

1. **Data Ingestion**
   - Files are uploaded from a local folder (or on-premises file share) to an Azure Storage Account using AzCopy.
   - The destination is usually a Blob container (e.g. `raw-data` or `inbound`).

2. **Event Generation**
   - The Storage Account is configured to emit events when new blobs are created.
   - These events are sent to **Azure Event Grid**.

3. **Event Handling**
   - Event Grid forwards events to a subscriber endpoint (webhook or Azure Function).
   - The handler can:
     - Log the event  
     - Trigger additional processing  
     - Send notifications  

4. **Monitoring and Diagnostics**
   - Diagnostic settings are enabled on the Storage Account.
   - Logs are sent to a **Log Analytics workspace**.
   - Metrics are available in **Azure Monitor** for analysis and alerting.

5. **Alerting**
   - Alert rules are configured on key metrics (e.g., throttling, server errors).
   - Alerts notify the operations team via email, Teams, or other channels.

This provides end-to-end visibility, automation, and reactive behaviour for storage-based workflows.
