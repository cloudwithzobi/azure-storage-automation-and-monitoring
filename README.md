# Azure Storage Automation and Monitoring

This project showcases how to automate common Azure Storage tasks and monitor storage accounts using **AzCopy**, **PowerShell**, **Azure Event Grid**, **Azure Monitor Metrics**, and **Log Analytics**.

It is based on hands-on labs I completed while studying for **AZ-104 (Azure Administrator)** and has been rewritten in my own words and structure to resemble a real-world mini project.

---

## 🎯 Scenario

You are a Cloud Engineer for a company that is:

- Migrating files from an on-premises file share (or another storage account) into Azure Storage.
- Needing to **track uploads**, **detect failures**, and **monitor performance** of the storage account.
- Wanting to receive **event notifications** when new blobs are created.
- Using **Log Analytics** and **Metrics** to troubleshoot any storage issues.

This repo contains scripts and queries to support that scenario.

---

## 🏗️ Architecture Overview

High-level components:

- **Source**: Local folder or existing file share.
- **Destination**: Azure Storage Account (Blob container).
- **Migration Tool**: AzCopy (run from PowerShell).
- **Eventing**: Azure Event Grid subscription on Blob Created events.
- **Processing**: PowerShell script or Azure Function to process events.
- **Monitoring**:
  - Log Analytics workspace for diagnostics logs and queries.
  - Azure Monitor Metrics for performance and availability.
  - Alert rules for critical conditions (e.g., high error rate, throttling).

```text
[Local Folder] --(AzCopy)--> [Blob Storage] --(Events)--> [Event Grid] --> [Webhook/Function]
                                         \
                                          +--> [Diagnostics Logs] --> [Log Analytics]
                                          \
                                           +--> [Metrics] --> [Alerts / Dashboards]
