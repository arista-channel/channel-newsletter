[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)

---

**PARTNER ENGINEERING EXCHANGE**

# Orchestration, Timing and Visibility for the IP Media Network

*By Ryan Morris and Paul Mancuso*

*A value summary of how Arista EOS, Media Control Service, Precision Time Protocol (PTP), CloudVision and the IP Jackfield™ help partners deliver — and win — SMPTE ST 2110 networks that customers can see into and trust*

---

### Authors Overview

This is the third installment in our series on Arista's Media and Entertainment networking. It distills the first two articles — *The Arista Advantage in IP Broadcast* and *Illuminating an IP Media Fabric* — into one value summary of how Arista delivers trusted, visible and deterministic SMPTE ST 2110 networks, and adds how that approach compares with the alternatives partners meet in the field.

**Why read it:** you will come away with the specs, differentiators, competitive talking points and discovery questions to lead and win an IP media opportunity — in broadcast and in the enterprise, education, healthcare and worship customers now building the same workflows.

# Section 1 — Technical Highlights and Platform Specifications

## Why SMPTE ST 2110 changes what the network must do

*About this article:* it summarizes the value case from our June 2026 article, *The Arista Advantage in IP Broadcast* (multicast orchestration, PTP and partner ecosystem), and our September 2026 article, *Illuminating an IP Media Fabric* (Arista's media monitoring ecosystem), then adds the competitive context partners need.

Media and entertainment is no longer for only the national broadcaster or the global sports franchise. Fortune 500 enterprises, financial institutions, universities, hospitals and houses of worship now run live IP video for town halls, distance learning, training and clinical distribution. Many are following the path broadcasters pioneered over the past decade: from SDI to **SMPTE ST 2110**.

Components of the SMPTE ST 2110 suite of standards break uncompressed signal into discrete **essences** — video, audio and ancillary data (captions, timecode), or SMPTE ST 2110-20, -30, and -40, respectively. The vast majority of media entities distribute these essences as multicast. That gives huge format flexibility, but it changes the network's job:

![](ip-media-orchestration/media/image1.png)

*Figure 1. The individual essences that make up a complete ST 2110 signal. One source can generate several audio and ancillary streams.*

- **Routing one logical source (CAM-1, for example) can mean moving multiple multicast groups at once**, and the video flow alone can reach 10.6 Gbps.

- **IGMP and PIM are not bandwidth- or topology-aware.** Nothing in traditional multicast protocols prevents oversubscription of network links.

- **Failure becomes invisible.** In SDI, a dark monitor told you where to look. In IP, a microburst three hops away degrades a stream with no cable to point at — and ST 2022-7 redundancy quietly masks the first failure until the second leg fails.

The bandwidth involved leaves no room for guesswork:

| **Format (10-bit 4:2:2)** | **Approx. bitrate per flow** | **Flows per 100G link** |
|------------------------|------------------------|------------------------|
| 720p/59.94 | 1.2 Gbps | ~80 |
| 1080i/59.94 | 1.3 Gbps | ~75 |
| 1080p/59.94 | 2.65 Gbps | ~37 |
| 2160p/59.94 (UHD) | 10.6 Gbps | ~9 |

*Bitrates include RTP/UDP/IP/Ethernet overhead and derive from SMPTE ST 2110-20 active-picture sampling (e.g., 1920 × 1080 × 20 bits × 59.94 fps ≈ 2.49 Gbps payload). Flows-per-link is simple division with no headroom; real designs reserve margin. 12-bit and 4:4:4 formats are proportionally higher.*

With video flows at the above rates being distributed on the same network as audio flows and ancillary flows in the low Mbps range, understanding the distribution models of multicast becomes even more critical to ensure there are no output discards to damage signal integrity.

## Technical highlights

Arista addresses the three problems above — deterministic delivery, precise timing and real visibility — with five building blocks that share one operating system and one open telemetry foundation.

### 1. Arista EOS with native streaming telemetry

- Every switch keeps its full state in the **SysDB** database and **pushes** changes as they happen, at sub-second granularity, rather than waiting to be polled.

- The open interface is **gNMI with OpenConfig models**, so in addition to CloudVision, a plethora of third-party collectors can subscribe to the same stream at the same time.

- Isolated, restartable software processes, driven through a publish-subscribe-notify architecture, provide fault containment under the load of tens of thousands of multicast groups — a design proven in high-frequency trading and hyperscale cloud, whose multicast and timing demands mirror ST 2110.

### 2. Media Control Service (MCS) — deterministic flow orchestration

- Network-aware middleware between the **broadcast controller** and the fabric. It checks bandwidth across the topology **before** it routes, then programs the multicast forwarding table (MFIB and snooping tables) in parallel across the switches.

- **Prevents excessive bandwidth** of multicast flows from being forwarded through the network by installing policers on the incoming interface of the sender switch. This would include the case where a flow is defined to be 3Gbps but is actually 12Gbps.

- Operators keep the familiar transmitter/receiver matrix view in their controller; there is no dependency on dynamic multicast protocols.

- **Real-time notifications and tally** (Redis publish/subscribe): active senders, receivers and flows plus topology changes — removing the notion that the network is a black box by notifying the controller and monitoring solutions that the flows have: 1) been successfully routed 2) failed to be successfully routed 3) successfully routed, but are now impacted due to link or switch outage

