[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)

---

> **Illuminating an IP Media Fabric**
>
> Arista's Media Monitoring Ecosystem
>
> By Ryan Morris and Paul Mancuso

# The Problem with a Network You Cannot See

Adopting IP-based broadcast workflows like SMPTE ST 2110 resolves the scalability issues inherent in baseband environments and provides unparalleled flexibility compared to SDI. It also introduces a set of new challenges --- and three of them determine whether the transition feels like an upgrade or a liability:

- **How can you eliminate the network's black box concept?**

- **Which method do you use to inspect a flow at a specific network point to identify where errors occur?**

- **What steps do you take to ensure both broadcast media engineers and network engineers work with the same data sets to shorten recovery time?**

These questions exist because IP took away something SDI provided for free. One cable carried one signal in one direction, and a patch panel was a physical map of the plant. Failure was visible, localized and binary --- a dark monitor told an engineer exactly where to look, and a tally light was a monitoring system nobody had to design, fund or maintain.

In an IP fabric, flows are logical rather than physical, and protocols or a controller choose paths rather than a person holding a patch cord. Failure becomes probabilistic and distributed: a microburst three hops away degrades a stream, and there is no cable to point at. Redundancy compounds the problem because it works --- ST 2022-7 will seamlessly protect a stream across a failed leg and give no outward indication that it is doing so until the second leg fails and the protection is gone. The mechanism that protects the plant is also the mechanism that blinds it.

**When milliseconds matter and your valued content is on air, traditional SNMP polling and basic network monitoring are not sufficient.** What a media network needs is real-time telemetry and the ability to instantly inspect any media flow across the fabric without disturbing production traffic. Because Arista built EOS with real-time telemetry capabilities, crafting a monitoring solution for a dynamic media network becomes easier.

## An ecosystem, not a product

No single tool illuminates a media network, and any vendor claiming otherwise is describing a dashboard rather than an operation. What a media network requires is a set of capabilities that share one foundation and answer different questions --- assembled deliberately, so that each one covers what the others cannot. Two of the three questions above are answered by a specific part of it --- inspecting a flow at a chosen point in Section 6.0, and one data set for both audiences in Section 4.0. The first, eliminating the black box, is answered only by the assembly as a whole.

Arista's media monitoring ecosystem has five parts, and the relationships between them matter as much as the parts:

| Layer | What it answers | Covered in |
|---|---|---|
| **Real-time streaming telemetry** | What is the fabric actually doing, right now and a moment ago? | 2.0 |
| **CloudVision** | What should I look at, and what does the history show? | 3.0 |
| **Third-party collectors** | The same question, asked in broadcast vocabulary | 4.0 |
| **Media Control Service** | Does the network match what we asked it to do? | 5.0 |
| **IP Jackfield™** | What does the signal itself look like at this exact point? | 6.0 |

![](ip-media-fabric/media/image12.png)

# Real-Time Telemetry Beats Polling Hands Down

## Why polling specifically fails in a media network

SNMP polling is a request-response model. A management station asks each device for a set of counters. The device answers, and the station asks again after an interval --- conventionally five minutes, sometimes one.

In legacy enterprise networks, polling was adequate because most faults discovered persisted from one sample to the next. In media, it is not adequate, and the reason is arithmetic rather than opinion. Uncompressed media flows are large and unforgiving:

| Format | Approximate bitrate[^1] |
|---|---|
| 720p/59.94 | 1.2 Gbps |
| 1080i/59.94 | 1.3 Gbps |
| 1080p/59.94 | 2.65 Gbps |
| 2160p/59.94 (UHD) | 10.6 Gbps |

*Figures assume 10-bit 4:2:2 sampling and include RTP/UDP/IP/Ethernet packetization overhead; 12-bit and 4:4:4 variants are proportionally higher.*

