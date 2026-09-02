[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)

---

# The Unified Edge: VeloCloud SD-WAN Adds Integrated Edge Threat Management

*Arista Channel Tech Newsletter — September 2026*

*By Miguel Balagot*

## Partner Engineering Exchange Guidelines

### Authors Overview

Arista has embedded Edge Threat Management (ETM) — enterprise-grade firewall, IDS/IPS, and URL/DNS/Geo-IP filtering — directly into the VeloCloud SD-WAN edge, ending the need for a bolted-on branch firewall box. Read this if you're scoping branch refreshes, security add-ons, or multi-vendor consolidation deals: it changes the SKU conversation from "sell a firewall" to "enable a feature already on the box your customer is buying."

---

# The Unified Edge: VeloCloud SD-WAN Adds Integrated Edge Threat Management

## Section 1 — Technical Highlights & Platform Specifications

**The problem this solves.** Most branch closets today run four separate boxes — SD-WAN edge, perimeter firewall, LAN switch, and Wi-Fi AP — each from a different vendor, each with its own OS, dashboard, and patch cycle. That sprawl is also where attackers look first: security policy that's decoupled from local routing creates blind spots between the AP, the switch, and the SD-WAN edge that a hardened cloud SASE stack never touches.

**What's new?** VeloCloud SD-WAN now ships with **Edge Threat Management (ETM)** running natively on the edge appliance — not as a second box, but as licensed functionality on hardware you're already deploying.

**Core ETM capabilities:**

- Stateful firewall with zone-based segmentation
- Intrusion Detection & Prevention (IDS/IPS)
- URL categorization & filtering
- Geo-IP filtering and DNS filtering
- Application identification / classification
- Network Address Translation (NAT)
- Denial-of-Service (DoS) protection
- Dynamic external IP/URL blocklists
- IP/URL reputation service
- Time-based and zone-based policy objects

**Platform specifications:**

| Item | Detail |
|---|---|
| Supported edges | 710-W, 710-5G, 720, 740, 4100, 5100, plus Virtual/AWS/Azure/GCP |
| Minimum software | Release **7.0.1F** |
| Management | Centralized in VeloCloud Orchestrator (VCO) — cloud-hosted or on-prem |
| Licensing model | Add-on SKU (`SDEX-ETM-*`) tied to the SD-WAN bandwidth tier |
| Bandwidth tiers | 10M / 30M / 50M / 100M / 200M / 500M Mbps, 1G / 2G / 10G / 40G / 100G Gbps |

**Action item for SEs:** before quoting ETM, confirm the target edge is on 7.0.1F or later — this is the most common deployment blocker you'll hit in the field.

---

## Section 2 — Arista's Technical Benefits & Deployment Use Cases

**How this differs architecturally from a bolt-on firewall approach:**

- **One shared source of network configuration.** ETM policy is built in VCO on top of the same routing and segmentation data VeloCloud already maintains — not a separate rule base kept in sync by hand with a standalone firewall.
- **No new box, no new footprint.** Where a typical multi-vendor branch stacks an SD-WAN router, a firewall appliance, a switch, and an AP, ETM removes one of those tiers entirely — fewer licenses, less rack/power draw, one fewer vendor's patch cadence.
- **Filtering at the earliest hop.** Because inspection runs on the same device doing the routing, traffic is filtered at the point of origination rather than forwarded to a separate inspection tier.
- **AI-assisted policy management.** Ask AVA (built on Arista's Autonomous Virtual Assist and NetDL — Network Data Lake — architecture) is integrated into VCO to explain multi-site policies in plain English and simulate how a traffic flow will be handled before a config change is pushed.

**Deployment use cases:**

- **Retail / distributed branch:** dozens to hundreds of small sites where a dedicated on-site firewall admin isn't realistic — centralized VCO policy pushes to every site at once.
- **Healthcare clinics:** local IoT (badge readers, HVAC, imaging equipment) segmented from clinical/PHI traffic without a second appliance to certify and patch.
- **Financial services branches:** consistent, auditable zone-based policy across every branch from one console — useful for compliance reporting.
- **Manufacturing / industrial sites:** OT and IT traffic segmented at the edge, with IDS/IPS watching for lateral movement from compromised IoT devices.

**Demo:** ETM + VCO's Ask AVA policy explain/simulate workflow is demo'd live — ask your Arista SE to set up a walkthrough for your next customer call.

---

## Section 3 — Partner Value & Co-Selling Strategy

**Why this matters for your pipeline:**

- **Upsell, not a new deal.** If your customer already has (or is evaluating) VeloCloud SD-WAN, ETM is an add-on SKU on the same quote — a shorter sales cycle than introducing a standalone firewall vendor.
- **Displacement angle.** For accounts running a legacy multi-vendor branch stack, lead with the consolidation story: fewer boxes, one management pane, one renewal date. A clean wedge into accounts paying maintenance on 3-4 separate vendors per site.
- **SIEM/NDR integration.** ETM integrates with major SIEM platforms and with Arista NDR for threat intelligence — useful when a customer's security team wants assurance their existing SOC tooling still gets the telemetry it needs.
- **Licensing conversation.** Because ETM SKUs are bandwidth-tiered and require the matching SD-WAN bandwidth license, this is a straightforward line-item addition to an existing VeloCloud quote — not a separate contract or procurement cycle.

**Resources & links:**

- Blog: [The Unified Edge for a Secure Branch](https://blogs.arista.com/blog/the-unified-edge-for-a-secure-branch)
- Data sheet: [VeloCloud SD-WAN Edge Threat Management](https://www.arista.com/assets/data/pdf/Datasheets/Arista-VeloCloud-SD-WAN-Edge-Threat-Management-Data-Sheet.pdf)
- Solutions page: [SD-WAN Security](https://www.arista.com/en/solutions/sd-wan/sd-wan-security)
- For SKU/pricing detail or a live Ask AVA demo, contact your Arista channel systems engineer.

---

*Sources cited in the original Arista blog: Gartner, "Predicts 2022: Consolidated Edge and Security Will Improve Performance and Manageability" (2022); IDC, "The State of Network and Network Security Automation" (2021); Forrester, "The Cost Of Manual Network Operations" (2019).*

---

[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)