![](ip-media-orchestration/media/image6.png)

*Figure 2. Broadcast controllers and CloudVision use open APIs to MCS, which provisions guaranteed-bandwidth paths through EOS into the spine-leaf fabric.*

### 3. Precision Time Protocol (PTP) with Boundary Clocks

- Arista switches support Boundary and Transparent Clock modes; media designs typically use **Boundary Clock (BC)**, locking to an upstream Grandmaster (GM) and redistributing time to every endpoint.

- A BC works **independently of multicast or unicast routing** — timing does not depend on the flows it is timing.

- **Per-interface message rates**: run SMPTE ST 2059-2 on some ports and AES67 on others, or use the AES-R16-2016 interoperability profile for broad coverage. (Connected interfaces must agree, especially on the Announce interval.)

- Telemetry: Gain access to clock quality (Offset from Master, Mean Path Delay, Skew) metrics on a per hop basis and stream to CV or third-party tools

- Security: Take advantage of "ptp role master" and "Acceptable GMID List" to ensure there are no rogue masters in the distribution network

![](ip-media-orchestration/media/image2.png)

*Figure 3. PTP message exchange for a switch in Boundary Clock mode, with message rates tuned per interface.*

### 4. CloudVision — from telemetry to answers

- **Event-driven operation:** thresholds on discards, errors and utilization, plus PTP events such as offset-from-master drift, **Unexpected GMID** (locked to a rogue or wrong Grandmaster) and **Inconsistent PTP Domain ID**.

- **PTP topology overlay** shows which devices are in which domain and which GM each BC follows — "who is my grandmaster, really?" answered at a glance.

- **Time-series history and AQL** (Advanced Query Language) let teams build their own dashboards — per-zone views, PTP "traffic lights", commissioning baselines, and fastdrop detection for mis-provisioned (S,G) sources.

- One multi-domain platform for configuration, change control and Day 2 operations across data center, campus, WAN and media.

![](ip-media-orchestration/media/image4.png)

*Figure 4. CloudVision PTP topology: each Boundary Clock and the Grandmaster it is locked to.*

### 5. The IP Jackfield™ — inspect any flow, anywhere

- Developed with **Providius** on **Arista DANZ Monitoring Fabric (DMF)**. It recreates the SDI patch-bay feel of a broadcast workflow: select a flow and a location, and see the signal.

- **Discover** → Providius NVRT reads MFIB and IGMP snooping state over gNMI. **SPAN** → it pushes a mirror session to the production switch over gNMI. **Steer** → DMF policy delivers the flow to the right probe.

- DMF switches do not participate in PIM or IGMP, so monitoring is **independent of the multicast protocols and the broadcast controller** — you can still see the network when the controller is the problem.

- A small, shared pool of probes (e.g., Providius Broadcast Media Guard for frame loss, freeze, jitter and timing analysis) covers the whole plant.

![](ip-media-orchestration/media/image3.png)

*Figure 5. The IP Jackfield: any flow, at any point, presented to a shared pool of monitoring tools.*

## Platform specifications

Typical building blocks in an Arista IP media design. Confirm exact models and scale against current datasheets for each opportunity.