At these rates, a buffer event lasting a few milliseconds produces a visible artifact on air. By the time even a one-minute polling interval closes, much less a five-minute polling interval, the event that caused it is long gone, and averaged into a counter delta that looks unremarkable. The operator sees a picture problem; the monitoring system sees nothing worth reporting. That gap between what the audience experienced and what the tooling recorded is the single most corrosive thing in an IP media operation, because it teaches engineers not to trust the monitoring.

Polling has three further problems in this context. It scales badly because interval pressure multiplies across devices and counter counts. It is inherently lossy, reporting only the state that existed at each sample. And it produces data that is difficult to correlate because there is no comparative polling of two devices in the same instant.

## What streaming telemetry changes

Streaming telemetry inverts the model. Rather than a management station pulling counters on a schedule, the device **pushes** state as it changes, continuously, over a persistent subscription.

The consequences matter more than the mechanism:

- **Sub-second granularity.** Transient events are reported as they occur rather than lost in an average.

- **State-based rather than sample-based.** The collector receives changes, so the record is a timeline rather than a series of snapshots.

- **Efficient at scale.** Because streaming telemetry is driven by change, a stable network generates no telemetry, and there is no interval pressure to manage.

- **Correlatable.** Assembling time-stamped states from many devices creates a single sequence of events, which makes multi-domain diagnosis possible.

In Arista EOS, real-time streaming telemetry is a property of the operating system rather than an add-on. Every switch maintains its state in its SysDB database, and streaming that state is a native capability of the platform --- the same on a leaf attached to endpoints as on a spine carrying the full weight of the fabric.

The open interface to it is **gNMI**, using OpenConfig models. Because the subscription interface is open and standards-based, the telemetry stream is not the property of any single management application: any number of collectors can subscribe to the same state concurrently, and the switch is indifferent to which of them are listening. Section 4.0 depends on this.

| | **SNMP polling** | **Streaming telemetry (gNMI)** |
|---|---|---|
| **Model** | Pull on interval | Push on change |
| **Granularity** | Typically 1–5 minutes | Sub-second |
| **Transient events** | Averaged away | Captured |
| **Scale behavior** | Degrades with device and counter count | Scales with rate of change |
| **Correlation across devices** | Poor — unsynchronized samples | Strong — time-stamped state |
| **Suitability for live media** | Insufficient | Fit for purpose |

## An honest note on costs

Observability has a cost, and it is worth being explicit about where that cost actually falls. High-cardinality data has a cost on the collector side: enabling per-interface PTP message counters across a large estate expands the number of individual time-series a management platform must ingest, index and retain, which is a sizing and retention consideration rather than a switch-performance one.

The discipline this implies is straightforward. Stream continuously the metrics that drive alarms and that you will want history for; enable high-cardinality diagnostic detail on demand during investigation. Observability has a budget, and instrumenting deliberately is part of designing it well.

![](ip-media-fabric/media/image12.png)

# CloudVision: Turning Telemetry Into Answers

Telemetry is a data problem until something makes it answerable. CloudVision consumes the streamed state from the fabric and presents it three ways, each suited to a distinct moment in an operator's day.

## Events --- because nobody watches a dashboard at 03:00

The most important shift in an IP media network is from dashboard-driven to **event-driven** operation. A dashboard requires someone to be looking; an event finds someone.

CloudVision detects the conditions that matter in a media fabric and raises events for them --- configurable thresholds on output discards, interface error counters and utilization rates, so a link that has begun damaging traffic announces itself rather than waiting to be noticed. Timing events work the same way: when a PTP measurement drifts past its allowed limit, an event is raised at the moment it happens, rather than sitting in a counter until someone thinks to look.

The operating principle worth adopting alongside these events: capture a baseline at commissioning and alarm on deviation from it, rather than on absolute thresholds guessed at design time. An offsetFromMaster value --- the PTP-reported time difference, in nanoseconds, between a clock and its master --- that is normal in one network is a developing fault in another, and only the commissioned baseline knows which is which.

## Built-in dashboards --- for the moment after the alert

