[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)

---

# Arista AVA: AI-Driven Operations Across the Arista Portfolio

**✍️ Authors:** Snezhy Neshkova

## Overview

Arista Autonomous Virtual Assist (**AVA**) is the AI layer that runs across Arista's portfolio. It is built on the Arista EOS Network Data Lake (NetDL), which collects real-time telemetry from many network domains into one view of the whole network.

## Where AVA runs

This article explains where AVA runs across the Arista portfolio to provide unprecedented level of visibility and AIOps functions across multi-domain architecture including data center, campus, public clouds and WAN.

### CloudVision (Data Center and Campus)

- **AVA** is the AI assistant in CloudVision which helps retrieve network data, device and compliance status, events, bug exposure, and configuration changes.

- The Network Operator may ask **AVA** to run troubleshooting tools: ping, traceroute, and EOS commands from chosen devices.

- **AVA Events** raises high-signal alerts, for example unusual jitter, failing optics, or low disk space.

- **AVA Insights** investigates issues on its own initiative and alerts operators before they ask.

### Campus Wired and Wireless (CV-CUE)

Embedded directly within CV-CUE, **AVA** correlates wired switch telemetry with wireless client experience.

- The assistant leverages skill documents, performs endpoint searches, and checks Wi-Fi connectivity records.

- It can run continuous reachability tests to isolate issues or misconfiguration.

- **AVA** can initiate synthetic client connectivity tests run by the AP multi-function fourth radio, allowing AVA to validate end-to-end network resolution directly from the client's perspective.

### CloudVision AGNI (Arista Guardian for Network Identity)

Within AGNI, **AVA** provides a conversational interface "to configure, troubleshoot and analyze NAC policy configurations," with recommendations based on the problem context. For example, an administrator asks, *"why is a user not able to connect?"* AVA confirms and reports on user's onboarded devices, last action, and the actual cause of failure.

### Arista NDR (Network Detection and Response)

- **AVA Sensors,** available in physical, virtual and cloud form factors, inspect traffic traversing the customer network and perform deep packet inspection.

- The **AVA Nucleus** collects and analyses data from the sensors to uncover malicious intent.

AVA tracks entities (users, devices, applications) rather than bare IP addresses. It classifies attacker tactics, techniques and procedures without decrypting traffic, and it gathers threat intelligence automatically to check for lateral movement.

When NDR detects a threat, it works with CV AGNI to quarantine the device or reduce its access.

### VeloCloud SD-WAN (VeloCloud Orchestrator)

**Edge Threat Management (ETM)**, managed by VeloCloud Orchestrator, uses **AVA** for AI-driven policy intelligence.

**AVA** looks at the security policies configured in the VCO, validates the integrity and proper use of the policy, and helps the NetOps team track errors or misconfiguration.

## Why deploy across domains

AVA can only correlate the domains it can see. Each additional domain deployed (CloudVision, AGNI, NDR, CV-CUE, VeloCloud) adds context to NetDL. With more domains, AVA can move from troubleshooting one box or one domain to the multi-domain event correlation and automated root-cause analysis.

## Design principles and use cases

**Safe by design.** **AVA** never makes configuration changes or impacts live traffic. The human-in-the-loop design ensures that any corrective adjustments are approved before applied in the network. It also respects the active user's CloudVision permissions.

**Private and secure.** **AVA** sessions stay within the customer environment, and customer data is never used for AI training or shared with another tenant.

**Proactive capacity and reachability monitoring.** **AVA** learns reachability and latency baselines and flags deviations. It also projects hardware table growth, so operators are warned before a switch table overflows.

## Partner Value & Co-Selling Strategy *(suggested content)*

### 1. Use AVA to sell multi-domain deals instead of single products

- **AVA** value grows with each domain a customer deploys. That gives partners a natural expansion path: switching / wireless → CloudVision → AGNI → NDR → VeloCloud.
- **Suggested motion:** start with CloudVision plus **AVA** in the data center or campus. Then position AGNI (identity context) and NDR (threat context) as the inputs that let **AVA** find a root cause across domains.

### 2. Build a services practice around AI operations

- Arista works with the partners to build a high-value services practice utilizing the AI-driven tools to support and manage customers' networks.

### 3. Stand out against legacy vendors

- **AVA** is built on one data lake (NetDL) and one operating system (EOS), not a collection of acquired tools.

- It is safe by design (read-only diagnostics) and private by design (no training on customer data).

**Resources & links:**

- Arista AVA Whitepaper: [arista.com/assets/data/pdf/Whitepapers/Arista-AVA-Whitepaper.pdf](https://arista.com/assets/data/pdf/Whitepapers/Arista-AVA-Whitepaper.pdf)
- Arista CloudVision Help Center: [www.arista.io/help/articles/overview-core-tools-ask-ava](https://www.arista.io/help/articles/overview-core-tools-ask-ava)
- Arista AGNI Datasheet: [arista.com/assets/data/pdf/Datasheets/CV-AGNI-Datasheet.pdf](https://arista.com/assets/data/pdf/Datasheets/CV-AGNI-Datasheet.pdf)
- Arista NDR Whitepaper: [arista.com/assets/data/pdf/Whitepapers/Arista-NDR-WP.pdf](https://arista.com/assets/data/pdf/Whitepapers/Arista-NDR-WP.pdf)
- Arista AI-Driven Zero Trust Brunch: [www.arista.com/en/company/news/press-release/24357-pr-20260721](https://www.arista.com/en/company/news/press-release/24357-pr-20260721)
- Arista AVA – Agentic AIOps Platform and Demo: [https://www.youtube.com/watch?v=h4J1t9I2l1c](https://www.youtube.com/watch?v=h4J1t9I2l1c)

---

[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)
