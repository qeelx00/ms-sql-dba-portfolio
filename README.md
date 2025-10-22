# MS SQL Server DBA Portfolio Project

**High-Availability Infrastructure for E-commerce Order Management System**

## Project Status

**Phase:** Planning & Design (Phase 1/8)  
**Start Date:** 2025-10-22  
**Target Completion:** 2025-11-13  
**Progress:**  5%

##  Project Goals

Zaprojektować i wdrożyć enterprise-grade SQL Server infrastructure featuring:

-  **High Availability:** Always On Availability Groups (99.9%+ uptime)
-  **Disaster Recovery:** Automated backup/recovery (RPO < 5min, RTO < 15min)
-  **Security:** RODO-compliant (TDE, RLS, DDM, Audit)
-  **Monitoring:** Proactive alerts and automated maintenance
-  **Performance:** Query optimization and indexing strategy

## Architecture

- **3-Node Cluster:** Primary, Secondary, Witness
- **Synchronous Replication:** 0 data loss
- **Automatic Failover:** < 30 seconds
- **Offsite Backup:** Azure Blob Storage

## Documentation

- [Project Charter](docs/Project_Charter.md) - Complete project plan
- [Security Policy](docs/security/Security_Policy.md) - Security framework
- [Backup Strategy](docs/architecture/Backup_Recovery_Strategy.md) - DR procedures
- [Database Schema](database/schema/01_create_schema.sql) - Production schema

## Technology Stack

- **Database:** Microsoft SQL Server 2019/2022 Developer Edition
- **OS:** Windows Server 2022
- **HA:** Always On Availability Groups + WSFC
- **Backup:** Ola Hallengren Scripts + Azure Blob
- **Monitoring:** PowerShell + SQL Agent + Extended Events
- **Automation:** PowerShell + SQL Agent Jobs

## Business Impact (Projected)

| Metric | Before | Target | Improvement |
|--------|--------|--------|-------------|
| System Uptime | 98.5% | 99.95% | +1.45% |
| Query Response Time | 850ms | 340ms | 60% faster |
| MTTR | 45 min | < 15 min | 67% reduction |
| Manual Tasks | 25h/week | 3h/week | 88% automation |

**Cost Savings:** 120,000 PLN/year

## Project Phases

- [x] **Phase 1:** Planning & Design (2-3 days) - **IN PROGRESS**
- [ ] **Phase 2:** Environment Setup (2-3 days)
- [ ] **Phase 3:** High Availability (3-4 days)
- [ ] **Phase 4:** Backup & Recovery (2-3 days)
- [ ] **Phase 5:** Security Implementation (2-3 days)
- [ ] **Phase 6:** Monitoring & Automation (2-3 days)
- [ ] **Phase 7:** Performance Tuning (2-3 days)
- [ ] **Phase 8:** Documentation & Presentation (2-3 days)

## Author

**[Jakub Kubalski]**  

##  License

This is a portfolio/demonstration project.

---

*Last Updated: 2025-10-22*
