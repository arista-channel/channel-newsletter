[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)

---

# Open Rack for AI Factories: ORv3, Open Rack Wide, and What "OCP Rack" Actually Means

**✍️ Authors:** Miguel Balagot

**Overview**

Open Rack is the Open Compute Project family of rack mechanical and 48 V power specifications — not a networking spec. I recently completed OCP's refresher training on Open Rack standards; this article maps that training to the questions that change an AI factory design: which base spec, which implementation, and whether the customer means Open Rack V3 or Open Rack Wide.

**Key Technical Highlights:**

- **A document family, not one PDF**: Compliance (SHALL) lives in the **base** spec. Outer envelope, payload, casters, and liquid kits live in a **design** spec (Meta, Google, others).

- **Stable conventions**: **21-inch** equipment bay, **OpenU = 48 mm** (optional EIA **44.45 mm RU**), and a **power shelf + rear busbar** so trays do not carry their own PSUs.

- **ORv3 and Open Rack Wide are parallel**: Open Rack Wide (ORW) is **not** "ORv4." It keeps ORv3 electrical semantics and High Power Rack (HPR) busbar-mount compatibility on a larger cross-section.

- **Ask which implementation**: Meta ORv3 is **600 mm**; Google ORv3 is **706 mm**; Meta ORW is **1200 mm**. Base specs do not freeze the outer box.

- **ESUN is a different OCP workstream**: Ethernet for Scale-Up Networks and Arista **Etherlink SU-144** can sit *in* these racks. Naming the Ethernet domain does not specify the Open Rack generation.

**Platform Specifications:**

**Open Rack V3 (standard-width family)**

- **Base spec**: Open Rack Base Frame V3, Rev 1.1 (March 2024)

- **Pitch / power**: 48 mm OpenU (optional RU); rack-level **48 V** at **51 VDC** (46--52 V) or **54 VDC** (52--56 V)

- **IT connector**: Power and ground **100 A** continuous; **power sense required** for hot-swap sequencing (new vs V2)

- **Meta Rev 1.3**: **600 × 1068 × 2286 mm**, **44 OpenU**, **1400 kg**, casters; bolt-on BMQC liquid kit

- **Google Rev 0.2**: **706 mm** wide, 805 or 1219 mm deep, **39.5 OpenU**, seismic path, 19-inch and 21-inch kits

- **Use Cases**: Default "OCP rack" in cloud RFPs; mixed EIA/OCP payloads; bolt-on liquid cooling without a 1200 mm hall

**Open Rack Wide (large-format AI family)**

- **Base spec**: ORW V1.0.1 (May 2026); busbar mounts identical to **ORv3 HPR**

- **Meta design**: **1200 × 1219 × 2390 mm**, **44 OpenU**, **4700 kg** braced (Academy populated-rack caption of **3500 kg** is a different figure)

- **Move method**: **No casters** — platform base, M18 bolt-down, optional crane points

- **IT extras**: Required **temperature sense**, **50VRTN** grounding, PE bonding **200 A / 6 min**

- **Liquid mate**: **PBMC** Rev 1.0 — mate **72--78.5 mm**, **36 LPM / 75 PSIG**; hard stops are mandatory

- **Use Cases**: Multi-kW liquid AI trays, scale-up canisters, side-channel manifolds (Academy example: AMD Helios)

**Technical Benefits:**

**1. Vocabulary that keeps the drawing honest**

- **Base vs design**: Quote interfaces from the base spec and H×W×D from the design spec. A Meta 600 mm envelope will not drop into a Google 706 mm hole or an ORW hall.

- **ORW is not ORv4**: "The new Open Rack" often means the **wide** family. Confirm 600 mm vs 1200 mm before the first BOM.

- **OpenU vs RU**: Mixing 48 mm and 44.45 mm gear is a **bracket** problem, not a new pitch.

**2. Power and payload that match the tray, not 12 V history**

- **48 V busbar**: ORv3 and ORW feed trays from a rack power shelf. Do not carry early Open Rack **12 V** into an ORv3 quote.

- **Hot-swap sense**: Power sense waits for full busbar mate before load, and drops load before removal.

