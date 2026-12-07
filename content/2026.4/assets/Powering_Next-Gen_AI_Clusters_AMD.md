[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)

---

# Powering Next-Gen AI Clusters: High-Performance Networking with AMD and Arista
*Arista Channel Tech Newsletter — December 2026*

*By Laban Hickling, Sr. Systems Engineer*

### Authors Overview
AI workloads demand unprecedented compute scale, in this article we will reveal how organizations can break free from costly, proprietary infrastructure designs by adopting high-performance, open-standard Ethernet fabrics.

Readers will explore production-proven best-of-breed network fabrics co-engineered by AMD and Arista that already power top-tier global supercomputers and hyperscalers. These network fabrics utilize best-in-class optimized hardware, with the reliability of Arista EOS, and the comprehensive central management capability of Cloudvision.

Ultimately, it provides an essential forward strategy for scaling modern infrastructure seamlessly from current GPU clusters into next-generation 1.6T and liquid-cooled rack-scale architectures without vendor lock-in.

This article provides an outline of the whitepaper: [Powering Next-Gen AI Clusters: High-Performance Networking with AMD and Arista](https://www.arista.com/assets/data/pdf/Whitepapers/AMD-Next-Gen-AI-White-Paper.pdf) which we encourage readers to explore for more details on the material covered here.

---

# Powering Next-Gen AI Clusters: High-Performance Networking with AMD and Arista
## Section 1 — Technical Highlights & Platform Specifications
### Fundamentals of AI Cluster Networking
- **Network taxonomies in AI:** four essential interconnect domains — Front End, Scale Up, Scale Out, and Scale Across (focusing here on Front End and Scale Out topologies).

- **Front End network:**

  - Links host CPUs, high-throughput storage systems, standard management servers, and external WAN or cloud gateways.

  - Key AI prerequisites include Nx400G+ host uplinks alongside non-blocking 1:1 access into high-performance storage infrastructure.

- **Scale Out (Back End) AI fabric:**

  - Interconnects accelerator GPUs across compute nodes to execute distributed model training and inference workloads.

  - Requires ultra-high throughput, deterministic low latency, and intelligent multipath traffic distribution.

### Validated Architectures for AMD Instinct™ MI3xx Series
Arista typically works directly with customers to build design recommendations that are customized to their needs. The following covers some common approaches to Front End and Scale Out Architectures that have been validated in production.

- **Server Hardware Baseline (common):**

  - Universal Baseboard (UBB) hosting 8× AMD Instinct MI3xx GPUs interconnected locally via Infinity Fabric Scale Up.

  - Dedicated Scale Out networking via 8× AMD Pensando Pollara 400G AI NICs (or Broadcom Thor 2).

  - Front End connectivity via 1 to 2 AMD Pensando Salina 400G DPUs or Pensando Pollara AI 400G NICs.

- **Front End Topology:**

  - Typically an extension and continuation of existing enterprise and service provider network designs

  - Two common differences compared to existing leaf-spine datacenter designs:

    - **Storage Subnetwork:** Typically a high-speed storage subnetwork provisioned 1:1 (without oversubscription) to meet AI workload demands.

    - **Dedicated Leaf Pairs:** AI servers typically feature 400G or Nx400G connectivity with dedicated leaf pairs provided to meet that need.

  - Arista 7060X6 leaf and spine switches deliver 1:1 non-oversubscribed storage paths and customizable oversubscription for AI servers.

- **Scale Out Fabrics:**

  - **Single-Tier Fabric:** Modular Arista 7800R4 AI Spine Switch scaling up to 144 servers (1,152 GPUs) with Virtual Output Queuing (VOQ) and 100% non-blocking internal bandwidth.

  - **Two-Tier Fabric:** Leaf-spine architectures built on 64-server / 512-GPU POD building blocks:

    - **Rail-Aligned PODs:** Server NICs fan out across 8 leaf switches to optimize collective performance.

    - **Tree (Unaligned) PODs:** Top-of-rack leaf designs for standard data center layouts.

    - **Spine Scaling:** Arista 7060X6 fixed spines (supporting 4,096 to 8,192 GPUs) or Arista 7800R4 modular spines (scaling to 13,824+ GPUs, up to 73,000 GPUs).

### Next-Generation AMD Helios™ Systems & 1.6T Network Innovations
To ensure robust validated designs ahead of public availability, AMD and Arista engineers are actively co-validating Helios platform topologies alongside Arista switching platforms within joint lab environments. Key architecture include:

- **AMD Helios Rack-Scale Architecture:**

  - Engineered to OCP Open Rack Wide (ORW) specifications with integrated direct-to-chip liquid cooling.

  - System footprint includes 18 compute trays housing 72× AMD Instinct MI455X GPUs, 6th Gen AMD EPYC Venice processors, and AMD Pensando Salina 400G DPUs.

  - Intra-rack Scale Up interconnect powered by 6 switch trays running **UALink over Ethernet (UALoE)** delivering up to 260 TB/s aggregate throughput.

- **Multi-Planar Scale Out Fabric Topologies:**

  - Establishes isolated, parallel networking planes that balance accelerator traffic evenly while containing blast radiuses.

  - Flexible dual-plane and multi-plane fan-out supported natively via AMD Pensando Vulcano 800G AI NICs paired with Arista 7060X7 platforms.

- **Advanced Lossy-Network Transport Technologies:**

  - Eliminates Priority Flow Control (PFC) pauses and buffer lockups using loss-tolerant packet-spraying schemes.

  - **Multipath Reliable Connection (MRC):** RoCEv2 enhancements utilizing packet trimming and dynamic pathing for massive model training. See [Multiplanar Scale Out fabrics with MRC](https://www.arista.com/assets/data/pdf/Whitepapers/MRC-Whitepaper.pdf) for design details.

  - **Ultra Ethernet Transport (UET):** Open, standard implementation based on the [UEC standard (v1.0.3)](https://ultraethernet.org/wp-content/uploads/sites/20/2026/08/UE-Specification-1.0.3.pdf) for high-efficiency RDMA operations. Read more in [Demystifying Ultra Ethernet](https://blogs.arista.com/blog/demystifying-ultra-ethernet).

- **Validating Helios Blueprint Architectures:**

Joint engineering teams are prioritizing two foundational deployment patterns for Helios deployments:

- **Dual-Plane Blueprint:** Rail-aligned PODs grouping three Helios racks (216 GPUs each) mapping single NICs per plane, with fixed Arista 7060XE7 switches accommodating up to 6,912 GPUs (scaling to 31,104 GPUs with modular 7800R4 spines).

- **Eight-Plane Blueprint:** Configures Vulcano 800G NICs into 4×200G breakout modes across up to 128 14-rack PODs (1,008 GPUs per POD) to support 129,024 GPUs (or up to 580,608 GPUs using 7800R4 modular spines).

## Section 2 — Technical benefit:
## Building and Operating AI Fabrics with Arista
For further technical details on this subject, explore the [AI Networking white paper](https://www.arista.com/assets/data/pdf/Whitepapers/AI-Network-WP.pdf).

- **Etherlink AI Switching Portfolio:**

  - Fixed, modular, and distributed systems ranging from 400G up to 1.6T (Arista 7060X and 7800R4 series offering up to 460 Tbps throughput), featuring both liquid-cooled and air-cooled options for 7060X7 platforms.

  - Delivers intelligent RDMA aware load balancing, advanced congestion management, and full native support for UET and MRC transport mechanisms.

- **Arista EOS (Extensible Operating System):**

  - Single-binary image consistency deployed across all fixed and modular switching elements.

  - State-sharing multi-process architecture isolating state memory from processing modules to maximize continuous operational uptime.

- **AI Operations & Automation Frameworks:**

  - **CloudVision for AI Networks:** Provides real-time telemetry across workloads and training jobs alongside the Arista AI Agent on host compute NICs and CPUs. See [CloudVision for AI Networks](https://blogs.arista.com/blog/ai-networking-the-observability-blueprint-for-modern-ai-workloads) for more information.

  - **Autonomous Virtual Assist (AVA):** AI-driven intelligence assisting network operations and accelerating incident remediation.

  - **Automation Tooling:** Arista AVD (Architecture Validate Deploy) framework for IaC workflows paired with ANTA (Arista Network Test Automation) for continuous validation testing.

- **Hitless Maintenance & Availability:**

  - **Smart System Upgrade (SSU):** Reroutes fabric traffic dynamically to perform software updates without impacting active GPU training runs.

  - **Maintenance Mode:** Executes graceful BGP session teardowns (RFC 8326) to isolate, service, and restore fabric nodes seamlessly.

## Section 3 — Partner Value & Co-Selling Strategy
### Partnership
When it comes to architecting high-performance AI Clusters, we believe that it is the complete system that matters and that both network and compute are critical to delivering world-class performance and efficiency. We encourage our valued reseller partners to join Arista and AMD in leveraging and contributing to the many ways we have built strength in our partnership:

- **Vision & Joint Philosophy:** Deep partnership between Arista and AMD allows for us to meet the critical need to treat compute and networking as a unified, cohesive system in order to maximize AI cluster efficiency and performance.

- **Commitment to Open Standards:** Providing enterprises and hyperscalers with best-of-breed interoperable alternatives over closed, proprietary ecosystems.

- **Industry Leadership & Collaboration:**

  - Founding contributors driving the **Ultra Ethernet Consortium (UEC)** specifications.

  - Co-spearheading the Open Compute Project (OCP) **Ethernet for Scale-Up Networking (ESUN)** working group.

  - Jointly engineering and testing the OCP **Multipath Reliable Connection (MRC)** framework.

- **Proven Production Track Record:** Extensive field experience across AMD Instinct hardware, exemplified by the **Core42 Maximus-01** cluster (interconnecting 9,000+ MI300X accelerators, ranked #20 globally on TOP500).

- **Validated Designs:** Reference network blueprints for AMD Instinct MI3xx hardware, alongside active lab validation for next-gen AMD Helios Rack-Scale platforms.

- **Join AMD and Arista** in bringing to our customers the next generation of high-performance, best-of-breed AI cluster solutions built on an open standards ecosystem, with EOS software reliability, and the comprehensive centralized AI operations of Cloudvision.

**Resources & links:**

- [Powering Next-Gen AI Clusters - High Performance Networking with AMD and Arista](https://www.arista.com/assets/data/pdf/Whitepapers/AMD-Next-Gen-AI-White-Paper.pdf)

- [Multiplanar Scale Out fabrics with MRC](https://www.arista.com/assets/data/pdf/Whitepapers/MRC-Whitepaper.pdf)

- [Demystifying Ultra Ethernet](https://blogs.arista.com/blog/demystifying-ultra-ethernet)

- [UEC standard (v1.0.3)](https://ultraethernet.org/wp-content/uploads/sites/20/2026/08/UE-Specification-1.0.3.pdf)

- [CloudVision for AI Networks](https://blogs.arista.com/blog/ai-networking-the-observability-blueprint-for-modern-ai-workloads)

---

[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)
