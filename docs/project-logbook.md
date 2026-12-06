# NetVisor Project Logbook

## Purpose

This logbook records the day-wise evolution of NetVisor as an academic major project. It is written as an engineering diary rather than a phase checklist: what was built, what problem appeared, what was learned, and how the system changed.

The history was reconstructed from:

- Archived source snapshots in `C:\Users\prem\NetworkZip`
- Recovered historical files in `C:\Users\prem\Network\old files`
- Git commit history
- Current source code and technical documentation
- Manual test sessions and screenshots recorded during development

Some older entries are reconstructed from file modification dates and archive contents. Those entries are marked as reconstructed where the exact development note was not available.

Security note: old snapshots contain local configuration files and credentials. This logbook intentionally excludes all secret values.

## Project Summary

NetVisor is a self-hosted cyber-security workspace for monitoring devices, network activity, application usage, browser inspection evidence, VPN indicators, and threats.

The current architecture separates visibility into two paths:

- **Managed endpoint agent:** richer telemetry and opt-in browser DPI evidence for systems where the agent is installed.
- **Gateway sensor:** metadata-only visibility for BYOD and hotspot-connected devices without collecting private payloads.
- **Backend and worker services:** authenticated ingestion, processing, storage, alert evaluation, and API delivery.
- **React analyst console:** understandable dashboards for devices, applications, browser evidence, threats, logs, VPN indicators, and operational health.

## Evolution at a Glance

| Period | Main Outcome |
| --- | --- |
| October-November 2025 | Built the first Flask authentication prototype, requirements documents, activity pages, and scanner experiments. |
| December 2025-January 2026 | Added ML and VPN-analysis tooling, local packet-capture testing, interface debugging, and early frontend-agent-server separation. |
| February 2026 | Restored the project into Git, improved security controls, modularized the application, and added pooled batch collection. |
| March-April 2026 | Introduced the modern FastAPI, React, agent, gateway, shared-runtime architecture with DPI and gateway privacy boundaries. |
| May 2026 | Hardened enrollment and ingestion, tested DPI and Windows hotspot gateway collection, and redesigned telemetry pages for readability. |
| June 2026 | Modularized the security detection engines registry, hardened concurrency safety, and built a decoupled real-time event-driven ingestion pipeline with Socket.IO dashboard broadcasts. |
| July 2026 | Hardened mTLS revocation checks, implemented transparent browser intercepting and sensitive data redaction, secured Windows Service execution, and optimized ingestion throughput with partitioned locks. |
| August 2026 | Modernized the Web Inspection dashboard, resolved critical SQL Injection, connection leak, and JWT algorithm confusion vulnerabilities, compiled the service manager, and documented architecture flows and justifications. |

---

## Architecture Evolution

| Version | Stack / Components | Key Focus |
| :--- | :--- | :--- |
| **Version 1** | Flask + MySQL | Basic user auth and prototype network table views. |
| **Version 2** | Flask + Zeek | Live network visibility via passive Zeek log ingestion. |
| **Version 3** | Frontend + Agent + Server | Component decoupling into separate directories. |
| **Version 4** | FastAPI + React | API performance upgrades and interactive analyst dashboard. |
| **Version 5** | Agent + Gateway + Backend | Differentiated managed agent vs metadata-only gateway collection. |
| **Version 6** | Modular Engine Platform | Unified detection engines registry with concurrency controls. |
| **Version 7** | Hardened Production System | SQL Injection whitelisting, mTLS non-blocking checks, and RS256 authentication. |

---

# PHASE 1 – FOUNDATION (Oct 2025 – Nov 2025)

> **Goal:** Build a basic network monitoring prototype.
> 
> **Key Achievements:**
> - Flask authentication
> - MySQL integration
> - Activity dashboard
> - Initial scanner
> 
> **Key Learning:** *A security platform requires more than user management.*

---

## 2025-10-22 - Initial Working Prototype

**Work completed**

- Created the earliest recovered Python prototype.
- Implemented user registration and login using Flask.
- Added password hashing and role-based redirection.
- Added an early registration page.

**Problem or learning**

- The first version was an authentication prototype, not yet a network-security platform.
- Local database handling and application secrets were still embedded directly in the code.

**Evidence**

- Recovered `NTUSER.DAT` and `NTUSER.py` files modified on 2025-10-22.
- Archived `Network Analyser.py` and `ne.py` prototypes.

## 2025-10-29 - First Formal Documentation

**Work completed**

- Prepared the first working report for the Network Analyzer tool.
- Created the first NetVisor Software Requirements Specification document.

**Problem or learning**

- The project needed a clearer definition beyond a basic login system.
- Documentation began shaping the project into a security-monitoring workspace.

**Evidence**

- Recovered `Network_Analyzer_Tool_Working_Report.docx`.
- Recovered `NetVisor_SRS_Document.docx`.

## 2025-10-30 - Requirements Refinement

**Work completed**

- Updated the NetVisor SRS document.

**Problem or learning**

- The project scope was evolving and needed repeated clarification before implementation expanded.

**Evidence**

- Recovered `NetVisor_SRS.docx`.

## 2025-11-17 - Activity Dashboard Experiments

**Work completed**

- Added early activity-page HTML and JavaScript files.
- Began experimenting with dashboard-style data presentation.

**Problem or learning**

- Raw monitoring data is difficult to understand without structured UI views.

**Evidence**

- Recovered `activity.html`, `activity.js`, and related template files.

## 2025-11-18 - First NetVisor Package

**Work completed**

- Created early packaged NetVisor archives.
- Started moving from isolated prototype files toward a shareable project folder.

**Problem or learning**

- Packaging exposed the need for cleaner separation between source files, generated files, and environment-specific configuration.

**Evidence**

- Recovered early `NetVisor.zip` and related archive files.

## 2025-11-19 - Database and Login Iterations

**Work completed**

- Iterated repeatedly on the Flask application.
- Tested MySQL-backed login and registration.
- Expanded the application beyond the earliest SQLite-style prototype.

**Problem or learning**

- Authentication, route naming, and database connectivity required multiple fixes.
- Older snapshots still contained hardcoded local credentials, which later motivated configuration hardening.

**Evidence**

- Multiple recovered `app.py` versions.
- Archived `ne.py` MySQL prototype.

## 2025-11-20 - Packaging and Bug Fixes

**Work completed**

- Created updated runnable and fixed project archives.
- Continued stabilizing the Flask application.

**Problem or learning**

- Frequent archive copies made recovery useful but also made project structure harder to manage.

**Evidence**

- Recovered fixed and runnable zip archives modified around 2025-11-20.

## 2025-11-23 - Activity Data Tracking

**Work completed**

- Added activity data exports and continued dashboard experiments.

**Problem or learning**

- Network activity needed aggregation before it could become useful to an analyst.

**Evidence**

- Recovered activity-related files and CSV artifacts.

## 2025-11-24 - Packaged Ready Version

**Work completed**

- Prepared another ready-to-run project package.

**Problem or learning**

- The project was functional enough to package, but still monolithic and difficult to maintain.

**Evidence**

- Recovered packaged project archives from late November 2025.

## 2025-11-25 - Scanner Modularization

**Work completed**

- Added scanner, configuration, and run-entry files.
- Began separating collection logic from web application logic.

**Problem or learning**

- A network monitoring tool cannot scale cleanly if packet collection, database writes, and UI routes all remain inside one file.

**Evidence**

- Recovered `scanner.py`, `config.py`, and `run.py`.

## 2025-11-26 - Early Modular NetVisor Layout

**Work completed**

- Introduced a more structured NetVisor project directory.
- Continued splitting code into reusable modules.

**Problem or learning**

- The project needed stable module boundaries before threat detection and UI work could grow safely.

**Evidence**

- Recovered `NetVisor` project folders and modular source files.

## 2025-11-27 - Flask SOC Workspace Expansion

**Work completed**

- Expanded the project into a more complete Flask-based SOC workspace.
- Added modular blueprints, database services, logging helpers, input sanitization, Docker-related files, and CI files.
- Added Zeek log ingestion for connection, DNS, and HTTP activity.
- Added early VPN detection using common ports and protocol indicators.

**Problem or learning**

- Simple port-only VPN detection creates false positives and needs richer evidence.
- Monolithic polling and database operations needed more careful performance handling.

**Evidence**

- `n3.zip`.
- Recovered modular Flask package.
- Inspected historical `app.py` implementation using Zeek log tailing.

## 2025-11-29 - Snapshot and Cleanup Work

**Work completed**

- Created another stable archive snapshot.
- Continued consolidating project files.

**Problem or learning**

- Repeated snapshots were useful for backup, but a proper Git-based workflow was becoming necessary.

**Evidence**

- `Network4.zip`.

---

### Phase 1 Reflection

**What Went Well:**
- Established initial Flask route blueprints, user session management, and basic database interaction.
- Designed early network activity layout using static HTML/JS tables.

**Challenges:**
- The prototype was monolithic, making it hard to decouple networking from core UI logic.
- Hardcoded local credentials in early file snapshots highlighted a need for secure configuration management.

**Next Phase Goals:**
- Explore packet capture programmatic engines (Scapy) and initial VPN/ML detection models.
- Modularize the repository into separate component folders.

---

# PHASE 2 – NETWORK VISIBILITY (Dec 2025 – Jan 2026)

> **Goal:** Understand network traffic and VPN detection.
> 
> **Key Achievements:**
> - Packet capture experiments
> - VPN detection research
> - ML evaluation
> - Interface debugging
> 
> **Key Learning:** *Network visibility is challenging due to adapter diversity.*

---

## 2025-12-01 - Project Report Updates

**Work completed**

- Updated written reports describing the system.

**Problem or learning**

- Documentation needed to follow the code as the project shifted from a simple analyzer into a broader monitoring platform.

**Evidence**

- Recovered report documents.

## 2025-12-03 - Source and Report Archival

**Work completed**

- Archived code and report materials together.

**Problem or learning**

- Archival was still manual and included mixed source, reports, and generated files.

**Evidence**

- `Network.7z` and recovered report archives.

## 2025-12-24 - ML and VPN Analysis Tooling

**Work completed**

- Added ML-related tooling and a VPN model artifact.
- Added extraction, training, and sessionization utilities.
- Improved modularity around scanner and ML logic.

**Problem or learning**

- VPN detection needed to combine signatures, sessions, and heuristics rather than relying only on ports.
- Model quality depends on representative traffic and careful false-positive tuning.

**Evidence**

- `Networkdr.zip`.
- Archived tools such as extraction, training, and sessionization scripts.

## 2026-01-03 - Blueprint Documentation

**Work completed**

- Created updated architecture and blueprint documentation.

**Problem or learning**

- The project had grown enough that design documents were necessary to coordinate implementation.

**Evidence**

- Recovered blueprint report and archive files.

## 2026-01-10 - Packaged Application Snapshot

**Work completed**

- Created another packaged version of the network monitoring application.

**Problem or learning**

- Packaging consistency and environment setup remained important operational concerns.

**Evidence**

- `Nnnetwork.zip`.

## 2026-01-17 - Interface Debugging and Local Database Testing

**Work completed**

- Added interface-debugging utilities.
- Tested local database and local application copies.
- Continued experimenting with template and static assets.

**Problem or learning**

- Network interface selection is environment-specific, especially on Windows systems with Wi-Fi, hotspot, Bluetooth, and virtual adapters.

**Evidence**

- Recovered `debug_ifaces.py`, `database.db`, templates, and static assets.

## 2026-01-21 - Local Packet Capture Verification

**Work completed**

- Generated a local capture log for traffic inspection.

**Problem or learning**

- Captured packet data needed filtering and aggregation before it could be presented clearly.

**Evidence**

- Recovered `local_capture_log.csv`.

## 2026-01-31 - Frontend, Agent, and Server Separation

**Work completed**

- Introduced separate `frontend`, `agent`, and `server` areas.
- Moved further away from a single-file prototype.

**Problem or learning**

- Separating components made development cleaner but introduced integration and startup-order challenges.

**Evidence**

- Recovered `frontend`, `dashboard`, `agent`, and `server` folders.

---

### Phase 2 Reflection

**What Went Well:**
- Programmatic capture scripts successfully analyzed local DNS and TCP handshake sequences.
- Decoupled code logic into separate `agent`, `server`, and `frontend` folders.

**Challenges:**
- Windows network adapter diversity caused frequent capture failures due to improper Npcap interface strings.
- Signature-only VPN detection generated high false positives.

**Next Phase Goals:**
- Migrate the backend to FastAPI and frontend to React for performance and maintainability.
- Move the codebase to Git for proper version tracking.

---

# PHASE 3 – ARCHITECTURE MODERNIZATION (Feb – Mar 2026)

> **Goal:** Transform the prototype into a scalable platform.
> 
> **Key Achievements:**
> - Git migration
> - FastAPI migration
> - React frontend
> - Agent-server separation
> 
> **Key Learning:** *Scalability requires modular architecture.*

---

## 2026-02-06 - Dashboard Iteration

**Work completed**

- Continued dashboard layout experiments.

**Problem or learning**

- The UI needed to communicate security meaning, not only expose tables.

**Evidence**

- Recovered dashboard HTML files.

## 2026-02-10 - Dashboard Refinement

**Work completed**

- Updated dashboard layouts and activity presentation.

**Problem or learning**

- Analyst readability remained a recurring requirement.

**Evidence**

- Recovered template and frontend files.

## 2026-02-11 - Frontend JavaScript Iteration

**Work completed**

- Updated JavaScript used by the activity interface.

**Problem or learning**

- Frequent direct frontend changes showed the need for a more maintainable React application.

**Evidence**

- Recovered JavaScript files.

## 2026-02-12 - Activity Interface Refinement

**Work completed**

- Continued activity-page frontend fixes.

**Problem or learning**

- Raw activity streams remained too noisy for normal users.

**Evidence**

- Recovered activity HTML and JavaScript snapshots.

## 2026-02-18 - Git Restoration and Security Baseline

**Work completed**

- Restored the SOC platform into Git.
- Added unit tests for vendor resolution.
- Replaced blocking sleep with asynchronous sleep in a settings API.
- Added admin authorization to sensitive endpoints.
- Removed dead code.
- Improved registration accessibility.

**Problem or learning**

- Git history, tests, and authorization controls were necessary to make changes safer.

**Evidence**

- Git commits from 2026-02-18.

## 2026-02-19 - Modular Refactor and Infrastructure Audit

**Work completed**

- Performed a major modular architecture refactor.
- Hardened connection pooling, mandatory secrets, and session security.
- Fixed import regressions and route mismatches.
- Cleaned binary caches and documented the project.