Once an event raises a question, the built-in dashboards answer it. They combine live state with history, filtering by device, flow, and endpoint, and interface detail on demand. Where MCS is deployed, sender-side flows can be presented using broadcast-friendly mnemonics rather than raw addresses; receiver-side data is not surfaced this way today, which is one reason the third-party collectors in Section 4.0 matter.

That last point is not cosmetic. Operators think in *Camera 1* and *Switcher-Out-1*, not 239.20.1.14, and whether the tooling speaks that language determines whether a broadcast engineer resolves the issue directly or has to escalate to a network specialist at the worst possible moment. For the timing domain specifically, two views do disproportionate work:

- **The PTP overlay.** CloudVision's topology view includes a PTP overlay that visualizes PTP-enabled devices and their links, so at a glance you can see which devices belong to a PTP domain and which device in that domain is the grandmaster --- read off the map rather than out of CLI output. In a multidomain network, *"who is my grandmaster, really?"* is asked far more often than anyone plans for, and this turns it from an investigation into a glance.

- **PTP metrics per device.** EOS PTP monitoring records the necessary values indicating timing health --- offset from master, mean path delay, and skew --- and retains a rolling history of recent measurements alongside the thresholds configured for each. That state streams to CloudVision like any other, so the numbers behind a timing event are available per device and over time, rather than only in the output of a show command at the moment someone thinks to run one.

## AQL dashboards --- for the question nobody anticipated

Built-in dashboards answer the questions the platform anticipates. Every network, however, presents unique questions shaped by its architecture, operating model, and workflows. The monitoring environment must therefore make it easy to explore those questions and build tailored responses.

**AQL** --- CloudVision's query language over the telemetry data set --- closes that gap. Engineers can directly query the streamed state, which is stored as a time-series, to build custom dashboards with assembled views.[^2] We can use AQL to provide the following:

- Per-technical-area or per-zone views that follow the plant's own operational boundaries rather than the network's topology

- Views the built-in dashboards do not attempt --- for example, a traffic-light view that communicates at a glance whether there is an error in the network's PTP configuration, such as an incorrect domain ID or a device locked to the wrong GM

- Pre-built investigation dashboards for the failure modes a specific plant experiences avoid spending ten minutes of an incident response constructing the view

- Commissioning and regression views, comparing behavior before and after a maintenance window against the golden baseline

The value is in the shift of ownership. A network team can write its own queries against its own telemetry and not limited to the questions a vendor's product anticipates --- which, over a ten-year plant life, is the difference between tooling that ages well and tooling that is worked around.

Dashboards and APIs tell an operator what happened and leave interpretation to them --- which quietly assumes the person looking has deep knowledge of the platform and its query interfaces. At 03:00, during a live event, that assumption frequently fails.

The practical mitigation is to pre-build the views and queries an operator will need before they need them: flow-path and endpoint context, per-interface utilization, and the timing and error state behind a given flow, reachable without knowing the query syntax underneath. Tooling of this kind compresses time-to-first-hypothesis; it does not replace instrumentation, and it is only ever as good as the telemetry beneath it.

![](ip-media-fabric/media/image1.png)

Above is an example of an AQL dashboard that was created for a series of media customers interested in identifying multicast groups that were resulting in fastdrops being installed. Media networks that follow best practices (L3 to the endpoints) will often have fastdrops installed if the Source IP (the 'S' in S,G) is misprovisioned. This is a method of helping to identify these critical misconfigurations.

![](ip-media-fabric/media/image12.png)

# Third-Party Collectors: The Same Data, Shaped for Broadcast

CloudVision is excellent for network engineers. That is a strength and, stated honestly, also a boundary --- because a media network has a second audience whose needs are different.

A broadcast engineer investigating a fault is not thinking in interfaces and multicast groups. They are thinking in sources, destinations, and router mnemonics: *Cam-1*, *Cam-2*, the multiviewer, the replay server. They will escalate past any tool that requires them to translate into network vocabulary before they can ask a question.