| **Component** | **Role** | **Key specifications** |
|-----------------|------------------|-------------------------------------|
| **Arista fixed and modular platforms (e.g., R-Series and X-Series)** | Media spine and leaf, high-performance fabric | Scalable throughput and port densities (ranging from 10G/25G to 100G/400G variants), low latency, native IEEE 1588 PTP support (T-GM, T-BC, T-TSC), and extensive multicast routing scale. |
| **Media Control Service** | Deterministic multicast orchestration | CVX application; HA cluster of 3 nodes (1 master, 2 standby) behind a virtual IP; REST APIs for discovery and provisioning; streaming notification API; ST 2110, ST 2022 (incl. 2022-7) and AES67 flows; tested to 500,000 multicast flows; maintenance mode, consistent-hash load sharing and multi-zone orchestration |
| **PTP (EOS)** | Plant timing | Boundary and Transparent Clock; SMPTE ST 2059-2, AES67 and AES-R16-2016 profiles; per-interface message rates; offset-from-master, mean path delay and skew history streamed to CloudVision |
| **CloudVision (CVP / CVaaS)** | Telemetry, events, automation | Time-series database; multicast table updates; PTP overlay and events; AQL dashboards (CVP 2021.3.0+) and notebooks (2023.1.0+) |
| **DMF + Providius NVRT / BMG** | IP Jackfield flow inspection | gNMI/eAPI-driven SPAN; REST integration with DMF controller; ACL filtering of multicast flows and forwards to specified tool for analysis |

# Section 2 — Arista's Technical Benefits and Deployment Use Cases

## What differentiates Arista

Many vendors can forward multicast. The difference shows up at 03:00 during a live event, when something is wrong and the team needs to know **where** — fast. Finding a fault, not fixing it, is where most of the mean time to repair goes; everything below targets that.

### The value in one table

Every business case for ST 2110 promises the same outcomes. Each one turns into a specific demand on the network — and that is where Arista's value sits. Use this table to connect a customer's goals to the capabilities in Section 1.

| **Business outcome** | **What the network must do** | **How Arista delivers it** | **How the customer measures it** |
|---------------|-------------------|----------------------|-----------------|
| **Workflow agility** (software re-patching) | Program flows deterministically and in parallel without oversubscribing any link | MCS checks bandwidth before routing, reserves it on the path and programs the MFIB in near parallel across the fabric | Route-change time; oversubscription events (target: zero) |
| **Remote production / REMI** | Zero loss over distance, diagnosable from outside the venue | MCS multi-zone orchestration; CloudVision telemetry; IP Jackfield flow inspection | Truck rolls and travel per event |
| **Format flexibility and UHD** | Carry 1.2 Gbps and 10.6 Gbps flows together without one harming the other | Deep-buffer, VOQ 7280R3 where flows converge; per-interface bandwidth reservation | Discards on uplinks; UHD flows per link |
| **Elastic scale** | Keep multicast and PTP stable as flow count grows by an order of magnitude | MCS tested to 500,000 flows; Boundary Clock hierarchy; EOS fault containment | PTP offset and flow count against the commissioning baseline |
| **Convergence** (IT, ProAV, broadcast) | One or more fabrics with one operating model, without a shared fault becoming a shared outage | One EOS image and CloudVision across DC, campus, WAN and media; one telemetry stream for both audiences | Tools and skill sets per team; cross-team escalations |
| **Uptime and MTTR** | Find the fault fast — locating it is most of the outage | Streaming telemetry, PTP-specific events, MCS tally and the IP Jackfield | Mean time to identify; mean time to repair |
| **Investment protection** | Absorb HDR, 4K/8K and new workflows without redesign | Same OS from 10G to 400G; open gNMI/OpenConfig and REST APIs | Forklift upgrades avoided at the next format change |

### Streaming telemetry vs. polling

|  | **SNMP polling** | **EOS streaming telemetry (gNMI)** |
|--------------------|--------------------------|--------------------------|
| Model | Pull on an interval | Push on change |
| Granularity | Typically 1--5 minutes | Sub-second |
| Transient events (microbursts) | Averaged away | Captured |
| Scale behavior | Degrades with device and counter count | Scales with rate of change |
| Cross-device correlation | Poor — unsynchronized samples | Strong — time-stamped state |
| Fit for live media | Insufficient | Fit for purpose |

### Key differentiators

- **Orchestration instead of hope.** IGMP/PIM and LAG hashing place flows statistically. MCS places them deterministically with bandwidth reserved, and because the network now holds a *declared* intent, monitoring becomes a cheap comparison of intent versus actual.

- **Timing you can see.** Per-interface PTP counters (Announce, Sync, Follow-Up, Delay Request/Response) catch both a storm of Delay Requests hitting the control plane and the silent absence of timing messages. CloudVision flags a wrong Grandmaster or wrong domain specifically, rather than a generic "PTP error."