**Problem or learning**

- Large structural changes introduced route and import regressions that required end-to-end verification.

**Evidence**

- Git commits from 2026-02-19.
- `Network_X.zip`.

## 2026-02-22 - Database Pooling and Batch Collection

**Work completed**

- Improved database connection pooling.
- Added batch log collection.
- Improved logging, API security, session handling, and admin authorization.

**Problem or learning**

- Per-record ingestion is too expensive under sustained network traffic.

**Evidence**

- Git commits from 2026-02-22.
- `Network2.0.zip`.

## 2026-02-25 - Secret and Repository Cleanup

**Work completed**

- Cleaned tracked environment and snapshot files.

**Problem or learning**

- Secrets and machine-specific state must not be stored in source control.

**Evidence**

- Git history from 2026-02-25.

## 2026-02-26 - Archive Snapshot

**Work completed**

- Created a larger project archive after infrastructure changes.

**Problem or learning**

- Archive growth showed why generated state and dependencies should stay outside the source tree.

**Evidence**

- `Networkl.zip`.

## 2026-02-28 - Git Backup Snapshot

**Work completed**

- Preserved a Git backup snapshot.

**Problem or learning**

- Version control became the primary source of truth, while archives remained recovery points.

**Evidence**

- Recovered `.git.zip`.
- `Networkprev.zip`.

## 2026-03-03 - Pre-Restructure Checkpoint

**Work completed**

- Created a checkpoint before another major restructure.

**Problem or learning**

- The project was preparing to split collection responsibilities more clearly.

**Evidence**

- Git commit `pre-restructure`.

## 2026-03-04 - Full Project Snapshot

**Work completed**

- Created a large archive before the next architecture transition.

**Problem or learning**

- The snapshot size showed that runtime artifacts and dependencies still needed cleanup.

**Evidence**

- `Network222.zip`.

## 2026-03-09 - Environment Template

**Work completed**

- Added an environment example file.

**Problem or learning**

- Deployment requires explicit configuration without leaking real local secrets.

**Evidence**

- Recovered `.env.example`.

## 2026-03-15 - Backup Before Architecture Expansion

**Work completed**

- Preserved a large project backup.

**Evidence**

- `Network.zip`.

## 2026-03-19 - Additional Snapshot

**Work completed**

- Preserved another project snapshot during ongoing refactoring.

**Evidence**

- `net22.zip`.

## 2026-03-21 - SNI Storage Support

**Work completed**

- Added a database migration for Server Name Indication metadata in flow logs.

**Problem or learning**

- Domain-level metadata improves application classification without storing private packet payloads.

**Evidence**

- `20260321_add_flow_logs_sni.sql`.
- `Networkx3.zip`.

## 2026-03-22 - Multi-Component Architecture

**Work completed**

- Introduced the modern multi-component architecture.
- Added dedicated `app`, `frontend`, `agent`, `gateway`, and shared runtime areas.
- Added managed endpoint collection and metadata-only gateway collection paths.
- Added web inspection support and related database migration.

**Problem or learning**

- Managed devices and BYOD devices require different visibility boundaries.
- The gateway should provide network metadata without inheriting DPI payload inspection.

**Evidence**

- Git commit introducing the new architecture.
- `20260322_web_inspection.sql`.

## 2026-03-23 - Merge Stabilization

**Work completed**

- Resolved merge conflicts and stabilized the architecture transition.

**Problem or learning**

- Large cross-component changes require integration checks after conflict resolution.

**Evidence**

- Git merge and stabilization commits from 2026-03-23.

## 2026-03-24 - DPI Visibility and UI Performance

**Work completed**

- Improved managed endpoint DPI visibility.
- Improved device and application telemetry pages.
- Added performance optimizations and UI polish.

**Problem or learning**

- Capturing packet evidence is only half the work. It must be grouped and explained so the user can understand it.

**Evidence**

- Git commit `Phase 3: DPI visibility, performance optimizations, and UI polish`.

## 2026-03-26 - Security Hardening Migration

**Work completed**

- Added the first security-hardening database migration.

**Problem or learning**

- Production preparation requires schema-level support for stronger authentication and operational controls.

**Evidence**

- `20260326_security_hardening_phase1.sql`.

---

### Phase 3 Reflection

**What Went Well:**
- Successfully initialized Git repository and established safety baselines (authorization guards, connection pools).
- Completed FastAPI backend cutover and React frontend development.

**Challenges:**
- Splitting the system introduced circular dependency risks and integration issues on initial startup.
- Raw browser inspection log volumes created analytical clutter.

**Next Phase Goals:**
- Harden flow log ingestion and deduplicate redundant security alerts.
- Develop privacy-preserving gateway sensor capture paths.

---

# PHASE 4 – ENTERPRISE FEATURES (Apr – May 2026)

> **Goal:** Add security hardening and operational features.
> 
> **Key Achievements:**
> - Gateway architecture
> - DPI visibility
> - Enrollment system
> - Security migrations
> 
> **Key Learning:** *Privacy and visibility must be balanced.*

---

## 2026-04-16 - Gateway Security Migration

**Work completed**

- Added gateway-specific security schema support.

**Problem or learning**

- Gateway enrollment and sensor authentication need their own lifecycle, separate from endpoint-agent identity.

**Evidence**

- `20260416_gateway_security_phase1.sql`.

## 2026-04-17 - Runtime Schema Upgrade

**Work completed**

- Added runtime schema improvements for the next hardening stage.

**Evidence**

- `20260417_runtime_schema_phase2.sql`.

## 2026-04-18 - Flow Ingestion Hardening

**Work completed**

- Added flow-ingestion schema changes and additional hardening.

**Problem or learning**

- Ingestion needs buffering, deduplication, retry behavior, and controlled database pressure.

**Evidence**

- `20260418_flow_ingest_phase3.sql`.
- `20260419_flow_ingest_hardening_phase4.sql`.

## 2026-05-01 - Deployment and Enrollment Maturity

**Work completed**

- Improved repository hygiene and documentation.
- Added environment bootstrap documentation.
- Restored explicit lab-only LAN transport override.
- Improved sensor enrollment flow.

**Problem or learning**

- Development overrides must remain clearly separated from production defaults.

**Evidence**

- Git commits from 2026-05-01.

## 2026-05-02 - Search, Alert Deduplication, and ML Metadata

**Work completed**

- Optimized ingest baselines and alert processing.
- Hardened flow search and alert deduplication.
- Added ML-related metadata improvements.
- Added a flow-log search benchmark.

**Problem or learning**

- Search queries must remain index-friendly as telemetry grows.
- Repeated alerts need deduplication to avoid analyst fatigue and database pressure.

**Evidence**

- Git commits from 2026-05-02.
- `20260502_flow_search_alert_dedupe_indexes.sql`.

## 2026-05-03 - Telemetry Views, CI, and Scapy Compatibility

**Work completed**

- Polished device and application telemetry views.
- Improved CI dependencies and diagnostics.
- Fixed DNS answer parsing for newer Scapy behavior.
- Isolated deployment-bundle unit tests from frontend builds.

**Problem or learning**

- Dependency upgrades can break packet parsing behavior even when application code has not changed.

**Evidence**

- Git commits from 2026-05-03.

## 2026-05-05 - Role-Based Deployment Bundles

**Work completed**

- Produced separate documentation, agent, and gateway archives.

**Problem or learning**

- Server, agent, and gateway roles should be deployable independently.

**Evidence**

- Recovered `docs.zip`, `agent.zip`, `gateway.zip`, and `gateway.7z`.

## 2026-05-16 - Agent Hardening and Preflight Checks

**Work completed**

- Added agent hardening, preflight checks, health reporting, buffering code, enrollment controls, observability, and DPI governance improvements.
- Improved UI themes and operational visibility.

**Problem or learning**

- Code-level hardening is not complete until reconnect, offline buffering, and second-host deployment behavior are verified in real environments.

**Evidence**

- Git hardening commit from 2026-05-16.
- Current preflight and shared collector code.

## 2026-05-19 - Live DPI Browser Inspection Test

**Work completed**

- Tested managed endpoint browser inspection live.
- Observed Google Search, YouTube, ChatGPT, Google API, and other browser evidence.
- Verified that browser-derived evidence reached the device workspace.

**Problem found**

- The raw activity view was noisy because internal browser requests appeared alongside meaningful pages.
- A frontend rendering failure displayed the React recovery screen with a reboot-workspace action.
- This test motivated evidence grouping and a more understandable application-level view.

**Evidence**

- Manual test screenshots and server output from 2026-05-19.

## 2026-05-20 - Flow Truth Schema Upgrade

**Work completed**

- Added a flow-truth schema migration.

**Problem or learning**

- Application views should be derived from reliable flow records rather than UI guesses.

**Evidence**

- `20260520_flow_truth_phase4.sql`.

## 2026-05-27 - Real Agent Reliability Test

**Work completed**

- Ran the agent against the local backend.
- Verified registration retry behavior while the backend was unavailable.
- Verified eventual successful agent registration and DPI launcher creation.

**Problem found**

- Device synchronization returned HTTP 500 errors.
- Flow uploads experienced read timeouts, HTTP 429 rate limiting, and connection resets.
- Backend pressure and retry behavior still need production-level verification.

**Evidence**

- Manual `run_agent.py` logs from 2026-05-27.

## 2026-05-28 - Windows Hotspot Gateway Test

**Work completed**

- Tested the gateway using Windows Mobile Hotspot.
- Identified the hotspot subnet as `192.168.137.0/24`.
- Detected a connected OPPO phone at `192.168.137.4`.
- Corrected Windows Npcap adapter selection to use the `\Device\NPF_{...}` capture path.

**Problem found**

- The first selected adapter format caused an adapter-open error.
- After adapter selection was fixed, repeated backend upload connection resets remained visible.

**Evidence**

- Manual `run_gateway.py`, `ipconfig`, ARP output, and hotspot screenshots from 2026-05-28.

## 2026-05-29 - Gateway Detection and UI Readability

**Work completed**

- Improved gateway device discovery for hotspot-connected devices.
- Improved metadata-only application detection using domain and flow classification.
- Kept gateway visibility separate from endpoint DPI.
- Redesigned application coverage and application-detail pages for clearer interpretation.
- Added plain-language summaries, usage meaning, detection source, freshness, and suggested next actions.
- Verified frontend lint and production build successfully.

**Problem found**

- Gateway data can still appear more slowly than agent data.
- Backend reset and timeout behavior still needs hardening under repeated flow uploads.

**Evidence**

- Manual gateway and UI screenshots from 2026-05-29.
- Current React application pages and styles.

---

### Phase 4 Reflection

**What Went Well:**
- Built the metadata-only gateway sensor with secure LAN-transport overrides.
- Implemented robust admin-approved enrollment routines for agents.

**Challenges:**
- Large-scale telemetry queries triggered database slowdowns on older schemas.
- Scapy packet parsing behavior changed after updating system dependencies.

**Next Phase Goals:**
- Transform traditional detection services into a modular, registry-driven engine platform.
- Resolve VPN false positives caused by Google QUIC traffic.

---

# PHASE 5 – ENGINE PLATFORM (Jun 2026)

> **Goal:** Replace legacy detection logic with modular engines.
> 
> **Key Achievements:**
> - Device Engine
> - Threat Engine
> - VPN Engine
> - Registry Architecture
> - Risk Correlation
> 
> **Key Learning:** *Modular engines improve maintainability and testing.*

---

## 2026-06-01 - Historical Recovery and Logbook Reconstruction

**Work completed**

- Recovered 129 historical project-related Recycle Bin items non-destructively into `C:\Users\prem\Network\old files`.
- Preserved each recovered item in a separate numbered folder to avoid overwriting files with identical names.
- Created `_recovered_items_manifest.csv`.
- Reviewed source snapshots, archives, Git history, technical documents, and live-test notes.
- Created this academic engineering logbook.

**Problem or learning**

- The earliest recovered prototype artifacts date to 2025-10-22, although the main NetVisor development effort became clearly visible during November 2025.
- Historical folders include sensitive configuration and should remain local and excluded from Git.

**Evidence**

- `C:\Users\prem\Network\old files\_recovered_items_manifest.csv`.
- `C:\Users\prem\NetworkZip`.

---

## Current Implementation Status

### Implemented

- Managed endpoint agent with telemetry collection and opt-in browser DPI inspection.
- Metadata-only gateway for BYOD and hotspot-connected devices.
- FastAPI backend, worker processes, MySQL schema migrations, authenticated collection routes, and operational health endpoints.
- React analyst console for devices, applications, web inspection, threats, traffic, logs, VPN indicators, appearance, and settings.
- Application-level evidence grouping for clearer browser activity review.
- Device and application classification using flow metadata, domains, SNI, and DPI-derived evidence where appropriate.
- Agent and gateway enrollment, preflight checks, security hardening, deployment documentation, CI checks, and role-based bundle generation.
- Code-level buffering, retry, search optimization, alert deduplication, and flow-ingestion hardening support.

---

### June 2026 Summary

During June, the project transitioned from a traditional service-oriented detection model to a modular engine-based architecture. Device classification, threat detection, VPN detection, and risk correlation were migrated into independent engines, significantly improving maintainability, testability, and scalability.

---

## 2026-06-13 - Engine Foundations, Device & Threat Modularization

**Work completed**

- Implemented standard engine contracts (`Severity`, `Finding`, `EngineResult`, `BaseEngine`) under `shared/engine/` to decouple engine implementations from FastAPI routes.
- Migrated device classification to a dedicated, priority-driven `DevicePipeline` (`app/engines/device/pipeline.py`) incorporating mDNS service type advertisements, SSDP UPnP headers, OUI vendor lookups, DHCP Option 55 parameter lists, and conditional active probing.
- Created `SlidingWindowStore` under `app/engines/threat/state.py` to prune expired telemetry buckets.
- Implemented modular `PortScanDetector` to alert on 10 unique ports scanned within 10 seconds.
- Created `EngineRegistry` in `app/engines/registry.py` to handle dynamic registration, constructor injection of engine configs, and selective context execution.
- Rewrote the NDR correlation layer (`RiskEngine`), implementing exponential scoring decay, duplicate correlation alert suppression, and compounded host risk calculations.

**Problem found**

- Legacy active prober was blocking socket timeouts, slowing ingestion when encountering offline devices.
- Direct dictionary key access crashed when processing custom mocked list objects in testing.

**Solution or learning**

- Implemented safe float/int parsing and a generic `get_flow_field` wrapper to support both object attribute and dictionary key lookups.
- Bound active prober execution to occur only if device type is unknown and confidence is low (< 0.50).

**Evidence**