The open telemetry interface resolves this without duplicating the instrumentation. Because EOS streams state over **gNMI** using open models, a third-party collector can subscribe to the **same telemetry stream** that CloudVision consumes, and augment and re-present it so the data fits a broadcast workflow more aptly --- mapping addresses to mnemonics, organizing views around production concepts rather than network ones, and integrating with the broadcast tool chain already in the plant.

This is the answer to the third question posed in Section 1.0. Both audiences analyze the same underlying data set:

- **There is one source of truth.** When a network engineer and a broadcast engineer disagree about what happened, they are disagreeing about interpretation, not about whose numbers are right. Anyone who has spent an incident reconciling two monitoring systems will recognize how much time that recovers.

- **Each audience gets a fit-for-purpose view.** No one needs to work in the other's vocabulary.

- **The operator retains choice.** The ability to change, add to, or replace services at the presentation layer without re-instrumenting the network is a benefit of an open subscription interface.

In a converged plant --- where IT, audiovisual, and broadcast teams may sit in different reporting lines and different budgets --- a shared data set is as much an organizational instrument as a technical one. When nobody is arguing about whose numbers are right, that friction leaves the organization for good.

![](ip-media-fabric/media/image12.png)

# MCS: Monitoring Against Intent

The monitoring approaches above observe the network and infer its health. Media Control Service introduces a distinct feature: awareness of network requests.

## Why intent changes the question

The purpose of standard IP multicast differs from the needs of live production. PIM, IGMP, and LAG hashing are neither capacity-aware nor topology-aware --- nothing in the protocol prevents two UHD flows landing on the same uplink, because the protocol has no concept that this matters. Traditional hashing distributes flows statistically, which is reasonable in a data center and unreasonable when each flow is a camera. And there is typically no network-based tally back to the controller: the broadcast controller believes a route exists because it asked for one, and the network has no mechanism to disagree.

MCS translates broadcast control actions into network actions, programming flows deterministically and reserving bandwidth along the path it selects, while the broadcast controller retains the traditional transmitter/receiver matrix view operators already understand. It runs as a CVX application on EOS in a high-availability infrastructure in a three-node cluster, requires no dependency on dynamic multicast protocols, and tested up to 500,000 multicast flows.

For monitoring, the significant consequence is this: deterministic orchestration creates a declared, expected state**.** Once the network knows what you asked of it, monitoring reduces to a continuous comparison of intent against actual --- a far cheaper question to answer, and a far easier one to automate, than inferring health from protocol state and hoping the inference holds. You cannot detect a deviation from an expectation you never declared.

## What MCS makes visible

- **Flows it has programmed.** MCS exposes the flows it manages, with their paths and reservations. This boundary matters more than it appears: in a dynamic network, flows also arrive from places the orchestration layer does not control --- legacy zones, IGMP-based areas, test equipment, and mistakes. Those are visible through CloudVision or a third-party collector rather than through MCS, and a monitoring design that relies on MCS alone will confidently report health while an unmanaged flow consumes the headroom.

- **Bandwidth allocated, available, and reserved.** Reservation percentage per interface carves a defined portion of each link for MCS-managed media, leaving the remainder for other traffic types --- so capacity planning becomes a runtime fact rather than a design-time estimate.

- **Topology and endpoint discovery.** Automatic discovery over LLDP exposes connectivity and capacity between switches, senders, and receivers, so the controller works from the network rather than from a static model that drifts.

- **Device detail.** Interface statistics, MAC addresses, management IPs and serial numbers for both network and endpoint devices.

- **Real-time notifications and tally.** A subscription API over Redis publish/subscribe delivers state changes as they happen, with materially lower overhead than polling. Channels cover topology changes --- interface, network links, endpoint links --- and multicast flow programming status: active senders, active receivers, active flows. This mechanism restores the missing tally described above.