- **One data set, two audiences.** Because EOS telemetry is open, broadcast-oriented tools (e.g., Providius, Skyline) subscribe to the **same telemetry set** as CloudVision and show it as *Cam-1* and *Switcher-Out-1* instead of 239.20.1.14. Engineers argue about interpretation, not whose numbers are right.

- **A patch-bay for IP.** Unlike ad-hoc SPAN — a spare port, a change request and a dedicated probe per tap — the IP Jackfield makes any flow on a connected switch selectable by an operator and pools the probes.

- **The same operating model everywhere.** EOS and CloudVision run the media fabric exactly like the customer's data center and campus: one image, one automation platform, one skill set.

- **People who have run broadcast plants.** Arista's Media and Entertainment Working Group includes engineers from TV stations and major systems integrators, and holds patents on MCS flow routing and management.

![](ip-media-orchestration/media/image5.png)

*Figure 6. CloudVision "Unexpected PTP GMID" event: a switch has locked to an unapproved Grandmaster.*

## How Arista compares

ST 2110 opportunities are generally competitive, often including the customer's incumbent campus or data center vendor in discussions.. The alternatives offered follow recognizable patterns. The table below contrasts those patterns with Arista's approach and gives a question that brings the difference into the conversation — without disparaging anyone.

| **Area** | **Approaches partners often meet** | **Arista's approach** | **Question that exposes the gap** |
|--------------|-------------------|----------------------|------------------|
| **Multicast flow placement** | IGMP/PIM with ECMP or LAG hashing, or bandwidth-aware multicast handled switch by switch | MCS computes the path fabric-wide, reserves bandwidth before routing and programs switches in parallel — no dependence on dynamic multicast protocols | "What stops two UHD flows landing on the same uplink — and who finds out if they do?" |
| **Confirmation to the controller** | The broadcast controller assumes a route exists because it asked for one | MCS publishes active senders, receivers and flows over Redis — a network tally the controller can subscribe to | "How does your controller know the route it requested actually exists?" |
| **Visibility** | SNMP polling every 1--5 minutes; generic PTP alarms; tools that only network engineers use | Sub-second gNMI streaming; specific events for a wrong Grandmaster or domain; the same stream open to broadcast tools | "Would a 5 ms microburst show up in your monitoring?" |
| **Flow inspection** | Route a flow to an analysis tool located somewhere else in the fabric. | IP Jackfield: any flow on a connected switch, selected by the operator, using a shared probe pool | "Can a broadcast engineer look at Camera 1's packets as it enters into the network without interrupting the path?" |
| **Operating model** | Different operating systems, controllers and licenses for campus, data center and media fabric | One EOS image and one CloudVision platform across every domain, with simple licensing | "How many operating systems and management tools will your team run?" |
| **Hardware fit** | One buffer profile used everywhere, whatever the role | Right-sized platforms matched to role (spine, aggregation, or edge); flexible 10G--400G density and proper buffer capability running a single EOS | "Where in this design are microbursts absorbed?" |
| **Media expertise** | General-purpose networking support | Dedicated M&E team who worked in the broadcast industry; MCS patents; AMWA board and JT-NM Tested participation; tested integrations with major controller vendors | "Who will you call 90 seconds before air?" |

The pattern behind the table: **bandwidth-aware multicast is one capability, not the solution.** A customer needs deterministic placement, a tally back to the controller, timing they can see, flow inspection on demand and one operating model — and these must share a single telemetry foundation. That combination is where Arista is strongest.

## Deployment use cases

### Broadcast production and news facilities

**What customers can do:** replace SDI routers with a redundant ST 2110 fabric, controlled from the existing broadcast controller through MCS, with CloudVision for Day 2.

### OB trucks, REMI and multi-site production

**What customers can do:** interconnect trucks and venues with the studio core, and use MCS **multi-zone orchestration** (MCS-to-MCS, MCS-to-IGMP/PIM, or via super-spine) to pass flows between independently managed zones. Arista's *SMPTE ST 2110 & OB Truck Interconnectivity Deployment Guide* covers the design.

### Enterprise, education, healthcare and houses of worship

**What customers can do:** run broadcast-quality town halls, lecture capture, training and clinical video on the same EOS and CloudVision stack as the rest of the network, adding MCS and PTP only where ST 2110 or AES67 is needed.

### Commissioning and ongoing assurance

**What customers can do:** capture a **golden baseline** at commissioning — PTP offsets, path delays, per-flow bandwidth and utilization under known load — then alarm on deviation, and customized dashboards via AQL to prove a maintenance window changed nothing.