- **Mass changes the building**: Meta ORv3 at 1400 kg still rolls. Meta ORW at 4700 kg does not — plan platforms, AGVs, and floor loading. Both Meta references are **44 OpenU**; width and mass are what change the hall.

**3. Liquid cooling as a kit stack, not the rack**

- **Frame ≠ loop**: Deschutes (CDU) and Brazos (sidecar) are plant. They do not replace ORv3 or ORW sheet metal.

- **BMQC ≠ PBMC**: BMQC is the ORv3 blind-mate family. PBMC is the pivoting couple for ORW canisters. Do not swap the names.

- **Ethernet still needs a rack**: Etherlink SU-144 / ESUN assume liquid-cooled envelopes. Specify the Open Rack generation separately from the fabric domain.

**Deployment Use Cases:**

**"We want OCP racks" on an AI RFP**

- **Challenge**: The phrase names a consortium, not a hole in the floor. 600 mm, 706 mm, and 1200 mm all claim Open Rack.

- **Solution**: Ask which **base** (ORv3 vs ORW) and which **implementation** (Meta, Google, other).

- **Benefits**: Avoids a wrong tile pitch, a caster vs platform mismatch, and an Ethernet BOM sized for a rack that will not fit.

**Standard-width cloud or AI tray (Meta ORv3)**

- **Challenge**: 21-inch OCP gear and 48 V, with a path to blind-mate liquid cooling, without a 1200 mm hall redesign.

- **Solution**: Meta ORv3 — 600 mm, 44 OpenU, 1400 kg, casters, bolt-on BMQC kit.

- **Benefits**: Matches the most common "OCP rack" drawing; liquid cooling is an add-on, not welded in.

**Multi-ton liquid-cooled AI / scale-up (Meta ORW)**

- **Challenge**: GPU canisters, side manifolds, and scale-up cabling will not fit 600 mm, and the populated rack is multi-ton.

- **Solution**: Meta ORW 1200 mm, PBMC canister mate, no casters, HPR busbar mounts.

- **Benefits**: Room for scale-up silicon and manifolds; install plan matches 4700 kg class.

**The meeting that names ESUN first**

- **Challenge**: Etherlink SU-144 or OCP ESUN gets filed as "the OCP rack work."

- **Solution**: Separate the layers. ESUN is Ethernet switching and framing. Open Rack is mechanical and 48 V.

- **Benefits**: Fabric talk stays on radix and congestion; facilities talk stays on width, mass, and manifolds.

**Partner Opportunities:**

- **Qualify the envelope before the Ethernet BOM**: 800G leaf/spine and scale-up SKUs change with tray count and whether the rack is 600 mm or 1200 mm.

- **Attach to liquid-cooled AI factories**: ORW + PBMC is the mechanical story next to Etherlink SU-144 / ESUN. Partners who can draw both layers win the architecture review.

- **Correct the "ORv4" shortcut**: Teaching ORW as a parallel wide family is enablement in hyperscale and neo-cloud accounts.

- **Enablement path**: OCP Academy's Open Rack / ORv3 plan for narrative; **base** specs for interfaces; **design** specs for dimensions.

**Resources:**

- Open Rack V3 base specification (Rev 1.1): [OCP document](https://www.opencompute.org/documents/open-rack-base-specification-version-3-rev1-1-030524-pdf)

- Open Rack Wide base specification (V1.0.1): [OCP document](https://www.opencompute.org/documents/open-rack-wide-orw-base-specification-v1-0-1-final-pdf)

- OCP Academy — Open Rack and ORv3: [Learning plan](https://academy.opencompute.org/learn/learning-plans/4/open-rack-and-orv3-past-present-and-future)

- OCP Rack & Power project: [Project page](https://www.opencompute.org/projects/rack-and-power/)

- Arista — Next-Gen Scale-Up Networking for AI Fabrics (ESUN / Etherlink SU-144): [Arista blog](https://blogs.arista.com/blog/next-gen-scale-up-networking-for-ai-fabrics)

---

[← Back to Engineers' Exchange — December 2026 (2026.4)](../index.md)