![](ip-media-fabric/media/image12.png)

# The IP Jackfield™: Inspecting Any Flow, Anywhere

Everything above tells you about the network's behavior. The second question in Section 1.0 asks for something else:

the ability to look at the **signal itself**, at a chosen point, to find where errors are being introduced.

In SDI, this was trivial and universal --- a Jackfield let an engineer patch a monitor onto any signal in the plant. The IP Jackfield™, developed with Providius --- whose NVRT platform supplies the media-layer orchestration --- on Arista DANZ Monitoring Fabric, reconstructs that capability for an IP fabric.

## What it does

A monitoring fabric capable of presenting a copy of *any* flow at *any* point in the network to a shared pool of probes and analytic devices. Four properties, each with a direct operational consequence:

- **Monitor a flow at any point in the network** --- any production switch cabled into the monitoring fabric can become a tap point on demand, rather than only those locations where a probe happens to be wired to a spare port

- **The traffic being monitored is not dependent on multicast protocols** --- there is nothing to negotiate, and nothing about the production path to perturb

- **Independent of multicast distribution or the broadcast controller** --- which means you can still see the network when the controller is the problem

- **Efficient use of monitoring tools** --- a small pool of expensive probes and analytics devices covers a large plant, rather than each monitoring point requiring dedicated hardware

> ![](ip-media-fabric/media/image2.png)

*The IP Jackfield: any flow, at any point in the network, presented to a shared pool of monitoring tools.*

## How it works

The pictured mechanism illustrates why an open telemetry and configuration interface matters in practice. The workflow is entirely gNMI-driven:

1.  **Discover.** Providius uses gNMI to consume multicast forwarding (mfib) and IGMP snooping data from the fabric --- so it knows continuously which flows exist and where they are.

2.  **SPAN.** When an engineer selects a flow and a point, Providius uses gNMI to push configuration to the Arista switch, creating a SPAN port and directing that flow --- or a set of flows --- into the DMF network.

3.  **Steer.** Policies on the DMF controller filter and pass the traffic to the appropriate monitoring tool. The engineer's experience is selecting a flow and a location and seeing the signal. Underneath, an open interface is being used to both read the network's state and program it, without touching the production path or the broadcast controller.

## Why this differs from bolted-on SPAN

Traditional SPAN is available where somebody left a spare port, requires manual configuration by a network engineer, and consumes a monitoring tool per tap point. The Jackfield model does still require a dedicated SPAN port on the production switch, cabled into the DMF fabric --- but that is a onetime design decision rather than a per-investigation one. From there it inverts all three: any flow on that switch is available, selection is an operator's action rather than a change request, and you can pool monitoring tools.

The design intent is best summarized as *removing the black box*. It is the point at which observability stops being a set of counters and becomes something an engineer can actually look at.

![](ip-media-fabric/media/image12.png)

# What This Is Worth

The business case rests on a single observation: finding a fault is where we spend vast amounts of lost time and not the fixing of it. After correctly identifying a fault, resolution is usually fast and often trivial. Everything in this paper attacks the dominant term in MTTR.

The effects compound from there:

- **One data set, two audiences.** When broadcast and network engineers work from the same telemetry, presented each in their own vocabulary, the reconciliation argument disappears from the incident timeline entirely.

- **Escalation becomes the exception.** Broadcast-friendly views, guided troubleshooting, and direct signal inspection let a competent generalist resolve routine faults. That allows scarce broadcast-IP expertise to be spent on engineering rather than firefighting --- a headcount argument and a resilience argument at once, because the plant is no longer dependent on one or two specific people being reachable.

- **Evidence rather than arguments.** Correlated, time-stamped data settles vendor and rights-holder questions on the record, rather than leaving them to whoever argues most persuasively.

- **Confidence to scale.** 4K/8K, HDR, REMI and multi-site all increase flow count and capacity within a single fault domain. The ability to see what is actually happening underwrites each.

## Three recommendations

