[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)

---

# Optics Breakdown

*By Brandon Mainock*

## Overview

Networking is an industry plagued with complexity introduced by plenty of jargon, acronyms, and initialisms. Today I'd like to dissect some of the newer optic types naming conventions and what problems they are trying to solve or benefits they may have that are not particularly intuitive.

- **Section1: Who?**

  - There are plenty of different optics to choose from in the arista portfolio. I mean we could spend forever talking about just the differences between 10Gb Copper and 10Gb optical SFPs if we wanted. For that reason lets shrink the scope. Specifically to three different kinds of optic technologies XPO, LPO, and LRO.

- **Section 2: What and Why?**

  - XPO: eXtra-dense Pluggable Optic is a technology that needs to adapt to two problems arising from AI high bandwidth needs. Heat and density. The density part is in the name, with the new standard for the same bandwidth of 8 OSFPs modules in one. You can cram the same amount of throughput into 1RU that previously required 4. Along with this we have the heat problem, this was solved by having liquid cooling support for XPO built into the modules.

  - LPO & LRO: Linear Pluggable Optics and Linear Receive Optics are different in that rather than solving heat or density (like XPO) the main advantage comes from power savings. Data signal processors or DSPs help clean electrical signals between the switch and the fiber. The problem is, DSP needs power and in scale with 50,000 optics 4W a piece can be a lot of power. To solve this LPO optics remove the DSP and utilize modern ASICs to handle signal loss. Similarly but not to the same degree LRO optics only have a small DSP on the transmit side and nothing on the receive side of the optic.

- **Section 3: Understanding the Value to Partners**

  - Why does this matter to partners? To bring this full circle optics are confusing and new terms are coming out all the time. Understanding when to use certain optics such as XPO in highly dense liquid cooled environments or LPO when power savings are top of mind will help in those niche battles that aren't simple copper to copper connections.

**Resources, URLs,**

- [Support for Linear Pluggable Optics](https://www.arista.com/en/support/toi/eos-4-34-0f/21369-support-for-linear-pluggable-optics)
- [Arista 1600G Optics FAQ](https://www.arista.com/assets/data/pdf/Datasheets/Arista-1600G_Optics_FAQ.pdf)
- [XPO Whitepaper](https://www.arista.com/assets/data/pdf/Whitepapers/XPO-Whitepaper.pdf)

---

[← Back to Engineers' Exchange — September 2026 (2026.3)](../index.md)
