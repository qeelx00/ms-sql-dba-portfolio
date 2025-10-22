# Project Charter: High-Availability SQL Server Infrastructure

**Project Name:** OrderManagement High-Availability Implementation  
**Project Owner:** [Jakub Kubalski]  
**Start Date:** 2025-10-22  
**Target Completion:** 2025-11-13  
**Status:** Phase 1 - Planning & Design

---

## 1. Executive Summary

### Business Problem
E-commerce system handling 10,000+ orders/day experiencing:
- **Downtime costs:** 150,000 PLN/hour
- **Current uptime:** 98.5% (SLA requires 99.9%)
- **Manual backups:** 8% failure rate
- **Recovery time:** 45 minutes (unacceptable)
- **Security compliance:** 65/100 (RODO risk)

### Solution
Enterprise-grade SQL Server infrastructure with:
- Always On Availability Groups
- Automated backup/recovery
- RODO-compliant security
- Proactive monitoring
- Complete documentation

---

## 2. Success Criteria

### Technical Metrics
-  System Uptime: ≥ 99.9%
-  Query Response Time: < 500ms
-  Backup Success Rate: 100%
-  MTTR: < 15 minutes
-  Failover Time: < 30 seconds
-  Data Loss: 0 bytes

### Business Metrics
-  Cost Savings: > 100,000 PLN/year
-  Operational Efficiency: +60%
-  Security Score: > 95/100
-  Customer Satisfaction: +10%

---

## 3. Project Scope
### IN SCOPE 
- 3-node WSFC cluster design and implementation
- Always On Availability Groups configuration
- Automated backup strategy (Full/Diff/Log)
- Offsite backup to Azure Blob Storage
- Security hardening (TDE, RLS, DDM, Audit)
- Monitoring and alerting system
- Performance optimization
- Automated maintenance jobs
- Complete documentation and runbooks

### OUT OF SCOPE 
- Application code changes
- Network infrastructure upgrades (beyond SQL requirements)
- Legacy system migration
- Machine learning features
- Geographic load balancing

---

## 4. Architecture Decisions

### High Availability: Always On Availability Groups

**Decision:** Use Always On AG over Failover Cluster Instance (FCI)

**Rationale:**
- Read-scale capability (Secondary for reporting)
- Database-level granularity
- No shared storage requirement
- Easier cloud migration path
- Better disaster recovery options

**Trade-offs:**
-  Benefits: Flexibility, read-scale, easier management
-  Considerations: Requires Enterprise Edition (using Developer for demo)

### Backup Strategy: Differential + Transaction Log

**Schedule:**
- **Full Backup:** Weekly (Sunday 02:00)
- **Differential:** Daily (02:00)
- **Transaction Log:** Every 5 minutes

**Rationale:**
- Meets RPO requirement (< 5 minutes)
- Balances storage vs. recovery time
- Log backups on Secondary (reduces Primary load)

**Storage:**
- **Primary:** Local D:\SQLBackup (fast recovery)
- **Secondary:** Azure Blob Storage (geo-redundant, compliance)

### Security Framework: Layered Defense

**Layer 1 - Authentication:**
- Mixed Mode (Windows + SQL)
- Strong password policy

**Layer 2 - Authorization:**
- RBAC with custom roles
- Least privilege principle

**Layer 3 - Encryption:**
- TDE (data-at-rest)
- TLS 1.2 (data-in-transit)

**Layer 4 - Data Privacy:**
- Dynamic Data Masking
- Row-Level Security

**Layer 5 - Auditing:**
- SQL Server Audit
- Extended Events

**Layer 6 - Monitoring:**
- Real-time security alerts

---

## 5. Resource Requirements

### Infrastructure (per node)
- **CPU:** 8 cores
- **RAM:** 32 GB (64 GB recommended)
- **Storage:**
  - OS: 100 GB SSD
  - Data: 500 GB SSD (RAID 10)
  - Logs: 200 GB SSD (RAID 10)
  - TempDB: 100 GB SSD (dedicated)
- **Network:** 1 Gbps minimum

### For Portfolio/Demo
- **Option A:** VMware/Hyper-V (3x VMs)
- **Option B:** Azure VMs (free tier)
- **Option C:** Single VM demo (conceptual)

### Software (All FREE!)
- Windows Server 2022 Evaluation (180-day trial)
- SQL Server 2022 Developer Edition
- SQL Server Management Studio
- Azure Data Studio
- PowerShell 5.1+
- Git

### Time Investment
**Total:** 18-22 days (4-6 hours/day)

---

## 6. Project Phases

### Phase 1: Planning & Design (2-3 days) ← YOU ARE HERE
- [ ] Define business requirements
- [ ] Architecture decisions
- [ ] Network topology
- [ ] Security policies
- [ ] Success metrics

### Phase 2: Environment Setup (2-3 days)
- [ ] Install Windows Server (3 VMs)
- [ ] Configure WSFC
- [ ] Install SQL Server
- [ ] Network configuration

### Phase 3: High Availability (3-4 days)
- [ ] Create AG endpoints
- [ ] Configure Availability Group
- [ ] Setup AG Listener
- [ ] Test failover

### Phase 4: Backup & Recovery (2-3 days)
- [ ] Implement backup jobs
- [ ] Configure Azure Blob
- [ ] Test restore procedures
- [ ] Create runbooks

### Phase 5: Security (2-3 days)
- [ ] Configure authentication
- [ ] Implement RBAC
- [ ] Enable TDE
- [ ] Setup RLS and DDM
- [ ] Configure auditing

### Phase 6: Monitoring & Automation (2-3 days)
- [ ] Database Mail setup
- [ ] SQL Agent alerts
- [ ] PowerShell scripts
- [ ] Maintenance jobs

### Phase 7: Performance Tuning (2-3 days)
- [ ] Query optimization
- [ ] Indexing strategy
- [ ] Query Store
- [ ] TempDB optimization

### Phase 8: Documentation (2-3 days)
- [ ] GitHub repository
- [ ] Runbooks
- [ ] Demo video
- [ ] LinkedIn post

---

## 7. Risk Assessment

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Hardware limitations | High | Medium | Focus on concepts, minimum specs |
| License costs | Low | High | Use Developer Edition (free) |
| Time overrun | Medium | Medium | Prioritize core features |
| Azure costs | Medium | Low | Use free tier, cleanup after demo |
| Knowledge gaps | High | Medium | Step-by-step documentation |

---

## 8. Stakeholder Communication

**Primary Audience:** Technical Recruiters, Hiring Managers, Senior DBAs

**Key Messages:**
1. **Business Impact:** "Saved 120k PLN/year, 99.95% uptime"
2. **Technical Depth:** "Enterprise HA with sub-10s failover"
3. **Security Focus:** "100% RODO compliance"
4. **Automation:** "88% reduction in manual tasks"

**Delivery:**
- GitHub README
---

## 9. Next Immediate Actions

### TODAY (Day 1):
1.  Review Project Charter (this document)
2.  Create GitHub repository structure
3.  Define database schema
4.  Document network topology
5.  Write security policy

### TOMORROW (Day 2):
1. Complete Phase 1 documentation
2. Prepare VM environment
3. Download required ISOs
4. Setup local development environment

---

## 10. Approval & Sign-off

**Project Owner:** [Jakub Kubalski]  
**Date:** 2025-10-22  
**Version:** 1.0  
**Next Review:** End of Phase 1 (2025-10-25)

---

*This document serves as the foundation for the entire project. All decisions and progress will be tracked against these objectives.*