1.  **Design the monitoring layer with the fabric, not after it** --- and keep it operationally independent of the orchestration layer, so you can still see the network when the controller is the problem.

2.  **Capture a golden baseline at commissioning.** PTP offsets, path delays, per-flow bandwidths, and utilization under known loads. You now have a baseline metric to measure against, and it is nearly impossible to reconstruct later.

3.  **Instrument for both audiences from day one.** Retrofitting broadcast semantics onto a network shaped monitoring system is considerably harder than planning for two presentations of one data set.

# Customer Impact

The sections above describe what to build. This one is about why the vendor underneath it matters.

The move towards IP in media, away from traditional SDI, will bring about more device and controller support for these systems, thereby creating integration. But will these solutions always benefit the operators and engineers from an observability perspective? No. And that is a critical benefit of deploying media solutions with Arista. Our teams work with the broadcast vendors to provide a proper manner of making routes and informing the teams of the routes we made. Arista removes the opacity, or the hope, that flow changes made occurred.

Deploying tightly knit solutions that network and broadcast engineers alike can manage and operate continues to drive Arista's excellence in Media and Entertainment. Customers have recognized that if they require a media network that both delivers traffic reliably and updates engineers as the environment changes, Arista is the network vendor of choice.

The SDI plant told you what was wrong because its physical form carried the information. The IP plant will tell you more, in more detail, and earlier --- but only if you build the thing that asks.

![](ip-media-fabric/media/image12.png)

# Appendix --- Glossary and References

| Term | Meaning |
|---|---|
| **AQL** | Advanced Query Language — CloudVision's query interface over streamed telemetry |
| **BMCA** | Best Master Clock Algorithm |
| **CVX** | CloudVision eXchange |
| **DMF** | DANZ Monitoring Fabric |
| **GM** | Grandmaster clock |
| **gNMI** | gRPC Network Management Interface — open telemetry and configuration interface |
| **High-cardinality** | A metric with many distinct label combinations, expanding into a large number of individual time-series |
| **mfib** | Multicast forwarding information base |
| **NVRT** | Network Visualization & Real-time Telemetry — Providius' media-layer telemetry and orchestration platform |
| **offsetFromMaster** | PTP-reported time difference, in nanoseconds, between a clock and its master |
| **OpenConfig** | Vendor-neutral data models used with gNMI |
| **PDV** | Packet Delay Variation |
| **REMI** | Remote Integration Model |
| **Tally** | Confirmation signal indicating a source is live or routed |

**Standards referenced**

- SMPTE ST 2110-10 / -20 / -21 / -30 / -40 --- professional media over managed IP networks

- SMPTE ST 2059-1 / -2 --- PTP profile for media applications

- SMPTE ST 2022-7 --- seamless protection switching

- AMWA IS-04 (discovery and registration), IS-05 (connection management), IS-07 (event and tally)

- AMWA BCP-008-01 / -02 --- receiver and sender status monitoring

- EBU Tech 3371 --- The Technology Pyramid for Media Nodes

## Notes

[^1]: Derived from active-picture sampling at 10-bit 4:2:2 per SMPTE ST 2110-20 — for example, 1920 × 1080 × 20 bits × 59.94 fps ≈ 2.49 Gbps of payload — with RTP/UDP/IP/Ethernet packetization overhead added. Comparable figures appear in SMPTE ST 2110-20 bandwidth guidance and in vendor ST 2110 design documentation.

[^2]: AQL is documented in Arista's CloudVision Advanced Query Language reference (aql.arista.com), which describes its use for querying telemetry data, configuring dashboards and defining custom event rules. The AQL dashboard panel — in which the user defines the inputs and writes the query feeding the panel — was introduced in CloudVision Portal 2021.3.0, and AQL notebooks for incremental query development in 2023.1.0 (see the respective Arista Transfer of Information notes). The example views listed below are illustrative of field practice rather than documented product features.

---

[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)
