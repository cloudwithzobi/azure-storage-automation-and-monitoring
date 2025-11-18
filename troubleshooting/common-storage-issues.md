# Common Azure Storage Issues and How to Investigate

## 1. Uploads Are Failing

**Symptoms:**
- AzCopy exits with errors.
- Files are not appearing in the container.

**Checks:**
- Verify the SAS token:
  - Not expired
  - Has write permissions
- Confirm the container name is correct.
- Check network/firewall rules:
  - Storage firewall not blocking your IP
  - No VPN/proxy issues

## 2. Access Denied (Authorization Errors)

**Symptoms:**
- 403 errors, "AuthorizationPermissionMismatch", or "This request is not authorized".

**Checks:**
- If using SAS:
  - Confirm the SAS has correct permissions (r, w, l, etc.).
  - Confirm the SAS is for the correct resource (container vs. account).
- If using Azure AD:
  - Confirm the identity has the right RBAC role on the storage account.
  - Check if you are targeting the correct subscription and resource group.

## 3. Slow Performance or Timeouts

**Symptoms:**
- Long upload/download times.
- Client timeouts.

**Checks:**
- Look at metrics:
  - Latency
  - Transactions
  - Throttling events
- Check for:
  - Large number of small files (many small operations).
  - Network bottlenecks on client side.
- Consider:
  - Parallelism and concurrency options in AzCopy.
  - Using closer regions or premium tiers if needed.

## 4. Unexpected Costs

**Symptoms:**
- Higher than expected storage or bandwidth bills.

**Checks:**
- Review:
  - Egress metrics (data out of region).
  - Redundancy type (LRS vs. GRS).
  - Access tiers (hot, cool, archive).
- Remove unused data or move infrequently accessed data to cooler tiers.

## 5. Missing Logs in Log Analytics

**Symptoms:**
- Queries return no results.
- You expect logs but see nothing.

**Checks:**
- Confirm diagnostic settings are:
  - Enabled on the Storage Account.
  - Pointing to the correct Log Analytics workspace.
- Check the time range in queries.
- Make sure you are querying the right table (e.g. `StorageBlobLogs`).

---

These are the kinds of issues I learned to look for while working with Azure Storage, AzCopy, and monitoring tools in this project.