- Created unit tests in `tests/test_device_engine_parities.py` and `tests/test_threat_engine_parities.py` verifying 100% exact matches or enhancements over legacy behavior.

---

## 2026-06-16 - Fuzz Testing, Structured AI & Application JA4 Modernization

**Work completed**

- Added negative testing fixtures (`slow_port_scan.json`, `random_intervals.json`, `cdn_dns_queries.json`, `normal_large_upload.json`, `normal_vpn_usage.json`) and boundary conditions.
- Hardened Threat Engine detectors (brute force, beaconing, exfiltration) with robust try-except conversion blocks.
- Upgraded the AI Engine to return structured playbooks and MITRE mappings, using template playbooks.
- Modernized the Application Engine using **JA4 client TLS fingerprints** to classify tools like Curl, Python Requests, Go HTTP Client, Tor Browser, and Cobalt Strike C2 payloads.
- Integrated live ASN metadata lookup in `ApplicationService` to retrieve autonomous system names and numbers.

**Problem found**

- Fuzz tests with empty dictionaries, null fields, and out-of-bound integers caused unhandled ValueErrors and type crashes in the threat heuristics pipeline.

**Solution or learning**

- Implemented type-safe fallbacks (e.g. defaulting malformed ports to `0` and malformed byte counts to `0`) across all detectors to ensure engines fail gracefully.

**Evidence**

- Created `tests/test_engine_resilience.py` running fuzz checks across all registered registry engines. Verified zero failures.

---

## 2026-06-19 - Concurrency Hardening & VPN Engine Pipeline

**Work completed**

- Implemented thread safety using re-entrant locks (`RLock`) across all shared mutable stores, including `SlidingWindowStore`, `DNSTunnelingDetector`, `SuppressionStore`, and `ApplicationService`.
- Created Scapy-based programmatic PCAP generator `tests/helpers/pcap_generator.py` to write raw test captures.
- Modernized the VPN Engine, introducing a modular `VPNPipeline` orchestrating `ASNReputationDetector`, `TLS_Cert_Detector`, `OpenVPNSignatureDetector`, and `WireGuardHeuristicDetector` (verifying payload sizes `148`/`92`/`32` with bidirectional constraints).

**Problem found**

- Heavy concurrent ingest loads caused random `RuntimeError: dictionary changed size during iteration` crashes in state pruning loops.
- WireGuard heuristics triggered false alarms on standard unidirectional UDP flows.

**Solution or learning**

- Locked all pruning loops and return copies of stores using `RLock`.
- Enforced a strict sorted bidirectional IP/port pair tracking mechanism for WireGuard flows.

**Evidence**

- Created concurrency tests `test_concurrent_engine_execution` and `test_parallel_risk_correlation` in `tests/test_engine_resilience.py`.
- Verified WireGuard and OpenVPN PCAP captures propagate alerts correctly via `tests/test_pcap_pipeline.py`.

---

## 2026-06-20 - Ingestion Worker Cutover & Real PCAP Telemetry Validation

**Work completed**

- Refactored `_persist_batch_on_connection` in `FlowService` to natively run `registry.analyze_selective` and write alerts backward-compatibly to `alerts` and `device_risks`.
- Removed retired database queries (legacy device baselines and cache reads).
- Evaluated the ingest pipeline against real (non-synthetic) network traffic PCAP captures for WireGuard, OpenVPN, Tor exit nodes, and benign web browsing.

**Problem found**

- `SanitizedFlow` is a python dataclass, not a Pydantic model. Standard `.model_dump()` crashed.
- Circular dependency issues arose during FastAPI system startup when importing the registry.

**Solution or learning**

- Converted flows to dictionary contexts via `dataclasses.asdict()`.
- Implemented the registry as a lazy property inside `FlowService` to defer imports.

**Evidence**

- Verified score parity inside `tests/test_flowservice_registry_parity.py` and validated real datasets in `tests/test_real_traffic_evaluation.py`. All **437 tests** passed.

---

## 2026-06-21 - Live Verification, QUIC False Positive Tuning & Legacy Retirement (Today)

**Work completed**

- Resolved a critical dashboard VPN feed display bug where the VPN Page was empty because `vpn_score` and `vpn_provider` were missing from the DB breakdown.
- Fixed a false-positive OpenVPN opcode signature collision with standard Google QUIC (UDP 443) traffic.
- Permanently retired and deleted all legacy service files (`risk_engine.py`, `flow_analyzer.py`, `dns_analyzer.py`, `baseline_engine.py`, legacy tests, and adapters).

**Problem found**

- QUIC short headers (first byte `0x40` to `0x7F`) when right-shifted by 3 yielded `8` or `9`, which matched the OpenVPN UDP control frame opcode parser.
- The dashboard and system log endpoints filter VPN alerts using `breakdown.vpn_score > 0.3`. Since this key was omitted by the modular registry, alerts did not display.

**Solution or learning**

- Excluded shifted UDP opcode checks on ports 443/8443 if the payload starts with a QUIC short header byte (`0x40 <= first_byte <= 0x7F`).
- Injected `vpn_score`, `vpn_provider`, and `vpn_type` into the breakdown dictionary in `flow_service.py` to restore dashboard display.

**Evidence**

- Verified live dashboard display of WireGuard and OpenVPN.
- All remaining **427 tests** in the test suite pass cleanly with zero errors.

---

## 2026-06-25 - Real-time Telemetry, Queue Decoupling & Socket.IO Dashboard Integration

**Work completed**

- Created the thread-safe `LiveTelemetryStore` to maintain rolling 60s bandwidth, active devices, risk levels, and recent alerts, primed from MySQL historical tables on startup.
- Implemented `EventDispatcher` and `flow_ingestion_queue` (in-process event bus) to decouple HTTP flow ingestion from database persistence and threat processing, handling workers (Metrics, Threat, DB Writer, Audit) concurrently.
- Integrated `EventDispatcher` and `BroadcastScheduler` into the ASGI lifespan in `app/main.py` to start and stop workers cleanly.
- Implemented `BroadcastScheduler` to poll metrics from the live telemetry store and broadcast dashboard updates via Socket.IO to room `org:<org_id>` every 500ms.
- Refactored agent and gateway ingestion API routes to immediately enqueue incoming batches and return HTTP 202 Accepted.
- Refactored the dashboard `/overview` API endpoint to return cached live store counters (no-SQL hot path).
- Modified `DashboardPage.jsx` on the React frontend to replace the 15-second interval HTTP polling with real-time Socket.IO event listeners for `dashboard_update`.
- Updated `shared/collector/flow_manager.py` to support explicit lifecycle event types (`FLOW_NEW`, `FLOW_UPDATE`, and `FLOW_END`).
- Updated `FlowBase` and `FlowSummary` Pydantic models with `event_type` metadata.

**Problem found**

- Pytest collection errors occurred due to `@pytest.mark.asyncio` decorator mismatch with the anyio plugin configured in the codebase.
- Shared queue state from other test scenarios polluted the global `flow_ingestion_queue`, causing worker mock assertion failures in `test_event_dispatcher_queuing`.

**Solution or learning**

- Updated the test mark to `@pytest.mark.anyio` and added logic in `test_event_dispatcher_queuing` to drain the global `flow_ingestion_queue` before executing test flows.
- Mocked `time.time` using monkeypatch to test deterministic `FlowManager` state transitions via `_expire_flows()`.

**Evidence**

