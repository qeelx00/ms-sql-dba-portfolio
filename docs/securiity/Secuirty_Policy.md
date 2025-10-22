# Security Policy - OrderManagement Database

**Version:** 1.0  
**Last Updated:** 2025-10-22  
**Owner:** [Jakub Kubalski]

---

## 1. Authentication

### Mixed Mode Authentication
- **Windows Authentication:** For administrators and internal users
- **SQL Authentication:** For applications (with strong passwords)

### Password Requirements
- Minimum length: 12 characters
- Complexity: uppercase + lowercase + numbers + special chars
- Expiration: 90 days
- History: Last 5 passwords
- Lockout: After 5 failed attempts

---

## 2. Authorization (RBAC)

| Role | Permissions | Use Case |
|------|-------------|----------|
| `db_owner` | Full control | DBA team only |
| `db_manager` | SELECT, INSERT, UPDATE, DELETE, EXECUTE | Business analysts |
| `db_application` | SELECT, INSERT, UPDATE, EXECUTE | Application accounts |
| `db_readonly` | SELECT only | Reporting users |

---

## 3. Encryption

### Data-at-Rest
- **TDE (Transparent Data Encryption):** Enabled
- Algorithm: AES-256
- Certificate backup: Secured vault

### Data-in-Transit
- **TLS 1.2:** Enforced
- No unencrypted connections allowed

---

## 4. Data Privacy (RODO Compliance)

### Dynamic Data Masking
- Customer phone: `partial(0,"XXX-XXX-",4)`
- Customer email: `email()`
- Date of birth: `default()`

### Row-Level Security
- Customers: Filtered by `CustomerSegment`
- Orders: Access based on user role

---

## 5. Auditing

### SQL Server Audit Tracks:
- Failed login attempts
- Successful logins
- Data modifications (INSERT, UPDATE, DELETE)
- Permission changes
- Schema changes

### Retention
- Online: 1 year
- Archived: 7 years

---

## 6. Incident Response

| Severity | Response Time | Action |
|----------|---------------|--------|
| Critical | < 15 minutes | Immediate escalation |
| High | < 1 hour | Investigate and respond |
| Medium | < 4 hours | Log and review |
| Low | < 24 hours | Monitor |


---

*This policy ensures RODO compliance and enterprise security standards.*
