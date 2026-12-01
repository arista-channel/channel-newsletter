[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)

---

# Keep Your Customers Online When the Cloud Goes Dark!

*Arista Channel Tech Newsletter — December 2026*

*By: Don Ericksen*

## Arista Uptime: Why a Protected Control Plane Matters

### Authors Overview
We all know a cloud-first strategy is where modern networking is headed—and your customers are likely already moving in that direction. But as you're helping them design their next-gen architecture, there's a critical question worth asking: *What happens to their local network if their internet connection drops?*

When a network relies on cloud-based controllers or sends control-plane traffic off-site, an ISP outage doesn't just cut off the internet—it can bring down their entire on-premises operation. For your customers, that means unplanned downtime, frustrated users, and emergency support calls.

With Arista, you can give them the agility of cloud management without putting their local uptime at risk. Here is how our architecture keeps their control plane protected across every domain.

---

# Cloud Agility, On-Premises Resilience

Arista doesn't believe in deploying stripped-down, "lightweight" hardware that relies on an external device to do all the thinking. Our routers, switches, and access points are built to operate independently. Our switches offload telemetry and metadata using a dedicated CPU so forwarding performance is never impacted, and our APs coordinate locally—forming an intelligent neighborhood based on received signal strength from neighboring units.

## Section 1 — Cloud Control and Visibility. Local Uptime.
## Wired: Built for Resilience (DC, Campus & Branch)
Whether in the data center, campus, or branch, Arista's wired architecture keeps routing intelligence local so a WAN disruption never becomes a local outage.

- **One OS Everywhere:** Routers and switches run on a single Extensible Operating System (EOS), keeping operations consistent and predictable across the board.

- **Always Accessible:** Engineers get local Universal CLI access for configuration and troubleshooting via console, SSH, or API—no cloud round-trip required.

- **Local Intelligence:** The control plane (BGP-EVPN, BGP, ISIS, OSPF, MPLS, and more) stays strictly on-premises, ensuring traffic keeps flowing even if the WAN goes down.

![](keep-customers-online/media/image1.png)

***Arista DC, Campus, and Branch Control Plane***


## Wireless: Intelligence at the Edge (Arista WiFi)
By eliminating centralized controllers and keeping management on-site, Arista WiFi ensures wireless connectivity and security stay active even when cut off from the cloud.

- **No Centralized Controllers:** Our fully featured Access Points (APs) run a distributed control plane, eliminating single points of failure.

- **Built-In Security & Monitoring:** A dedicated multifunction radio handles Over-the-Air (OTA) scanning, testing, monitoring, and Wireless Intrusion Prevention (WIPS) locally on the AP.

- **On-Premises Stability:** Client connections and Radio Resource Management (RRM) stay right on-site rather than being shipped off to the cloud—while still supporting a centralized VLAN model via VXLAN tunnel aggregation to Arista switches.

![](keep-customers-online/media/image4.png)

***Arista Wireless Control Plane***


## Section 2 — Extending Resilience to Network Security and Observability
While Arista's security and observability tools are vendor-agnostic—allowing customers to deploy them across multi-vendor environments—they follow the exact same architectural rule: adding visibility and protection should never introduce a new point of failure.

## Zero Trust Networking (ZTN): Local Enforcement
Arista bakes security directly into the network fabric, ensuring user authentication, segmentation, and threat containment continue uninterrupted if cloud services go offline.

- **Security at the Switch:** EOS switches act as the local enforcement point for Identity, Segmentation, Network Detection and Response (NDR), and Encryption.

- **Uninterrupted Authentication:** Arista Guardian for Network Identity (AGNI) supports a fully on-premises control plane—and even if a customer uses cloud-based AGNI, switches can still locally re-authenticate users if the cloud becomes unreachable.

- **Intuitive East-West Traffic Segmentation:** By deploying a ZTX appliance, control plane functions for Multi-Domain Segmentation Service stay right on-site.

- **Proactive Threat Hunting & Containment:** Arista NDR continuously hunts for threats across the network and neutralizes them locally—catching and stopping malicious activity even when traffic is permitted by existing MSS or firewall policies.

![](keep-customers-online/media/image5.png)

***Arista Security Control Plane***


## Observability & Packet Broker: Real Time & Historical Visibility
Arista captures, normalizes, and correlates network telemetry locally—giving customers uninterrupted visibility today and clean, structured data ready for AI operations tomorrow*.*

- **Scalable Local Aggregation:** An on-premises EOS switch fabric aggregates TAP, SPAN, and GRE-SPAN traffic right where it happens.

- **Direct Tool Feeds:** That fabric continuously feeds local tools—like Arista NDR/Recorder Nodes, security SIEMs, and application analyzers—without relying on an active WAN link.

- **Unified Data Lake (NetDL) with CloudVision Uno:** Unifies network, security, and observability telemetry into a single normalized architecture, giving customers full-stack correlation and an AI-ready data foundation without external dependencies

![](keep-customers-online/media/image2.png)

***Arista Packet Broker Control Plane***

## Section 3 - Partner Value & Co-Selling Strategy
Our competitors often pitch "cloud-managed" as a feature, glossing over the fact that their hardware turns into a brick when the WAN link fails. Helping your customers see that architectural difference is one of the easiest ways to win the deal.

Here is how to position this advantage in your sales cycle:

1.  **Ask the "Unplug the WAN" Question Early:** During discovery, ask the customer's engineering team what happens to their wireless clients, VLAN segmentation, and user authentication if their primary and backup ISP circuits go down simultaneously. Most cloud-dependent vendors fail this test immediately.

2.  **Run a Side-by-Side "Pull the Plug" Bake-Off:** Set up a competitive Proof of Concept (PoC) in a lab environment. Simulate a WAN outage by physically disconnecting the upstream internet link, then test local client roaming, switch CLI access, and local re-authentication. Seeing a competitor's APs drop clients while Arista keeps running closes deals faster than any slide deck.

3.  **Engage Arista SEs for a ZTN & Observability Demo:** Bring in your Arista Systems Engineer to demonstrate CloudVision Uno and local NDR containment. Showing IT leaders how they can consolidate packet brokers, segmentation, and Wi-Fi management onto one resilient platform expands your deal size while reducing their operational risk.

**Ready to put Arista's architecture to the test?** Don't just tell your customers about local resilience—show them. Reach out to your local Arista Channel Systems Engineer (SE) today to schedule a side-by-side "Pull the Plug" PoC lab, request NFR demo gear, or register your next campus and branch opportunity!

![](keep-customers-online/media/image3.png)

***Arista Unified Cloud Managed Architecture***

**Resources & links:**

- Arista Video (Ken Duda): [Arista EOS: A Tale of Opposite Architectures](https://www.arista.com/en/solutions/cloud-networking/media)

- Arista Video (Ken Duda): [Arista Networks Cognitive Management Plane](https://www.youtube.com/watch?v=rp6Gj3Jc31M)

- Arista Video (Jatin Parekh): [Arista WiFI Network Architecture: Distributed Control Plane](https://www.youtube.com/watch?v=sLD3lA1tUOc)

- Whitepaper: [EOS: the Modern Cloud Network Operating System](https://www.arista.com/assets/data/pdf/EOSWhitepaper.pdf)

---

[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)