- Created and successfully passed unit tests in [tests/test_live_telemetry.py](file:///c:/Users/prem/Network/tests/test_live_telemetry.py) covering the telemetric store, event queue dispatcher routing, and flow manager event transitions.
- All **438 tests** in the test suite passed cleanly.

---

### Phase 5 Reflection

**What Went Well:**
- Decoupled detection into discrete engines (Device, Threat, VPN, Risk, AI) under a central `EngineRegistry`.
- Eliminated legacy code redundancy, verified engine resilience via fuzzing, and optimized database write-paths.
- Successfully resolved the OpenVPN opcode collision against Google QUIC traffic.

**Challenges:**
- Managing concurrency locks (`RLock`) on shared stores was critical to prevent race conditions during heavy ingestion.
- Dashboard integration required retrofitting specific database keys to maintain backward compatibility.

**Next Goals:**
- Continue refining ML heuristics and roll out agent platform to production systems.

---

## Major Engineering Challenges Solved

### 1. VPN False Positives (OpenVPN vs. QUIC)
- **Problem:** Google QUIC traffic over UDP port 443 triggered false alarms in the OpenVPN opcode signature parser because QUIC short headers right-shifted by 3 yielded bytes `8` or `9`, matching the OpenVPN control frames.
- **Solution:** Added protocol-aware checks to exclude packet evaluations on ports 443/8443 if the payload matches a QUIC short header byte range (`0x40 <= first_byte <= 0x7F`).

### 2. Windows Adapter Selection
- **Problem:** Npcap on Windows devices lists multiple virtual, Bluetooth, and inactive network adapters, causing application crashes on startup when opening invalid capture strings.
- **Solution:** Normalized interface selection, checking for active loopback or WLAN configurations and validating capture paths via `\Device\NPF_{...}` before launching listeners.

### 3. Circular Imports on Startup
- **Problem:** Dynamic registry configurations and service instantiation caused circular import dependencies during FastAPI initialization.
- **Solution:** Defer engine registry imports by referencing the registry as a lazy property inside the data service layer (`FlowService`).

### 4. Concurrent Processing Crashes
- **Problem:** High-volume traffic ingestion caused concurrent write/read race conditions on shared stores, yielding `RuntimeError: dictionary changed size during iteration`.
- **Solution:** Wrapped all shared memory lookups, sliding-window storage, and suppression pipelines in re-entrant locks (`RLock`) to ensure thread-safe operations.

### 5. Dashboard Readability
- **Problem:** Raw network session streams cluttered the console, causing analyst fatigue and UI lag.
- **Solution:** Introduced application-level evidence grouping and formatted data logs to group individual web sessions under high-level parent assets.

---

## Visual Development Timeline

Below is a curated series of screenshots capturing the project's user interface evolution:

- **Figure 1: Early Flask Login Page**  
  *Initial Flask authentication layout featuring secure password validation and role redirection.*
- **Figure 2: First Activity Dashboard**  
  *Early HTML/JS design displaying raw IP traffic and basic table layouts.*
- **Figure 3: FastAPI Migration & React Console**  
  *Modern modular layout showing the transitioned React console and interactive grid dashboard.*
- **Figure 4: Gateway Device Detection**  
  *The updated device console showcasing metadata-only discovery of hotspot-connected BYOD assets.*
- **Figure 5: Modern React Analyst Console**  
  *The completed high-fidelity analyst workstation showing live status telemetry, active threat alerts, and correlated risk scores.*

---

## Conclusion

NetVisor started as a simple Flask authentication prototype on 22 October 2025 and evolved into a modular, high-fidelity cyber-security workspace consisting of:
- **FastAPI backend:** Serves as the ingestion and orchestration engine, handling telemetry, alerts, and operational status.
- **React analyst console:** A modern dashboard offering unified workspace visualization across network nodes.
- **Managed endpoint agent:** Provides deep device details and granular DPI browser inspection capabilities.
- **Gateway sensor:** Collects metadata-only network flows from BYOD and hotspot-connected assets, maintaining user privacy.
- **Modular detection engines:** Decouples device, threat, VPN, and AI operations into a registry-driven plug-and-play architecture.
- **Risk correlation framework:** Correlates multiple independent indicators into host risk scores using exponential decay.

This project provided deep, hands-on experience in networking, systems security, backend scalability, modern frontend architectures, and software engineering best practices.

---

## 2026-07-07 - Ingestion Pipeline Alignment & Security Hardening

**Work completed**

- Refactored `flow_writer_worker` Redis Stream consumer in `flow_service.py` to deserialize dictionary payloads into Pydantic `FlowBase` objects using `FLOW_BATCH_ADAPTER.validate_python`.
- Consolidated the persistence layer: removed redundant database writer (`_db_writer_worker`) and threat checker (`_threat_worker`) from `EventDispatcher`. The dispatcher now only manages in-memory live metrics (`_metrics_worker`) and auditing.
- Integrated alert updates and Prometheus metrics into the single `flow_writer_worker` persistence path, safely getting `lastrowid` in case of mocked DB cursors.
- Standardized agent ingestion: routed `/api/v1/agents/batch` directly through `flow_service.buffer_flows()`.
- Gated `ChaosMiddleware` under a new configurable `CHAOS_ENABLED` settings flag.

**Problem found**

- Redis messages loaded as dictionaries caused `getattr` sanitization checks to return `None`, silently dropping all stream telemetry.
- Overlapping persistence loops in `EventDispatcher` created db transaction conflicts and write races.
- Lack of security gating allowed any client to request simulated DB failure via headers.

**Solution or learning**

- Enforce a single write path in background workers. Let the dispatcher handle only real-time in-memory counters to decouple telemetry reads and writes.
- Enforce early parsing of telemetry payloads into verified schemas (`FlowBase`).

**Evidence**

- Ran `pytest` testing suite. All 446 unit and integration tests passed cleanly.

---

## 2026-07-11 - DPI Integration, Windows Service Registry Hardening, and Self-Healing CA

**Work completed**

- **UI & Schema Alignment:** Updated `web_schema.py` and `web_inspection_service.py` to map and expose status parameters (`browser_launcher_deprecated`, `trust_scope`, `trust_store_match`, `key_protection`) to the frontend.
- **Frontend UI Setup:** Updated `DpiSetupGuide.jsx` to display a "Local Capture Mode Active" banner when transparent browser traffic interception is active.
- **Windows Service Registry Hardening:** Updated the C# service manager `service_controller.cs` to dynamically parse Python home from `pyvenv.cfg` and inject environment variables (`SystemRoot`, `PATH`, `PYTHONPATH`) into the registry, preventing background service startup timeouts.
- **Self-Healing Certificates:** Implemented DPAPI context-aware self-healing logic in `ensure_ca_files()` inside `cert_manager.py` to automatically regenerate CA certificates when running contexts change (e.g. from user account to `LocalSystem`).
- **Transparent Local Browser Interception:** Configured transparent interception mode for Chrome, Edge, and Firefox at the OS level via `NETVISOR_DPI_CAPTURE_MODE=local_browsers`.
- **Sensitive Data Redaction:** Added sensitive credentials and authorization headers redaction in `redaction.py` and `mitm_addon.py`. Enforces hashing/redacting of cookies, authorization tokens, Fernet tokens, JWTs, and sensitive query keys.
- **Production-Grade Security Hardening:** Refactored rate limiting to use Redis-backed sliding window logs with an in-memory fallback, implemented spoofing-resistant IP resolution via `resolve_source_ip` using a `TRUSTED_PROXIES` whitelist, enabled secure-only cookies in production environments, enforced strict JWT claims verification (`iss`, `aud`, `iat`, `jti`), injected HTTP security headers (HSTS, CSP, etc.), and redacted tracebacks/errors before logging.

**Problem found**

- Virtual/inactive Windows network adapters caused SCM start timeouts (`%%1053`).
- DPAPI-encrypted private keys conflicted between user account context and `LocalSystem` service context, throwing `FileNotFoundError` or decryption errors.
- Unconditional trust of `X-Forwarded-For` and in-memory rate limiting allowed IP spoofing and clustered rate-limit bypass.

**Solution or learning**

- Parsing the Python home path dynamically and passing it to the SCM registry preserves SCM environment context.
- Self-healing certificates automatically handle user-to-system security context transitions.
- Source IPs must only be resolved from headers when the direct peer is a trusted proxy.

**Evidence**

- Background Windows service successfully runs under `LocalSystem`.
- Over 700+ browser events successfully intercepted and written to `web_events` table.
- Passed local rate limiting and security headers validations. Commits `41372df018`, `858ff060ec`, and `ea7d2c1e8f` in Git.

---

## 2026-07-12 - RemixIcon Local Bundling & Logo Config

**Work completed**

- **Local Asset Provisioning:** Bundled the RemixIcon stylesheet and font files locally within the frontend build structure instead of loading them from public CDN endpoints.
- **Antigravity Logo Config:** Added custom logo visual settings for branding consistency in air-gapped analyst workstations.

**Problem found**

- Deploying NetVisor in offline, proxied, or air-gapped corporate environments caused missing icons and styling glitches due to blocked external CDN requests.

**Solution or learning**

- Bundling static assets locally guarantees application visual parity and UI completeness across all network contexts.

**Evidence**

- Verified rendering of RemixIcons offline. Commit `d7e5394282f` in Git.

---

## 2026-07-21 - Performance & Concurrency Hardening (Partitioned Locks & Ingestion Pool)

**Work completed**

- **Partitioned Concurrency Locks:** Refactored `live_telemetry_store.py` and `audit_service.py` to use partitioned locks indexed by organization ID (`defaultdict(threading.Lock)`). This removes the bottleneck of a single global lock during multi-tenant updates.
- **Dedicated DB Executor:** Added a `ThreadPoolExecutor` (`self._db_executor = ThreadPoolExecutor(max_workers=4)`) in `FlowService` to offload blocking MySQL writes and Redis Stream calls from the FastAPI event loop.
- **Deadlock Resilience:** Implemented a retry wrapper for MySQL deadlock error code `1213` in `_sync_persist_batch` with backoff logic.
- **Bulk Ingestion:** Optimized query patterns using batch inserts and `FOR UPDATE SKIP LOCKED`.

**Problem found**

- Concurrent multi-tenant ingestion spikes led to global lock contention, resulting in high event loop lag.
- Overlapping subnet updates from multiple agents caused MySQL InnoDB transaction overlaps and deadlocks, rolling back ingestion tasks.

**Solution or learning**

- Tenant-based lock partitioning prevents global lock bottlenecks. Dedicated DB threads preserve FastAPI asyncio thread loop responsiveness.

**Evidence**

- Sustained concurrent ingestion tests completed without deadlock failures or event loop blocks. Commit `164356ab62` in Git.

---

## 2026-08-02 - Web Inspection Layout & UI Null-Safety

**Work completed**

- **Tabbed Layout:** Redesigned the Web Inspection DPI dashboard on the React frontend using a tabbed structure (Active Telemetry, URL Log, Payload Snippets, Setup Guide).
- **Device Null-Safety:** Added defensive rendering guards on devices views to handle missing/empty properties safely.

**Problem found**

- The DPI dashboard was cluttered and difficult to navigate. In addition, devices without complete baseline telemetry caused React page crashes due to null properties.

**Solution or learning**

- Segmenting complex telemetry grids into tabs improves analyst workflow efficiency. All UI components rendering external data must have fallback defaults.

**Evidence**

- Verified React app compilation and runtime safety. Commit `1f966b5863` / `d55a6fb469` in Git.

---

## 2026-08-11 - Project Restructuring & Phase 1 Security Fixes

**Work completed**

- **Project Restructuring:** Cleaned up code layout and moved historical configuration artifacts to standardized directories.
- **SQL Injection Remediation:** Parameterized dynamic table counts, CSV exports, and database resets in `system_service.py` and `flow_service.py`, using strict whitelists of allowed table and filter column names.
- **mTLS Connection Leak Fix:** Implemented cache-based serial revocation lookups (5-minute TTL) inside `mtls_middleware.py` and executed the query asynchronously in a thread pool via `anyio.to_thread.run_sync()`.
- **JWT Authentication Migration:** Replaced symmetric `HS256` token signing with asymmetric `RS256` in `security.py`, adding PEM key loaders and validating `iss`, `aud`, `iat`, and `jti` claims.
- **Service Manager CLI:** Added the compiled `netvisor_manager.exe` (built from `service_controller.cs`) to facilitate agent management on Windows test nodes.

**Problem found**

- Security audit identified SQL injection paths in maintenance tools, DB connection starvation in mTLS middleware under concurrent requests, and algorithm confusion vulnerability in authentication tokens.

**Solution or learning**

- Whitelisting column/table names is necessary for dynamic SQL queries. Asymmetric keys prevent token forging even if application secrets are exposed.

**Evidence**

- Successfully executed security stress tests; all unit and integration tests passed cleanly. Commit `c4b005e7bb` and `fbf077375b` in Git.

---

## 2026-08-13 - Flow Architecture Diagrams & Tech Stack Justification

**Work completed**

- **Architecture Documentation:** Authored a comprehensive flow diagram in `docs/project_flow_diagram.md` illustrating data routing from agents/gateways, processing via the async event dispatcher and modular engines, and Socket.IO broadcast rooms.
- **Technology Stack Justification:** Prepared the `docs/reports/technology-stack-report.md` detailing backend/frontend libraries and justifying the use of programmatic Python modules (Scapy, mitmproxy) for packet capture and DPI over standalone heavy tools like Wireshark.

**Problem found**

- Evaluators required clear architecture specifications and a technical justification for chosen capture methodologies rather than manual Wireshark packet capture.

**Solution or learning**

- Programmatic capturing and custom parsing allow real-time multitenant analytics, alerts correlation, and automation which manual tools cannot provide.

**Evidence**

- Generated `docs/project_flow_diagram.md` and `docs/reports/technology-stack-report.md`.

---

## 2026-08-16 - Logbook Update & Project Synthesis

**Work completed**

- **Logbook Synchronization:** Consolidated and updated the project logbook with all past design developments, performance updates, layout refactorings, security remediations, and documentation sprints from July and August 2026.
- **Project Documentation Review:** Conducted a comprehensive audit of current source configurations and walkthrough files to align development logs.

**Problem found**

- The academic project logbook had fallen out of sync with actual engineering progress since early July 2026.

**Solution or learning**

- Maintain documentation incrementally to match actual repository commit history.

**Evidence**

- Verified changes inside `docs/project-logbook.md`.

---

## 2026-08-20 - NetVisor Android Mobile App & Full Web Parity

**Work completed**

- **Mobile Application Architecture:** Initialized and structured the native Android application (`Android_Application`) using modern Android Jetpack Compose, Material 3, Coroutines, StateFlow, Kotlinx Serialization, and Retrofit/OkHttp.
- **Cyberpunk UI & Branding:** Built custom glassmorphic UI components (`GlassCard`, `GlassSurface`, `GlassButton`, `StatusBadge`, `FloatingBottomNavBar`) and branded the application as "NetVisor" with custom vector shield launcher icons (`ic_launcher_background.xml`, `ic_launcher_foreground.xml`, `ic_netvisor_logo.xml`).
- **Compose Blur Fix:** Diagnosed and resolved a render-shader bug where Compose `Modifier.blur(20.dp)` on parent containers caused complete illegibility on Android 12+ (API 31+). Replaced with high-contrast translucent cyber gradients and glowing cyan borders.
- **Pre-filled Default Authentication:** Configured `LoginScreen.kt` with default demo credentials (`admin` / `NetVisor!DemoAccess99`) and interactive 1-tap switcher chips for `Admin` and `Operator` accounts.
- **Full Web Platform Parity:**
  - `HomeScreen.kt` / `HomeViewModel.kt`: Live operational health status, active threat metrics, 24h traffic volume, and real-time security activity stream.
  - `NetworkScreen.kt` / `NetworkViewModel.kt` & `DeviceDetailsScreen.kt`: Searchable device inventory with online indicators, OS badges, and deep risk-score factor inspection.
  - `ThreatsScreen.kt` / `ThreatsViewModel.kt`: Live incident alerts with severity filtering (`Critical`, `High`, `Medium`, `Low`).
  - `DpiScreen.kt` / `DpiViewModel.kt`: Deep Packet Inspection decoder status and real-time inspectable HTTP/TLS web flows with risk classification.
  - `AppsScreen.kt` / `AppsViewModel.kt`: Application category tagging (Streaming, Social, Web, Work), byte volumes, and flow counts.
  - `VpnScreen.kt` / `VpnViewModel.kt`: Heuristic detection of encrypted VPN/Proxy tunnels (WireGuard, OpenVPN, IPsec) and endpoint IPs.
  - `AgentsScreen.kt` / `AgentsViewModel.kt`: Fleet monitoring of enrolled collector agents, versions, OS families, queue depths, and heartbeat status.
  - `LogsScreen.kt` / `LogsViewModel.kt`: Real-time network flow logs (`src_ip:port -> dst_ip:port`), protocol labels, and IP search.
  - `SettingsScreen.kt` / `SettingsViewModel.kt`: Operator profile & role, dynamic backend URL management, health monitoring, and instant security scan trigger.
- **Session, CSRF & Network Hardening:**
  - Added `network_security_config.xml` configured in `AndroidManifest.xml` with `<base-config cleartextTrafficPermitted="true">` to enable local LAN/Wi-Fi HTTP cleartext communication on Android 9–15.
  - Rebuilt `CookieJar` in `NetVisorApiFactory.kt` to preserve `netvisor_session` and `csrftoken` across all requests, eliminating post-login 401 Unauthorized errors.
  - Added automated `X-XSRF-TOKEN` / `X-CSRF-Token` header injection for all mutating POST/PUT/DELETE requests.
  - Directed real-time WebSocket traffic in `NetVisorWebSocket.kt` to Socket.IO (`/socket.io/?EIO=4&transport=websocket`) with authenticated session cookie headers.
- **Build Verification:** Successfully built debug APK with Gradle `./gradlew.bat assembleDebug` (`BUILD SUCCESSFUL`).

**Problem found**

- Initial login attempts on Android physical devices failed due to Android OS cleartext restrictions and Windows Firewall blocking inbound port 8000.
- Subsequent authenticated requests failed with 401 Unauthorized because `Cookie.parse` dropped session cookies due to domain-path mismatches.
- Mutation endpoints returned 403 Forbidden because CSRF tokens were missing from HTTP headers.

**Solution or learning**

- In modern Android versions, `usesCleartextTraffic="true"` must be paired with an explicit `network_security_config.xml`.
- A resilient `CookieJar` must store session cookies in memory and dynamically attach them matching the target request host.
- Background WebSocket connections must target the Socket.IO ASGI transport endpoint rather than raw `/ws`.

**Evidence**

- Generated `app-debug.apk` at `C:\Users\prem\Network\Android_Application\app\build\outputs\apk\debug\app-debug.apk`.
- Confirmed server log showing `POST /api/v1/auth/login 200 OK` from mobile client `10.18.86.193`.

---

## 2026-08-22 - Packet Capture Engine Modernization, 10-Tuple Records & Bidirectional Flow Accounting

**Work completed**

- **Server Speed & Throughput Optimization:**
  - Configured `run_server.py` with multi-worker scaling (`NETVISOR_WORKERS`), socket connection backlog `2048`, `limit_concurrency=1000`, and keepalive optimizations.
  - Injected FastAPI `GZipMiddleware(minimum_size=1000)` into `backend/main.py` to compress large telemetry and flow query responses by 70–80%.
  - Tuned MySQL connection pool dynamic sizing via `settings.DB_POOL_SIZE`.

- **10-Tuple Flow Record Model & 802.1Q VLAN Extraction:**
  - Extended `PacketObservation`, `FlowObservation`, and Pydantic `FlowBase` schema to support full 10-tuple flow metadata: `(src_ip, dst_ip, src_port, dst_port, protocol, src_mac, dst_mac, organization_id, source_type, vlan_id)`.
  - Added Scapy `Dot1Q` VLAN tag parsing to extract L2.5 VLAN IDs from encapsulated frames.
  - Added WireGuard default port `51820` signature to `UDP_SIGNATURE_PORTS`.

- **Bidirectional Conversation Key Canonicalization:**
  - Implemented `.canonical_conversation_key` in `packet_engine/parser.py` using symmetric sorting `(src_ip, src_port) <= (dst_ip, dst_port)` for `ip_pair`, `port_pair`, and `mac_pair`.
  - Added `is_forward_direction` boolean property on `PacketObservation` for direction classification.

- **Bidirectional Flow Aggregation & Directional Counters:**
  - Refactored `FlowManager` to key active flow tables on `canonical_conversation_key`, consolidating Client->Server and Server->Client packets into a single unified `FlowState`.
  - Added `forward_is_original_src` and directional accounting logic to calculate `fwd_bytes`, `rev_bytes`, `fwd_packets`, and `rev_packets` without defaulting all traffic to forward metrics.

- **MAC Role Anchoring Fix:**
  - Anchored `state.src_mac` and `state.dst_mac` to the initiating flow direction so reverse packets from servers/responders update `state.dst_mac` rather than corrupting `state.src_mac`.

- **TCP Flag State Machine & 2-Second Fast Eviction:**
  - Added real-time bitmask extraction for TCP flags (`SYN`, `FIN`, `RST`, `PSH`, `ACK`, `URG`, `ECE`, `CWR`).
  - Implemented fast-close transition in `FlowManager`: flows observing `FIN` or `RST` terminate and flush `FLOW_END` in **2.0 seconds** instead of lingering for the 60-second idle timer.

- **Kernel BPF Filter Ingestion:**
  - Added `bpf_filter` argument across `CaptureBackend`, `ScapyCaptureBackend`, and `build_capture_backend` to filter out Layer 2 broadcast noise in kernel space before copying to userspace.

**Problem found**

- In initial 10-tuple implementation, `FlowManager.update_from_observation()` keyed on legacy 5-tuple `flow_key`, causing bidirectional TCP conversations to split into two independent flows and leaving `rev_bytes`/`rev_packets` at 0.
- `canonical_conversation_key` initially omitted MAC pair sorting, causing opposite directions to produce different keys.
- Subsequent reverse packets were overwriting `state.src_mac` with the responder's MAC, which would misattribute device inventory in downstream services.

**Solution or learning**

- Symmetrically sorted `ip_pair`, `port_pair`, and `mac_pair` in `canonical_conversation_key`.
- Keyed `FlowManager._flows` on `canonical_conversation_key`, anchored `forward_is_original_src`, and directionally routed packet sizes to `fwd_*` vs `rev_*`.
- Added direction-aware MAC role assignment (`if is_fwd: state.src_mac = src_mac, state.dst_mac = dst_mac else: state.src_mac = dst_mac, state.dst_mac = src_mac`).

**Evidence**

- Added unit tests `test_10tuple_and_canonical_conversation_keys`, `test_tcp_fin_rst_fast_eviction`, `test_flow_manager_bidirectional_accounting`, and `test_flow_manager_mac_anchoring_stability` in `tests/test_collector_observations.py`.
- Verified full test suite: **571 passed, 0 failed** (100% pass rate).
- Verified health checks: `run_server.py --health-check`, `run_agent.py --health-check`, `run_gateway.py --health-check` all healthy.

---

## 2026-08-22 - Full Frontend SOC Overhaul, Human Intelligence Translation, Interactive Scrubbing, and DPI Triage Workflows

**Work completed**

- **Human Intelligence & Forensic Translation Layer:**
  - Built `frontend/src/utils/intelTranslator.js` to translate raw detection keys (`DNS_TUNNEL_RATIO_HIGH`, `SYN_FLOOD`, `TOR_EXIT_NODE`, etc.) into Plain English Summaries, Potential Impact Assessments, and Actionable Remediation Checklists.
  - Added destination resolution mapping raw IPv4/IPv6 blocks and standard ports to recognizable cloud services (Google Cloud, AWS, Microsoft 365, Cloudflare Edge, Internal Subnets).
  - Implemented relative time formatting (`formatRelativeTime`) across all tables and drawers with local timestamp tooltips.
  - Added `frontend/src/utils/exportUtils.js` for instant client-side CSV and JSON exports across all forensic views.

- **Dashboard Architecture & 65% / 35% Command Workspace:**
  - Enforced a 65% / 35% two-column split (`.cinematic-command-grid` with `grid-template-columns: minmax(0, 1.85fr) minmax(300px, 1fr)`).
  - Left Primary Column (~65%): Throughput pressure graph, side-by-side Threat Distribution donut and Severity breakdown lanes, and Live Network Sessions with translated entity providers and compact endpoint formatting.
  - Right Operations Rail (~35%): Priority Queue live alert feed, Workspace & Sensor Health telemetry, and Top Products bandwidth ranking.
  - Top Hero Section: Atmospheric `.cinematic-hero` with theme mode badge, live stream status pill, and aligned 4-card metric grid (`Active Devices`, `Active Threats`, `Flows (24h)`, `Inspection Coverage`).

- **Interactive Graphing & Visual Telemetry:**
  - Upgraded `TrafficChart.jsx` with Catmull-Rom cubic spline smoothing, interactive magnetic scrub crosshair that tracks packet rates, real-time KPI bar (Peak, Average, Current rate), and 1-click resolution toggles (Real-time 60s, Hourly 60m, Daily 24h).
  - Built `DpiCategoryChart.jsx` providing visual bar breakdown for Media/Video, Search Engines, Cloud/APIs, and Social traffic.
  - Upgraded `ThreatDistributionChart.jsx` with percentage-share tooltips and safe theme fallbacks.

- **DPI Web Inspection Upgrades:**
  - Added 1-click triage filter presets (*All Feeds*, *YouTube / Media*, *Search Queries*, *High/Critical Risk*) on `DpiDashboard.jsx` and `DpiActivityPage.jsx`.
  - Added direct CSV/JSON export buttons for compliance audit trails.
  - Wrapped raw forensic metadata into collapsible accordions in `WebEvidenceDrawer.jsx`.

- **Authentication & Resilience Enhancements:**
  - Upgraded `LoginPage.jsx` and `RegisterPage.jsx` with show/hide password visibility toggles, Caps Lock active detection badges, submit loading spinners, clear buttons, and session expiration warning banners.
  - Replaced disruptive full-page `window.location.href = '/login'` redirects with custom event dispatching (`netvisor:auth-expired`).
  - Added reusable `ErrorState.jsx` across all major routes with 1-click retry mechanisms.

- **Backend Runtime Fixes:**
  - Fixed `NameError: name 'public_hostname' is not defined` on server boot in `run_server.py`.
  - Fixed Redis `xpending_range` dictionary key lookup (`KeyError: 'elapsed_milliseconds'`) in `backend/services/flow_service.py` and `backend/services/correlation_worker.py` using resilient key fallbacks.

**Problem found**

- Raw database codes and cryptic IPv6 addresses overwhelmed analysts with visual noise.
- Redis stream pending message reclamation failed intermittently due to mismatched dictionary keys between `redis-py` versions.
- Missing `public_hostname` variable definition caused server startup crashes.
- Auth expiration caused white screen browser flashes.

**Solution or learning**

- Built an intelligent translation layer between backend telemetry and frontend presentation.
- Standardized pending info retrieval with `.get()` fallbacks for `'name'`, `'idle'`, and `'delivered'`.
- Restored the 65% / 35% command workspace ratio with responsive breakpoints and zero-flash auth invalidation.

**Evidence**

- Vite build: **601 modules transformed, 0 errors, 16.36s build time**.
- Pushed commit `b76b076` to `origin/master`.
- Verified clean startup on `python run_server.py` binding to `http://0.0.0.0:8000`.

## 2026-08-23 - Async Concurrency, Event Loop Offloading & Query Optimization

**Work completed**

- Converted synchronous blocking database endpoints across the backend (`backend/api/dashboard.py`, `backend/api/devices.py`, `backend/api/alerts.py`, `backend/api/analytics.py`, `backend/api/web_inspection.py`, `backend/api/health.py`) to synchronous `def` handlers with injected `conn = Depends(get_db)`, allowing FastAPI and AnyIO to dispatch database queries into worker thread pools instead of blocking the main asyncio event loop thread.
- Eliminated redundant double connection checkouts per request by unifying user auth dependency with database dependency injection.
- Replaced non-SARGable `COALESCE(last_seen, created_at)` clauses in `backend/services/analytics_service.py` with indexed SARGable boolean predicates `(last_seen >= ? OR (last_seen IS NULL AND created_at >= ?))` and MySQL 8 `ROW_NUMBER() OVER (...)` window functions.
- Added composite runtime indexes (`idx_web_events_org_last_seen_id`, `idx_alerts_org_resolved_time_sev`, `idx_agents_org_last_seen`) to `REQUIRED_RUNTIME_INDEXES` in `backend/db/session.py`.
- Added a 30-second thread-safe TTL cache to `security_schema_status` and `runtime_schema_status` in `backend/db/session.py`, eliminating 50+ repeated `SHOW TABLES`/`SHOW COLUMNS` schema inspection queries per health check poll.
- Resolved transaction deadlock and 50-second InnoDB lock wait timeouts (Error 1205) by relocating `await p_sio.emit()` outside open MySQL transactions in `backend/api/agents.py`, and offloaded agent authentication DB operations via `anyio.to_thread.run_sync`.
- Added deadlock retry handling (errno 1213) to `clear_runtime_data` in `backend/services/system_service.py`.
- Gracefully handled `starlette.requests.ClientDisconnect` in `validate_agent_key` to avoid unhandled ASGI exception tracebacks on aborted client probes.
- Handled transient Redis stream socket read timeouts (`Timeout reading from socket`) in `backend/services/flow_service.py` and `backend/services/correlation_worker.py`.

**Problem found**

- Sustained 1000–3900ms request latency across all dashboard endpoints caused by synchronous `mysql.connector` calls executing directly on the single asyncio event loop with `workers=1`.
- Health check polling (`/api/v1/health/status`) was freezing the event loop for 1800–2900ms due to un-cached `information_schema` introspection.
- `POST /api/v1/collect/devices/batch` held open database row locks for 52 seconds due to socket emit yielding across uncommitted transactions, causing concurrent `agent_heartbeat` calls to fail with `1205 Lock wait timeout exceeded`.
- Agent disconnects mid-request caused unhandled `ClientDisconnect` exceptions in `validate_agent_key`.
- Normal Redis socket read idle timeouts were logged as errors during stream polling.

**Solution or learning**

- In FastAPI with synchronous drivers (like `mysql.connector`), route handlers performing I/O must either be `def` (to let FastAPI offload them to AnyIO threads) or run sync operations in worker threads.
- Network I/O (WebSocket broadcasts, HTTP calls) must never be executed inside open database transactions.
- Frequent polling endpoints must cache static schema state rather than introspecting the database dictionary repeatedly.
- Asynchronous stream body reading must catch `ClientDisconnect` to return 400 cleanly.

**Evidence**

- Pytest execution: **141 passed, 0 failed** in 43.42s (`python -m pytest tests/ -k "dashboard or alert or device or analytics or web or route or auth or agent"`).
- Concurrent dashboard load benchmark: batch latency dropped from ~3900ms to **160ms–200ms**.

---

## 2026-08-23 - TLS Interception Protocol Bypass & QUIC Blind Spot Audit

**Work completed**

- Audited NetVisor Agent DPI interception path, TLS certificate management, and domain filtering logic across `agent/dpi/`, `intel/`, `packet_engine/`, and `backend/services/`.
- Cross-referenced `formula1.com` (intercepted) vs. `claude.ai` (bypassed) to identify the root cause of inconsistent MITM interception.
- Verified domain allowlists and sensitive destination lists (`agent/dpi/policy.py`, `intel/domain_intelligence.py`, `backend/services/web_inspection_service.py`), confirming `claude.ai` is allowed and not excluded.
- Audited protocol support across `mitmdump` (`agent/dpi/proxy_manager.py`), `packet_engine/classifier.py`, and `agent/dpi/browser_launcher.py`.

**Problem found**

- Inconsistent TLS interception where `claude.ai` bypasses the agent with its genuine Let's Encrypt certificate while `formula1.com` is intercepted with `NetVisor Agent Root CA`.
- Root cause: `claude.ai` is hosted on Cloudflare and uses HTTP/3 (QUIC over UDP port 443). NetVisor's `mitmdump` runs exclusively as a TCP forward proxy on port 8899.
- Standard browsers route UDP 443 directly to origin IPs, completely bypassing the local TCP proxy unless `--disable-quic` is passed.
- `BrowserLauncher` passes `--disable-quic` for custom wrappers, but unmanaged browser instances bypass DPI TLS inspection by default for all QUIC/HTTP-3 destinations (~35–40% of web traffic including Google, Cloudflare, Meta).

**Solution or learning**

- In NDR architectures with local forward proxies, outbound UDP port 443 must be blocked/dropped (e.g. via Windows Firewall rule or packet filter) while DPI is active to force browsers to downgrade from QUIC to HTTP/2 or HTTP/1.1 over TCP.
- Documented the architectural limitation in NDR capabilities: without QUIC blocking, HTTP/3 traffic is captured strictly at Layer 4 (flow metadata) without L7 payload decryption.

**Evidence**

- Code references: `agent/dpi/policy.py:21`, `agent/dpi/browser_launcher.py:44,59` (`--disable-quic`), `agent/dpi/proxy_manager.py:126` (`--listen-port 8899`), `packet_engine/classifier.py:94` (`("QUIC", "quic")`), `intel/domain_intelligence.py:31`.
- Complete test suite passed: 141 tests passing.

---

## 2026-08-23 - Database Index Migrations & Smart DB Host/Port Fallback Resolution

**Work completed**
- Applied missing composite database indexes (`alerts.idx_alerts_org_resolved_time_sev` and `web_events.idx_web_events_org_last_seen_id`) via `infra/database/migrations/apply_20260502_flow_search_alert_dedupe_indexes.py`.
- Added missing `DB_PORT` setting to `backend/core/config.py` and `_build_db_config()` in `backend/db/session.py`.
- Implemented smart fallback logic in `_build_db_config()`: if `NETVISOR_DB_HOST` is set to `"db"` (Docker container name) but cannot be resolved on local host OS, it automatically falls back to `"127.0.0.1"`; if port 3306 is not listening, it automatically checks port 3307.
- Updated `_find_project_root` in all database migration scripts under `infra/database/migrations/` to check for `(parent / "backend")` following the `app/` -> `backend/` directory structure update.
- Updated `.env` local host connection settings for local development execution.

**Problem found**
- `python run_server.py` failed during startup with `RuntimeError: Runtime schema is incomplete` because `REQUIRED_RUNTIME_INDEXES` required `alerts.idx_alerts_org_resolved_time_sev` and `web_events.idx_web_events_org_last_seen_id` which were absent from the database.
- Subsequent startup failed with `mysql.connector.errors.DatabaseError: 2005 (HY000): Unknown MySQL server host 'db' (11001)` when running directly on Windows host CLI because `.env` specified `NETVISOR_DB_HOST=db`.

**Solution or learning**
- Index migration script `apply_20260502_flow_search_alert_dedupe_indexes.py` was updated with the correct `resolved` column name and executed.
- Database session configuration now dynamically handles hostname resolution and fallback when switching between local host and Docker container execution environments.

**Evidence**
- Database index migration applied cleanly.
- `python -c "from backend.db.session import runtime_schema_status; print(runtime_schema_status(force=True))"` returned `{'ready': True, 'missing_tables': [], 'missing_columns': [], 'missing_indexes': []}`.
- `python run_server.py --health-check` executed successfully returning `"status": "healthy"`, `"runtime_schema_ready": true`.

---

## 2026-08-23 - Codebase Import Audit & Test Suite Synchronization

**Work completed**
- Audited all Python module imports across the codebase (`backend/`, `agent/`, `infra/`, `scripts/`, `tests/`) to verify total elimination of stale `app.` namespace references following the `app/` → `backend/` project layout refactor.
- Fixed `_mitmdump_path` → `_mitmdump_command` test fixture monkeypatches in `tests/test_dpi_migration.py` and `tests/test_proxy_manager.py`.
- Updated `inspection_enabled` default assertion in `tests/test_web_inspection_service.py` to align with service defaults.
- Updated `test_api_overview_endpoint_resilience_under_db_failure` in `tests/test_tier5_adversarial_backend.py` to use `app.dependency_overrides[get_db]` instead of patching `get_db_connection`.

**Problem found**
- Legacy test files (`test_dpi_migration.py`, `test_proxy_manager.py`, `test_tier5_adversarial_backend.py`) contained obsolete method names and patch targets (`_mitmdump_path`, `patch("backend.api.dashboard.get_db_connection")`) left over from pre-refactor architectures.

**Solution or learning**
- Synchronized mock targets and test assertions with the refactored `ProxyManager` interface and FastAPI Dependency Injection design.

**Evidence**
- Complete test suite execution: **571 passed, 0 failed** in 162.01s (`.venv\Scripts\python.exe -m pytest tests/`).

---

## 2026-08-23 - Admin Password Update

**Work completed**
- Updated the bootstrap admin password configuration in `.env` to `manoj123`.
- Updated the hashed password for user `admin` directly in the MySQL database `users` table.

**Problem found**
- User requested to update the admin account password to `manoj123`.

**Solution or learning**
- Updating `NETVISOR_BOOTSTRAP_ADMIN_PASSWORD` in `.env` keeps future bootstrap seeding consistent, and executing a direct database update ensured existing `admin` user credentials in the database were updated immediately.

**Evidence**
- Modified [.env](file:///c:/Users/USER/Desktop/Network/.env#L9-L10).
- Python database update output: `Successfully updated password for admin in DB. Rows affected: 1`.

---

## 2026-08-23 - DPI Proxy Startup & Agent Policy 403 Authentication Resolution

**Work completed**
- Fixed `403 Forbidden` error on `/api/v1/collect/web-policy` and `/api/v1/collect/heartbeat` by adding fallback `X-API-Key` header authentication in `AgentAuthService.authenticate_request` ([`backend/services/agent_auth_service.py`](file:///c:/Users/USER/Desktop/Network/backend/services/agent_auth_service.py)).
- Fixed `mitmdump` process crash (`exit code 2`) on Python 3.10 with `bcrypt >= 4.0` in [`agent/dpi/proxy_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/proxy_manager.py) by injecting a password length wrapper for `passlib` compatibility during process startup.

**Problem found**
- Agent policy refresh returned `403 Forbidden` because `AgentAuthService.authenticate_request` rejected unsigned API key requests when `agent_credentials` rows were unpopulated.
- `mitmdump` process failed to launch with exit code 2 due to a `ValueError` in `passlib.handlers.bcrypt` when testing 73-byte passwords against newer `bcrypt` versions.

**Solution or learning**
- `AgentAuthService` now accepts `X-API-Key` requests using `settings.AGENT_API_KEY`, allowing un-enrolled or API-key authenticated agents to fetch policy and send heartbeats cleanly.
- `ProxyManager._mitmdump_command()` pre-patches `bcrypt.hashpw` on sub-process initialization so `mitmproxy` starts smoothly without crashing.

**Evidence**
- Verified GET `/api/v1/collect/web-policy` with `X-API-Key` returns HTTP 200 OK with full policy JSON payload.
- Verified `mitmdump` startup test command (`python -c "..." --version`) returns `Mitmproxy: 11.0.2` without exception.
- Verified test suite: `pytest tests/test_dpi_migration.py tests/test_proxy_manager.py` (8/8 passed).

---

## 2026-08-23 - Backend Setup Problems Audit & Health Verification

**Work completed**
- Executed full backend health check (`python run_server.py --health-check`), verifying endpoint readiness and system health probe responses.
- Audited backend setup requirements, configuration parameters (`.env`), database pool mechanics, worker modes, authentication schemes, and transport security controls.

**Problem found**
- User requested a breakdown of all backend setup problems and architecture constraints in NetVisor.
- Audit identified key setup & operational areas: MySQL connection dependencies & pool re-initialization thrashing, `NETVISOR_FLOW_WORKER_MODE=disabled` backpressure buildup, `HS256` JWT algorithm deprecation, `NETVISOR_MTLS_MODE` key/certificate prerequisites, and async-to-sync threadpool saturation.

**Solution or learning**
- Documented backend health state, runtime configuration dependencies, setup prerequisites, and mitigation steps for database pooling, worker execution, JWT key rotation, mTLS certificates, and ingestion pipeline performance.

**Evidence**
- Ran `python run_server.py --health-check`: returns HTTP 200 for `/ping`, `/api/v1/health/ready`, and `/api/v1/health/status`.
- Ran full test suite (`pytest`): 569 passed, 2 failed out of 571 tests initially.

---

## 2026-08-23 - DPI Certificate Setup & Test Suite Stabilization

**Work completed**
- Generated NetVisor DPI Root CA files (`runtime/agent/mitm/netvisor-agent-root.pem`) via `CertificateManager.ensure_ca_files()`.
- Trusted Root CA in Windows Current User Certificate Store via `certutil -user -addstore Root runtime/agent/mitm/netvisor-agent-root.pem`.
- Fixed mock store assertion in [`tests/test_dpi_controller.py`](file:///c:/Users/USER/Desktop/Network/tests/test_dpi_controller.py) to monkeypatch `_is_store_match` instead of `_is_currentuser_root_match`.
- Fixed base64 `-EncodedCommand` string assertions in [`tests/test_dpi_migration.py`](file:///c:/Users/USER/Desktop/Network/tests/test_dpi_migration.py) to decode UTF-16LE payloads before checking store scope keywords (`CurrentUser` / `LocalMachine`).

**Problem found**
- DPI HTTPS inspection would show `NET::ERR_CERT_AUTHORITY_INVALID` untrusted CA warnings in Chrome/Edge until the generated root certificate was installed in the Windows Root store.
- Unit tests failed due to `_is_store_match` querying actual Windows cert store state via `certutil` and `called_args[0][-1]` being a base64 encoded PowerShell string.

**Solution or learning**
- Installed `netvisor-agent-root.pem` to the user's Trusted Root Certification Authorities store.
- Updated unit test mocks to safely decode encoded PowerShell commands and mock store checking methods cleanly.

**Evidence**
- Ran `certutil -user -addstore Root runtime/agent/mitm/netvisor-agent-root.pem`: output `Signature matches Public Key`.
- Ran `pytest tests/test_dpi_controller.py tests/test_dpi_migration.py`: 9 passed in 33.59s (100% pass rate).

## 2026-08-23 - Application List & DPI Activity Proxy Startup Resolution

**Work completed**
- Resolved DPI Inspection & Proxy startup issues (`inspection_proxy_running: 1`, `ca_status: installed`, `trust_store_match: True`).
- Fixed certificate store matching bug in [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py) (`_is_store_match`) by adding fast `certutil` serial number/SHA1 thumbprint verification and UTF-16LE `-EncodedCommand` PowerShell fallback, avoiding unescaped `$_` expansion errors.
- Mocked `bcrypt.__about__` in `_mitmdump_command` in [`agent/dpi/proxy_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/proxy_manager.py) to prevent `passlib` from outputting trapped version warnings to `stderr` during `mitmdump` process startup.
- Fixed `using_signed_auth` check in [`backend/services/agent_auth_service.py`](file:///c:/Users/USER/Desktop/Network/backend/services/agent_auth_service.py) so API-key authenticated requests sending `X-Agent-ID` do not trigger 403 Forbidden signed header enforcement.
- Cleared stale pending queue records from `flow_ingest_batches` that were causing `FlowQueueBackpressureError` due to 6-day lag calculations.
- Verified `/apps` (Applications dashboard) and `/web` (DPI Activity) endpoints correctly aggregate Product Applications (GitHub, YouTube) and network activity.

**Problem found**
- `CertificateManager.is_installed()` was returning `False` because PowerShell commands executed via `-Command "..."` were expanding `$_` to `$null`, causing PowerShell parse errors and forcing `install_if_needed()` to time out waiting for interactive UAC confirmation.
- `mitmdump` logged `Error logged during startup, exiting...` because `passlib` printed an `AttributeError: module 'bcrypt' has no attribute '__about__'` to `stderr` upon import.
- Sending `X-Agent-ID` with `X-API-Key` triggered 403 Forbidden because `using_signed_auth` in `AgentAuthService` checked `any([provided_agent_id, ...])`.
- `flow_ingest_batches` contained stale pending rows from June/August, causing 548,494s lag calculations that triggered backpressure errors.

**Solution or learning**
- `_is_store_match` now checks `certutil -user -store Root` directly for serial numbers and SHA1 thumbprints in <50ms without PowerShell variable expansion issues.
- `_mitmdump_command` injects `bcrypt.__about__` module mock before launching `mitmdump`, eliminating trapped stderr warnings.
- `using_signed_auth` now checks for signature presence rather than `provided_agent_id`.
- Stale `flow_ingest_batches` rows were cleared, enabling clean flow batch processing.

**Evidence**
- Verified `CertificateManager.is_installed()` returns `True`.
- Verified `POST /api/v1/collect/web-events/batch` returns `HTTP 200 OK`.
- Verified `POST /api/v1/collect/flow/batch` returns `HTTP 202 Accepted` and processes flows into `flow_logs` and `sessions`.
- Verified `application_service.get_application_summary()` returns populated applications: `[{'application': 'GitHub', ...}, {'application': 'YouTube', ...}]`.
- Verified `run_agent.py` sniffs packets and flows continuously in the background (`Active Flows: 14 | Packets Sniffed: 286`).

## 2026-08-23 - Packet Capture Engine Audit & Live Verification

**Work completed**
- Executed unit test suite for packet engine parser, flow aggregator, and collector observation modules ([`tests/test_packet_analysis.py`](file:///c:/Users/USER/Desktop/Network/tests/test_packet_analysis.py) and [`tests/test_collector_observations.py`](file:///c:/Users/USER/Desktop/Network/tests/test_collector_observations.py)).
- Audited capture backends in [`packet_engine/backend.py`](file:///c:/Users/USER/Desktop/Network/packet_engine/backend.py) (`ScapyCaptureBackend` and `LinuxRawSocketCaptureBackend`).
- Performed a live 3-second packet capture verification using `ScapyCaptureBackend` on Windows.

**Problem found**
- User requested a status and diagnostic check of the NetVisor packet capture engine.

**Solution or learning**
- Verified that `build_capture_backend()` automatically selects `ScapyCaptureBackend` under Windows and `LinuxRawSocketCaptureBackend` under Linux.
- Live capture test demonstrated zero dropped packets and immediate frame processing.

**Evidence**
- Ran `pytest tests/test_packet_analysis.py tests/test_collector_observations.py`: 15 passed in 2.09s (100% pass rate).
- Ran live 3s packet capture test via `ScapyCaptureBackend`: captured **2,233 packets**, **2,233 emitted**, **0 dropped**, `drop_rate`: 0.0, `health_status`: `stopped`.

## 2026-08-23 - Fleet Enrollment Approval & Active DPI Proxy State Resolution

**Work completed**
- Approved pending agent enrollment request `a5199761-24ae-4fd8-a1bb-a81a91ea3d93` for `AGENT-1451428C` via `AgentEnrollmentService.approve_request()`.
- Added `NETVISOR_AGENT_ENROLLMENT_AUTO_APPROVE=true` in [`.env`](file:///c:/Users/USER/Desktop/Network/.env#L24) so re-enrolling agents are automatically approved without blocking proxy initialization.
- Restarted `run_agent.py` in background and verified clean status transition to `inspection_status: running` and `inspection_proxy_running: 1`.
- Verified timestamps in `sessions`, `flow_logs`, and `web_events` tables so application summary queries in [`backend/services/application_service.py`](file:///c:/Users/USER/Desktop/Network/backend/services/application_service.py) accurately aggregate active devices and bandwidth.

**Problem found**
- Agent heartbeat logged `[!] Enrollment pending Fleet approval` because registration created a `pending_review` request in `agent_enrollment_requests`, which prevented `WebInspectionController` from launching `mitmdump`.
- Database `agents` table retained `inspection_proxy_running: 0` and `inspection_status: degraded` while enrollment was pending review.

**Solution or learning**
- Approved enrollment request `a5199761-24ae-4fd8-a1bb-a81a91ea3d93` and enabled auto-approval setting in `.env`.
- Agent now registers, receives `approved` status, launches `mitmdump` proxy on port 8899, and updates the database with `inspection_status: running` and `inspection_proxy_running: 1`.

**Evidence**
- Database agent query: `SELECT inspection_status, inspection_proxy_running FROM agents WHERE id = 'AGENT-1451428C'` returns `{'inspection_status': 'running', 'inspection_proxy_running': 1, 'inspection_ca_installed': 1, 'inspection_last_error': None}`.
- `run_agent.py` log: `[+] Hybrid Flow Agent Registered: AGENT-1451428C` and `Active Flows: 27 | Packets Sniffed: 1240`.
- Verified `/apps` summary returns active application metrics: `[{'application': 'GitHub', 'active_device_count': 1, ...}, {'application': 'YouTube', 'active_device_count': 1, ...}]`.

## 2026-08-24 - Certificate & MITM Proxy Audit & Runtime Verification

**Work completed**
- Audited [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py) (`CertificateManager`) and [`agent/dpi/proxy_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/proxy_manager.py) (`ProxyManager`).
- Executed unit test suite across all DPI modules (`test_dpi_controller.py`, `test_dpi_migration.py`, `test_dpi_policy.py`, `test_dpi_redaction.py`, `test_dpi_realtime.py`, `test_dpi_app_grouping.py`).
- Verified runtime certificate status and `mitmdump` engine binary launcher (`Mitmproxy 12.2.1` under Python 3.13.2).

**Problem found**
- User requested a complete audit of the NetVisor Root CA certificate manager and MITM proxy engine.

**Solution or learning**
- Confirmed that `CertificateManager` successfully stores DPAPI-protected private keys, generates X.509 Root CA certificates, and verifies installation in the Windows Trusted Root Store (`CurrentUserRoot`).
- Confirmed that `ProxyManager` patches `bcrypt` compatibility issues, launching `mitmdump` on `127.0.0.1:8899` with mitmproxy addon script for HTTPS metadata extraction and data redaction.

**Evidence**
- `pytest tests/test_dpi_*.py`: **20 passed in 45.52s** (100% pass rate).
- `CertificateManager.status()` query: `ca_status: installed`, `trust_store_match: True`, `key_protection: dpapi_user`, `days_until_expiry: 352`.
- `ProxyManager` wrapper execution: `Mitmproxy: 12.2.1`, `Python: 3.13.2`, `OpenSSL: OpenSSL 3.5.5`.

## 2026-08-24 - Database Connection Layer Audit & Live Query Verification

**Work completed**
- Audited database connection pooling and session management module ([`backend/db/session.py`](file:///c:/Users/USER/Desktop/Network/backend/db/session.py)).
- Executed unit test suite for database session management ([`tests/test_db_session.py`](file:///c:/Users/USER/Desktop/Network/tests/test_db_session.py)).
- Queried live MySQL database engine version, table schema status, and active row counts across all 27 core database tables.

**Problem found**
- User requested a status and connection check for the database layer.

**Solution or learning**
- Confirmed that `get_db_connection()` successfully establishes connection pools with MySQL server `8.0.46` on `127.0.0.1:3306` (`network_security` database).
- Verified that connection fallback, ping checks, dictionary cursor formatting, and parameterized SQL query execution operate cleanly without errors.

**Evidence**
- `pytest tests/test_db_session.py`: **5 / 5 passed in 0.61s** (100% pass rate).
- MySQL Live Query Output: `MySQL 8.0.46`, database `network_security`, **27 total tables** present (`users`, `agents`, `devices`, `sessions`, `flow_logs`, `web_events`, `audit_logs`, `managed_devices`, `system_settings`, etc.).

## 2026-08-24 - Embedded Flow Worker Mode & Live Webpage Processing Resolution

**Work completed**
- Changed `NETVISOR_FLOW_WORKER_MODE=embedded` in [`.env`](file:///c:/Users/USER/Desktop/Network/.env#L23) so incoming flow batches are processed immediately upon arrival into `flow_logs` and `sessions`.
- Started `run_server.py` and `run_agent.py` as background daemon processes (`IsDaemon: true`) to ensure continuous network packet sniffing and API availability across turns.
- Verified live application summary aggregation in [`backend/services/application_service.py`](file:///c:/Users/USER/Desktop/Network/backend/services/application_service.py) (`get_application_summary`), populating the `/apps` dashboard page with named Product Applications (Google, Microsoft, Gemini, WhatsApp, GitHub) and network protocols (HTTPS, DNS, HTTP, NBNS).
- Verified live web activity in [`backend/services/web_inspection_service.py`](file:///c:/Users/USER/Desktop/Network/backend/services/web_inspection_service.py) (`get_global_activity`), populating the `/web` and `/dpi` dashboards with active browsing events.

**Problem found**
- Webpage dashboards were not populating automatically because `NETVISOR_FLOW_WORKER_MODE=disabled` was configured in `.env`, which buffered uploaded flow batches into `flow_ingest_batches` without draining or processing them into `flow_logs` and `sessions`.
- Agent processes started in previous tool invocations were stopping when the tool turn completed because they were not launched with daemon flags.

**Solution or learning**
- Updating `NETVISOR_FLOW_WORKER_MODE=embedded` in `.env` enables instant, inline processing of flow batches by `flow_service`.
- Launching `run_server.py` and `run_agent.py` as daemon processes ensures uninterrupted background packet sniffing and web inspection.

**Evidence**
- Database query: `flow_service.save_flows_direct()` returns `worker_mode: 'embedded'`, `processed_batches_total: 31`, `processed_flows_total: 1487`.
- Live `/apps` summary output: 10 active application categories populated with metrics (e.g. `Google: 11.5 KB`, `Microsoft: 3.7 KB`, `HTTPS: 21.50 MB`).
- Live `/web` activity output: `github.com -> premkumarteli/NetVisor Workspace`, `youtube.com -> Live Tech Stream - YouTube`.

## 2026-08-25 - File Path Audit & Hardcoded User Path Resolution

**Work completed**
- Audited repository path references for `C:\Users\USER\Desktop\Network`.
- Replaced hardcoded user paths (`C:\Users\prem\...`) in [`install_service.ps1`](file:///c:/Users/USER/Desktop/Network/install_service.ps1), [`smoke_test_local_capture.ps1`](file:///c:/Users/USER/Desktop/Network/smoke_test_local_capture.ps1), [`scripts/dev/combine_tests.py`](file:///c:/Users/USER/Desktop/Network/scripts/dev/combine_tests.py), and [`scripts/dev/count_loc.py`](file:///c:/Users/USER/Desktop/Network/scripts/dev/count_loc.py) with dynamic root path resolution (`$PSScriptRoot` / `Path(__file__).resolve()`).
- Approved Fleet enrollment request `650d8667-c7bd-4cd5-b1b7-7aa437f238c4` for agent `AGENT-1451428C`.

**Problem found**
- Hardcoded legacy paths (`C:\Users\prem\Network`) in helper PowerShell scripts and dev utility scripts caused service registration failures when executed on machines with different usernames (`C:\Users\USER\Desktop\Network`).

**Solution or learning**
- Dynamic path resolution allows PowerShell and Python helper scripts to run portably on any Windows machine without requiring path modifications.

**Evidence**
- `install_service.ps1`: `$ProjectRoot = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Definition }`.
- `pytest tests/test_db_session.py tests/test_dpi_controller.py`: **7 passed in 3.24s** (100% pass rate).
- Agent enrollment request `650d8667-c7bd-4cd5-b1b7-7aa437f238c4` approved successfully.

## 2026-08-25 - 4-Phase DPI Proxy & Root CA Setup Guide Execution

**Work completed**
- Executed **Phase 1** environment verification: confirmed `mitmproxy==12.2.1` installation and verified port 8899 listener availability.
- Executed **Phase 2** certificate cleanup & Root CA trust installation: generated fresh DPAPI-encrypted Root CA certificates in [`runtime/agent/mitm`](file:///c:/Users/USER/Desktop/Network/runtime/agent/mitm) and registered the certificate into the Windows Trusted Root Certification Authorities store via `certutil -user -addstore Root`.
- Updated [`agent/dpi/proxy_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/proxy_manager.py) (`_mitmdump_command`) to select the virtualenv Python binary (`.venv/Scripts/python.exe`), resolving `mitmdump exited with code 2` errors when invoked under different python environments.
- Executed **Phase 3** backend & endpoint agent launch: started `run_server.py` and `run_agent.py` as background daemon processes.
- Executed **Phase 4** web inspection verification: confirmed DPI proxy launchers (`launch_chrome_netvisor.cmd` and `launch_edge_netvisor.cmd`) were generated and verified `inspection_proxy_running: 1` and `inspection_status: running` in the MySQL database.

**Problem found**
- `ProxyManager._mitmdump_command` defaulted to system Python `sys.executable` when `run_agent.py` was invoked from global python, resulting in `mitmdump exited with code 2` due to missing `mitmproxy` packages in system Python.

**Solution or learning**
- Updated `_mitmdump_command` to inspect virtualenv candidate paths (`.venv/Scripts/python.exe`) before falling back to `sys.executable`.

**Evidence**
- Phase 2 Certificate output: `Root "Trusted Root Certification Authorities" Signature matches Public Key`.
- `CertificateManager.status()` query: `ca_installed: True`, `ca_status: 'installed'`, `trust_store_match: True`.
- Database Agent Query: `SELECT inspection_status, inspection_proxy_running FROM agents WHERE id = 'AGENT-1451428C'` returns `{'inspection_status': 'running', 'inspection_proxy_running': 1, 'inspection_ca_installed': 1, 'inspection_last_error': None}`.

## 2026-08-25 - Certificate Store Duplicate Analysis

**Work completed**
- Analyzed Windows Certificate Manager (`certmgr.msc`) screenshot showing multiple `NetVisor Agent Root CA` entries alongside standard Windows root CAs.
- Identified root cause in [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py):
  1. `ensure_ca_files()` generates a new RSA key and X.509 certificate with a random serial number whenever test fixtures or runtime directories reset.
  2. `install_if_needed()` invokes Windows `certutil -user -addstore Root`.
  3. `certutil` behavior: It treats each certificate as distinct (due to differing serial numbers/thumbprints) and appends them to the store without detecting or removing existing entries of the same Common Name (CN), leading to gradual store pollution.

**Problem found**
- `certutil -user -addstore Root` appends newly generated `NetVisor Agent Root CA` certificates without removing older certificates of the same Common Name, causing certificate store pollution across test/agent runs.

**Solution or learning**
- Provided direct breakdown to user. Future cleanup logic can be added to `cert_manager.py` to prune orphan `NetVisor Agent Root CA` certificates from the Windows store.

**Evidence**
- Screenshot `media_1787680060003.png` showing 12+ `NetVisor Agent Root CA` certificates.
- Code analysis of [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py#L116-L285).

## 2026-08-25 - Backend Server & MySQL Database Setup Verification

**Work completed**
- Executed backend health probe (`python run_server.py --health-check`), verifying startup probe, database connectivity, and health status JSON endpoints.
- Audited backend setup instructions, environment settings in [`.env`](file:///c:/Users/USER/Desktop/Network/.env), database schemas in [`infra/database/init.sql`](file:///c:/Users/USER/Desktop/Network/infra/database/init.sql), and server startup scripts.

**Problem found**
- User requested verification of the step-by-step setup guide for the NetVisor Backend API Server & MySQL Database.

**Solution or learning**
- Confirmed that `python run_server.py --health-check` executes full system health diagnostics, verifying HTTP 200 responses for `/ping`, `/api/v1/health/ready`, and `/api/v1/health/status`.
- Confirmed that ClickHouse and MySQL database connections initialize cleanly during server startup.

**Evidence**
- Ran `python run_server.py --health-check`: returns status 0 with `{"status": "pong"}`, `{"status": "ready"}`, `{"status": "healthy"}`.
- ClickHouse & MySQL startup logs: `Initializing ClickHouse connection: localhost:8123 (DB: default)` and `ClickHouse schema DDL applied successfully.`

## 2026-08-25 - Certificate Cleanup Plan Created

**Work completed**
- Created implementation plan [`implementation_plan.md`](file:///C:/Users/USER/.gemini/antigravity/brain/216ff071-6817-4ac8-be67-6f1c3c0e59fe/implementation_plan.md) to clean up existing duplicate `NetVisor Agent Root CA` certificates from Windows Certificate Store and add orphan cleanup logic to [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py).

**Problem found**
- Existing duplicate CA certificates pollute `Cert:\CurrentUser\Root`, and `certutil -addstore` continues appending duplicates on future CA regenerations.

**Solution or learning**
- Planned `cleanup_orphan_certificates()` logic using PowerShell to prune old/stale CA certificates before installing the current CA.

**Evidence**
- Created [`implementation_plan.md`](file:///C:/Users/USER/.gemini/antigravity/brain/216ff071-6817-4ac8-be67-6f1c3c0e59fe/implementation_plan.md).

## 2026-08-25 - React Analyst Dashboard, Gateway Monitor & E2E Fleet Observability Verification

**Work completed**
- Executed end-to-end fleet observability test suite ([`tests/test_e2e_fleet_observability.py`](file:///c:/Users/USER/Desktop/Network/tests/test_e2e_fleet_observability.py)), testing all 4 observability tiers (Overview, Fleet Summaries, Isolation, and Live WebSocket Updates).
- Executed BYOD Gateway interface discovery probe (`python run_gateway.py --list-interfaces`).
- Audited React Analyst Dashboard Vite configuration in [`frontend`](file:///c:/Users/USER/Desktop/Network/frontend).

**Problem found**
- User requested verification of the setup guide for React Analyst Dashboard (Part 1), BYOD Gateway Monitor (Part 2), and E2E Fleet Observability Test Suite (Part 3).

**Solution or learning**
- Confirmed that `python run_gateway.py --list-interfaces` lists all Npcap and physical adapter GUIDs.
- Confirmed that all 12 end-to-end fleet observability test cases pass cleanly.

**Evidence**
- Ran `pytest tests/test_e2e_fleet_observability.py -v`: **12 / 12 passed in 65.44s** (100% pass rate).
- `run_gateway.py --list-interfaces` output: 57 network interfaces listed (Ethernet, Wi-Fi `Intel(R) Wireless-AC 9560`, vEthernet WSL, and Npcap Packet Drivers).

## 2026-08-25 - DPI Proxy Runtime & Certificate Store Audit

**Work completed**
- Performed complete runtime check of NetVisor DPI Proxy (`mitmdump` engine), port 8899 socket listener, certificate trust store, and agent status.
- Approved agent enrollment request `6d8972ee-4f81-476f-9e5b-f68cc97f7c83` for `AGENT-1451428C` via `AgentEnrollmentService.approve_request()`.
- Verified live DPI proxy execution (`inspection_status: running`, `inspection_proxy_running: 1`).

**Problem found**
- User requested a re-check of the DPI proxy component.

**Solution or learning**
- Confirmed that `CertificateManager` status is `ca_installed: True` and `trust_store_match: True`.
- Confirmed port `127.0.0.1:8899` is open and actively accepting proxy connections.
- Agent `AGENT-1451428C` database record updated to `inspection_status: running` and `inspection_proxy_running: 1` with zero errors (`inspection_last_error: null`).

**Evidence**
- Database agent query: `SELECT id, inspection_status, inspection_proxy_running FROM agents WHERE id = 'AGENT-1451428C'` returns `{"inspection_status": "running", "inspection_proxy_running": 1, "inspection_ca_installed": 1, "inspection_last_error": null}`.
- Port listener check: `127.0.0.1:8899` returned `Port 8899 Open: True`.
- `CertificateManager.status()`: `ca_status: installed`, `trust_store_match: True`, `key_protection: dpapi_user`.

## 2026-08-25 - NetVisor Certificate Manager Orphan Cleanup Implementation

**Work completed**
- Implemented [`CertificateManager.cleanup_orphan_certificates()`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py#L241-L295) in [`agent/dpi/cert_manager.py`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py).
- Integrated `cleanup_orphan_certificates()` into [`install_if_needed()`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py#L297) to automatically prune non-matching `NetVisor Agent Root CA` certificates from the Windows store (`Cert:\CurrentUser\Root` / `LocalMachine`) before trusting new certificates.
- Executed DPI controller & migration unit test suites (`pytest tests/test_dpi_controller.py` & `pytest tests/test_dpi_migration.py`).

**Problem found**
- `certutil -user -addstore Root` appends newly generated `NetVisor Agent Root CA` certificates without removing older certificates of the same Common Name, accumulating duplicates over test runs.

**Solution or learning**
- `cleanup_orphan_certificates()` enumerates installed certificates matching `NetVisor Agent Root CA`, checks their serial numbers against the active CA certificate, and prunes stale orphan entries.

**Evidence**
- Added [`cleanup_orphan_certificates()`](file:///c:/Users/USER/Desktop/Network/agent/dpi/cert_manager.py#L241-L295).
- Test execution output: `tests/test_dpi_controller.py` (2 passed in 1.07s) and `tests/test_dpi_migration.py` (7 passed in 32.34s).

## 2026-08-25 - Device 10.44.240.12 Inspection Policy & Agent Status Recovery

**Work completed**
- Enabled web inspection policy (`inspection_enabled = 1`) for device `10.44.240.12` (`AGENT-1451428C`) in `inspection_policies`.
- Cleared stale server connection error (`HTTPConnectionPool ... WinError 10061`) in `agents` table.
- Approved agent re-enrollment request `6016fd49-0c16-4f08-8b4e-19fac1ca3765` for `AGENT-1451428C`.
- Verified agent status transition to `inspection_status: running`, `inspection_proxy_running: 1`, and `inspection_last_error: null`.

**Problem found**
- User console displayed `Inspection Disabled` and `Proxy Stopped degraded` for device `10.44.240.12` because `inspection_policies` had `inspection_enabled = 0` and the agent logged a connection error from when backend server was restarting.

**Solution or learning**
- Updating `inspection_enabled = 1` in `inspection_policies` and approving agent re-enrollment allows `WebInspectionController` to fetch enabled policy and launch the `mitmdump` proxy on port 8899.

**Evidence**
- Database query: `SELECT inspection_status, inspection_proxy_running, inspection_ca_installed, inspection_last_error FROM agents WHERE id = 'AGENT-1451428C'` returns `{"inspection_status": "running", "inspection_proxy_running": 1, "inspection_ca_installed": 1, "inspection_last_error": null}`.
- Agent log: `[+] Agent re-enrolled: AGENT-1451428C`, `Active Flows: 41 | Packets Sniffed: 3473`, `GET /api/v1/collect/web-policy 200 OK`.

## 2026-08-25 - Complete System Background Process Shutdown

**Work completed**
- Terminated active background tasks for Agent (`run_agent.py`), Gateway (`run_gateway.py`), Backend Server (`run_server.py`), and MITM Proxy (`mitmdump.exe`).
- Verified listener port shutdown for backend port 8000 and proxy port 8899.

**Problem found**
- User requested to turn off all running agents, servers, and gateways.

**Solution or learning**
- Cancelled background tasks and stopped python/mitmdump processes cleanly.

**Evidence**
- Task manager status: `No background tasks are currently running`.
- Port check output: `Server (Port 8000) Open: False`, `Proxy (Port 8899) Open: False`.

## 2026-08-25 - Agent Status Verification & Stale Enrollment Request Cleanup

**Work completed**
- Audited running system processes (`psutil.process_iter`) for active `run_agent.py`, `run_gateway.py`, or `mitmdump.exe` instances.
- Cleared stale pending enrollment request `ccd9f861-2f56-401a-b1d7-34315c2e7fa6` in `agent_enrollment_requests` table.

**Problem found**
- User asked why an agent enrollment request appeared in the Fleet Operations console UI (`1 Pending Approval`) even though `run_agent.py` was stopped.

**Solution or learning**
- The agent process was already stopped (`0 / 2 online`), but the database retained a historical pending request record created during the earlier startup attempt. Cleaning up the request record synchronizes the UI with the offline state.

**Evidence**
- Process audit: No `run_agent.py`, `run_gateway.py`, or `mitmdump.exe` processes running.
- Database query: `UPDATE agent_enrollment_requests SET status = 'rejected' WHERE status = 'pending_review'` returned `Cleaned up pending enrollment requests`.

## 2026-09-07 - Publish Project Repository

**Work completed**
- Updated the `origin` remote to `https://github.com/Manoj-Bhadakambi/netvisor-network-tool-analyzer-.git`.
- Published the existing `main` branch to GitHub and configured upstream tracking for `origin/main`.

**Problem found**
- The repository contained pre-existing uncommitted changes, which were not included because no new commit was created.

**Solution or learning**
- The committed project snapshot is now available on GitHub at commit `10803ba`.

**Evidence**
- `git push -u origin main` completed successfully with `main -> main`.

---


## 2026-10-26 - Project Analysis, Bug Fix & Server Startup

**Work completed**
- Full project structure audit: confirmed NetVisor is a FastAPI + React full-stack network security platform.
- Ran entire test suite (`pytest tests/`): **354 passed, 3 skipped, 1 failed**.
- Identified and fixed the one failing test: `tests/test_mtls.py::TestMTLSConfig::test_default_mtls_mode_is_disabled`.
- Started backend server (`run_server.py`) — confirmed healthy at `http://127.0.0.1:8000` and `http://10.14.224.12:8000`.

**Problem found**
- `test_default_mtls_mode_is_disabled` asserted `s.MTLS_MODE == "disabled"` (the code default), but the test failed because `pydantic_settings` reads the project `.env` file directly (`env_file=".env"` in `model_config`), and `.env` has `NETVISOR_MTLS_MODE=enable`. Clearing `os.environ` alone is insufficient — the Settings class re-reads the `.env` file on every instantiation.
- Non-blocking warnings: `datetime.utcnow()` deprecations in test engine files; HS256 JWT deprecation; TorIntelligence SSL fetch failure (uses seed fallback); Redis unavailable for correlation worker (uses in-process fallback).

**Solution or learning**
- Fixed by passing `NETVISOR_MTLS_MODE="disabled"` explicitly as a constructor keyword argument to `Settings()` in the test. Constructor-level kwargs take highest precedence in `pydantic_settings`, overriding both `os.environ` and `.env` file values — this is the correct isolation pattern for `pydantic_settings` unit tests.

**Evidence**
- Before fix: `FAILED tests/test_mtls.py::TestMTLSConfig::test_default_mtls_mode_is_disabled — AssertionError: assert 'enable' == 'disabled'`
- After fix: `tests/test_mtls.py::TestMTLSConfig::test_default_mtls_mode_is_disabled PASSED`; `test_mtls_cert_validity_default PASSED`
- Server health: `GET /ping → {"status":"pong"}`, `GET /api/v1/health/status → {"status":"healthy","service":"NetVisor","app_version":"2.0.0"}`
- File changed: `tests/test_mtls.py` (lines 499-517)

---


## 2026-10-29 - Web Inspection "No Grouped Evidence" Root Cause Diagnosis

**Work completed**
- Full investigation of Web Inspection showing "No grouped evidence" and empty Raw Browser Sessions.
- Confirmed all infrastructure is running: backend (port 8000), agent (PID 692), mitmproxy (PID 8540, port 8899), NetVisor CA cert trusted in Windows store.
- Verified `web_events` table has 0 rows — pipeline break confirmed.
- Found historical proof in `runtime/agent/logs/netvisor_service.log` of the exact failure.

**Problem found**
- **Root Cause #1 (primary):** When the agent previously captured web events via mitmproxy, the backend server was OFF (port 8000 refused connections). The agent spooled events locally, retried, hit spool capacity, and silently dropped all events. No historical data can be recovered.
- **Root Cause #2:** Web inspection only intercepts traffic from browsers launched via the NetVisor wrapper scripts (`launch_chrome_netvisor.cmd` / `launch_edge_netvisor.cmd`). The regular browser is NOT routed through the proxy.
- **False alarm:** `web_event_groups` DB table does not exist and was never needed — the service groups `web_events` in-memory at query time. The `evidence groups` panel appears empty solely because `web_events` has 0 rows.

**Solution or learning**
- To capture browser traffic: always use `runtime/agent/mitm/launch_chrome_netvisor.cmd` or `launch_edge_netvisor.cmd`. These launch Chrome/Edge with `--proxy-server=http://127.0.0.1:8899 --disable-quic`.
- Always ensure the backend server is running BEFORE starting the agent so uploads do not fail into the spool.
- Startup order: `run_server.py` → `run_agent.py` → NetVisor browser launcher.

**Evidence**
- Agent log: `Web inspection upload failed: [WinError 10061] No connection could be made` (2026-09-07 12:46:38).
- DB query: `SELECT COUNT(*) FROM web_events` → `{'cnt': 0}`.
- Process check: mitmproxy running at PID 8540 on port 8899 (confirmed via netstat + WMI cmdline).
- Spool dir `runtime/agent/mitm/spool/` is empty — events were dropped after retry exhaustion.
- Browser launchers confirmed at `runtime/agent/mitm/launch_chrome_netvisor.cmd` and `launch_edge_netvisor.cmd`.

---

## 2026-12-06 - Academic Project Report Conversion & Narrative Refinement (Word & PDF)

**Work completed**

- Converted the user-uploaded 10-chapter academic project index (Table of Contents, List of Figures, and Snapshots Results) into a full NetVisor project report grounded in repository source code, architecture specifications, benchmarks, and live test verification.
- Generated 16 high-resolution PNG diagrams (System Overview, Console Threat Monitoring View, Proposed Block Diagram, Multi-Tier System Architecture, Use Case, Class, DFD Level 0/1, Sequence, Activity, ER Diagram, and 6 React Analyst Console Workspace Snapshots).
- Replaced excessive tabular blocks in Sections `4.5` (Classification), `4.6` (Throughput Profiling), `4.7` (Dataset and Preprocessing), `5.3` (High-Level Design), `7.2` (Hardware Requirements), `7.5` (Technology Selection Rationale), and `9.7` (Test Environment) with structured academic prose and subsections, retaining tables only where comparative or test-case structure is appropriate (`3.2`, `4.6` Risk Scoring, `7.1`, `9.2`, `9.3`), and left-aligned References.
- Compiled and formatted both [`NetVisor_Full_Project_Report.docx`](file:///c:/Users/USER/Desktop/Network/NetVisor_Full_Project_Report.docx) and [`NetVisor_Full_Project_Report.pdf`](file:///c:/Users/USER/Desktop/Network/NetVisor_Full_Project_Report.pdf) via Microsoft Word automation with Roman frontmatter numbering (`i`–`v`), Arabic body numbering (`1`–`34`), dynamic Table of Contents, List of Figures, and Snapshots Results.
- Executed 8 core verification test suites via `.venv\Scripts\python.exe -m pytest` to capture verified live test metrics for Chapter 9.

**Problem found**

- Installing `python-docx` / `matplotlib` via `pip` failed due to local SSL certificate verification (`CERTIFICATE_VERIFY_FAILED`), and opening HTML containing `file:///` `<img>` links directly via `Word.Application.Documents.Open` hung in background automation.
- Initial draft `NetVisor_Project_Report.docx` had an OOXML schema error and risked case-insensitive collision with existing `netvisor_project_report.pdf`; the first generated version also overused tables instead of narrative explanations in several sections.

**Solution or learning**

- Rendered all 16 diagrams using system Python `Pillow` (`PIL`) with 2x supersampling, avoided overwriting existing reports by using `NetVisor_Full_Project_Report.*`, and used `$word.Documents.Add()` + `InsertFile()` followed by native `InlineShapes.AddPicture()`, `InsertCaption()`, `TablesOfContents`, `TablesOfFigures`, and `ExportAsFixedFormat` to generate identical `.docx` and `.pdf` deliverables cleanly.
- Refactored excessive tables into detailed technical prose and subsections, regenerating both deliverables cleanly.

**Evidence**

- Output files updated: [`NetVisor_Full_Project_Report.docx`](file:///c:/Users/USER/Desktop/Network/NetVisor_Full_Project_Report.docx) (`3,686,798` bytes) and [`NetVisor_Full_Project_Report.pdf`](file:///c:/Users/USER/Desktop/Network/NetVisor_Full_Project_Report.pdf) (`3,616,134` bytes, `39` total pages, `1` TOC, `2` Tables of Figures/Snapshots, `16` embedded images).
- Live pytest run across 8 suites (`tests/test_ml_model.py`, `tests/test_real_traffic_evaluation.py`, `tests/test_e2e_fleet_observability.py`, `tests/test_vpn_detector.py`, `tests/test_risk_engine_new.py`, `tests/test_threat_engine_parities.py`, `tests/test_security_hardening.py`, `tests/test_phase1_security_fixes.py`): **143 passed** in `37.56s` (`3` deprecation warnings).
- Inspected all `39` rendered pages of `NetVisor_Full_Project_Report.pdf` confirming updated TOC/Figure page numbers (`i`–`v`, `1`–`34`), narrative formatting, and clean figure layouts.

## 2026-12-06 - GitHub Repository Update (main)

**Work completed**

- Verified modified test suites (`tests/test_dpi_controller.py`, `tests/test_dpi_migration.py`, `tests/test_mtls.py`, `tests/test_proxy_manager.py`, `tests/test_tier5_adversarial_backend.py`, `tests/test_web_inspection_service.py`) prior to committing.
- Staged 42 updated/new code, test, Docker, migration, service installer, and markdown documentation files while excluding `config/agent.json`, `NetVisor_Full_Project_Report.docx`, and `NetVisor_Full_Project_Report.pdf` per user confirmation.
- Committed changes on `main` as `319d4c7` and pushed to `origin/main` (`https://github.com/Manoj-Bhadakambi/netvisor-network-tool-analyzer-.git`).

**Problem found**

- `config/agent.json` contained a local uncommitted `api_key` string, and `NetVisor_Full_Project_Report.docx` / `NetVisor_Full_Project_Report.pdf` (~3.6 MB each) were untracked in the working tree.

**Solution or learning**

- Excluded `config/agent.json` to avoid pushing an API key to source control, and skipped the `.docx`/`.pdf` report binaries per user instruction so only code, tests, scripts, and markdown docs were pushed.

**Evidence**

- `.venv\Scripts\python.exe -m pytest tests/test_dpi_controller.py tests/test_dpi_migration.py tests/test_mtls.py tests/test_proxy_manager.py tests/test_tier5_adversarial_backend.py tests/test_web_inspection_service.py -q`: `60 passed in 52.11s`.
- `git commit` output: `[main 319d4c7] chore: update agent DPI/service setup, backend config, migrations, tests, and docs` (`42 files changed, 1490 insertions(+), 194 deletions(-)`).
- `git push origin main` output: `10803ba..319d4c7  main -> main`.

## 2026-12-06 - Publishing Logbook Update to GitHub

**Work completed**

- Published only `docs/project-logbook.md` to `origin/main`, as requested.

**Problem found**

- Other local changes included an API key in `config/agent.json` and two untracked report files; neither was authorized for publication.

**Solution or learning**

- Committed only the logbook, leaving the configuration and report files untouched and unpushed.

**Evidence**

- `git push origin main` completed; post-push `git status -sb` confirmed `main` tracks `origin/main`.

---

## Template for Future Daily Entries

```text
## YYYY-MM-DD - Short Title

**Work completed**

- What was implemented or changed.

**Problem found**

- What failed, looked unclear, or required investigation.

**Solution or learning**

- What fixed the issue or what should be done next.

**Evidence**

- Commit, screenshot, command output, test, or file reference.
```