### Troubleshooting a live event (illustrative)

**What customers can do:** a CloudVision event flags rising discards on a spine uplink; the operator opens the flow in the IP Jackfield at the leaf feeding the switcher, confirms the picture impairment on a Providius probe, and uses MCS state to see which reserved flows share that link — all from tools that share the same telemetry.

# Section 3 — Partner Value and Co-Selling Strategy

## Where partners add value

- **Design and integration.** ST 2110 projects require a scalable design, accurate and resilient PTP architecture, MCS integration with the broadcast controller, and a monitoring layer designed *with* the fabric, not after it.

- **Ecosystem integration.** Arista works closely with broadcast control vendors — **Evertz, EVS, Imagine Communications, Lawo and Nevion** — and monitoring/observability partners **Providius and Skyline**. Partners who can stitch these together own the customer relationship.

- **Services attach.** Commissioning baselines, AQL dashboard development, operator training and managed monitoring are natural recurring services on top of the network sale.

- **New markets.** The same design now applies to enterprise, SLED, healthcare and worship customers who have AV budgets and IT teams already running Arista.

## Co-selling plays

1.  **Lead with the readiness assessment.** Use the discovery questions below to surface risk before the customer commits to a design.

2.  **Sell the full stack, not just switches.** Position the fabric, MCS, PTP, CloudVision and the IP Jackfield together; each covers what the others cannot.

3.  **Engage the broadcast controller vendor early.** Confirm MCS integration and the tally/notification workflow with the customer's chosen controller.

4.  **Bring both audiences into the room.** Show network engineers the telemetry and broadcast engineers the mnemonic-based views of the same data.

5.  **Engage Arista's M&E team** for architecture reviews, demos and proofs of concept: media-ent@arista.com.

### Discovery questions to ask the customer

- Does the current network actively prevent link oversubscription when routing large uncompressed video flows?
- Do network and broadcast controllers share one real-time view of topology and bandwidth?
- Will you get immediate, actionable alerts if a media flow fails or a Grandmaster loses sync — or would you find out from the audience?
- Can your broadcast engineers inspect a specific flow at a specific point without raising a network change request?
- Did you capture a timing and bandwidth baseline at commissioning?

## Winning the competitive conversation

Partners will hear the same objections on most media opportunities. Suggested responses:

1.  **"Our IGMP/PIM network works today."** It works until the plant fills. As flow count grows, hashing eventually places two heavy flows on one link, and nothing tells the controller. Offer the readiness assessment and ask how the network would report that event.

2.  **"Our incumbent's switches have a bandwidth-aware multicast feature."** Agree that it matters, then widen the view: is it fabric-wide, does it confirm routes back to the controller, and can broadcast tools subscribe to the same telemetry? Bandwidth awareness is one of the five building blocks in Section 1.

3.  **"Switches are a commodity — we'll buy on price per port."** Price per port is visible; the cost of locating a fault during a live event is not. One OS, one management platform, pooled monitoring probes and fewer escalations lower total cost. Oversubscription is a budget decision with a picture-quality consequence — make it with the numbers in Section 1.

4.  **"We don't have broadcast engineers."** That is the enterprise norm and an Arista strength: the media fabric runs on the same EOS and CloudVision the IT team already knows, operators see mnemonics like *Cam-1* rather than multicast addresses, and partners can supply design and managed services.

5.  **"We'll add monitoring later."** Retrofitting is harder and more expensive, and a commissioning baseline cannot be recreated afterwards. Position the IP Jackfield and CloudVision as part of the design, not a phase-two option.

### Where to find displacement opportunities

- **SDI router end-of-life or UHD upgrades** — the move to ST 2110 forces a network decision.

- **OB truck and REMI refreshes** — templated, repeatable designs suit Arista and partner services.

- **Existing Arista data center or campus customers** with AV, broadcast or events teams — one operating model is an easy story.

- **Enterprise, education, healthcare and worship** customers adding live production — studio-grade capability with enterprise operations.

## Three design recommendations to share with customers

1.  **Design the monitoring layer with the fabric** — and keep it independent of the orchestration layer so you can still see the network when the controller is the problem.

2.  **Capture a golden baseline at commissioning.** It is nearly impossible to reconstruct later.

3.  **Instrument for both audiences from day one.** Retrofitting broadcast semantics onto network-shaped monitoring is much harder than planning two views of one data set.

## Resources

- *[The Arista Advantage in IP Broadcast](/channel-newsletter/2026.2/)* — Partner Engineering Exchange, June 2026 (part 1 of this series)

- *[Illuminating an IP Media Fabric: Arista's Media Monitoring Ecosystem](/channel-newsletter/2026.3/assets/IP_Media_Fabric_Monitoring_Ecosystem/)* — Partner Engineering Exchange, September 2026 (part 2)

- [Arista Media & Entertainment solutions](https://www.arista.com/en/solutions/media-entertainment/streaming-content)

- [Multicast Orchestration with Arista Media Control Service (white paper)](https://www.arista.com/assets/data/pdf/Whitepapers/MCS-WP.pdf)

- [MCS Feature Update (white paper)](https://www.arista.com/assets/data/pdf/Whitepapers/MCS-Feature-Update-WP.pdf) — maintenance mode, load sharing, multi-zone

- [IP Jackfield™ Solution Brief](https://www.arista.com/assets/data/pdf/Whitepapers/Arista-IP-JackField-Solution-Brief.pdf)

- [SMPTE ST 2110 & OB Truck Interconnectivity Deployment Guide](https://www.arista.com/assets/data/pdf/SMPTE-ST2110-OB-truck-interconnectivity-Deployment_Guide.pdf)

- [Arista Precision Time Protocol technical solution guide](https://solutions.arista.com/hubfs/Arista/Datasheets/Technical_Solution_Guide___Precision_Time_Protocol.pdf)

- [7280R3 Series data sheet](https://www.arista.com/assets/data/pdf/Datasheets/7280R3-Data-Sheet.pdf)

- [SDN with OpenConfig (white paper)](https://www.arista.com/assets/data/pdf/Whitepapers/SDN-with-OpenConfig-WP.pdf)

- [CloudVision AQL reference](https://aql.arista.com)

- [Media Control Service webinar](https://www.arista.com/en/15637-media-control-service-webinar)

- [SVG Europe: ITN chooses Arista for ST 2110 upgrade](https://www.svgeurope.org/blog/news-roundup/itn-choose-arista-networks-for-major-smpte-st2110-media-network-upgrade/) — third-party

- [JT-NM Tested catalog (SMPTE ST 2110)](https://static.jt-nm.org/documents/JT-NM_Tested_Catalog_ST2110_Full-Online-2022-08.pdf) — third-party interoperability testing

- [IDC: Ethernet switch market surges 43.4% to \$18.9B in 2Q26](https://www.idc.com/resource-center/blog/ethernet-switch-market-surges-43-4-to-18-9b-in-2q26-as-ai-infrastructure-demand-drives-record-datacenter-spending/) — third-party market data

- [tpc / SRF Zurich case study](https://www.arista.com/assets/data/pdf/CaseStudies/Arista_tpc_CaseStudy.pdf) — competitive tender, 30,000-stream ST 2110 network

- [SVG: Entain New Zealand future-proofs with Lawo, Arista and Meinberg](https://www.sportsvideo.org/2024/10/23/entain-new-zealand-future-proofs-customer-experience-with-lawo-arista-and-meinberg/) — third-party

- [Arista broadcast and real-time media solutions and case studies](https://www.arista.com/en/solutions/media-entertainment/broadcast-real-time)

**Standards referenced:** SMPTE ST 2110-10/-20/-21/-30/-40; SMPTE ST 2059-1/-2; SMPTE ST 2022-7; AMWA IS-04, IS-05, IS-07; AMWA BCP-008-01/-02; EBU Tech 3371.

**Contact:** media-ent@arista.com

## Quick glossary

| **Term** | **Meaning** |
|----------------|--------------------------------------------------------|
| Essence | An individual ST 2110 stream — video, audio or ancillary data |
| GM / BC | Grandmaster clock / Boundary Clock |
| BMCA | Best Master Clock Algorithm — elects the Grandmaster |
| MCS / CVX | Media Control Service, running on CloudVision eXchange |
| MFIB | Multicast forwarding information base |
| gNMI / OpenConfig | Open streaming telemetry and configuration interface / vendor-neutral data models |
| DMF | DANZ Monitoring Fabric — Arista's packet-broker fabric |
| NVRT / BMG | Providius Network Visualization & Real-time Telemetry / Broadcast Media Guard |
| AQL | Advanced Query Language for CloudVision telemetry |
| REMI | Remote Integration Model (remote production) |
| Tally | Confirmation that a source is live or routed |

---

[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)
