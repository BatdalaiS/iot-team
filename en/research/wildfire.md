---
layout: default
lang: en
key: research
permalink: /en/research/wildfire/
---
<section class="band"><div class="wrap prose" markdown="1">

# LoRaWAN Early Detection System for Steppe Fires

<iframe class="explainer" src="https://www.youtube-nocookie.com/embed/U6IcLyguiIU" title="Wildfire early detection system — explainer" loading="lazy" allow="accelerometer; encrypted-media; gyroscope; picture-in-picture; fullscreen" allowfullscreen></iframe>

**Status:** Pilot project, 2027–2029. 23 of 26 software tasks complete (as of October 2026).<br>
**Lead institution:** MUST, School of Information and Communication Technology

### The problem

From 2005 to 2024, wildfires in Mongolia burned about 186,000 km², and 91.6% of that was in the eastern aimags. 62% of the burned area falls in spring (March–May). Today fires are usually reported by herders' phone calls or by satellite hot spots, often several hours after ignition.

In wind, the burned area grows with the square of time. Under typical spring conditions:

| Reported by | Time to report | Area burned when crews arrive |
|---|---|---|
| This system | 5 min | ≈ 200 ha |
| Herder's phone call | 1 h | ≈ 683 ha |
| Satellite hot spot | 6 h | ≈ 8,368 ha |

### How the system works

<video class="explainer" src="{{ '/assets/img/wildfire-explainer-en.mp4' | relative_url }}" poster="{{ '/assets/img/wildfire-explainer-en.jpg' | relative_url }}" controls muted playsinline preload="metadata"></video>

1. **Sensor Nodes.** Nodes spaced about 1 km apart on the steppe measure smoke, temperature, humidity and pressure. Each uses a RAK3172-T radio module, a Bosch BME688 sensor and a Li-SOCl₂ battery with an estimated life of 10+ years. They run at −40 °C in an IP67 stone-shaped enclosure that deters theft and livestock.
2. **Network.** LoRaWAN on the licence-free EU868 band. Gateways link through ChirpStack Gateway Mesh, and a Border Gateway reaches the server over Starlink (primary) and 4G (backup). Relay Gateways run on solar panels and LTO batteries.
3. **Detection.** Each node detects deviation from its own gas baseline, and the server confirms by combining signals from neighbouring nodes. Every closed incident becomes labelled data for a machine-learning (ML) model that filters false alarms.
4. **Alerts.** Within 60 seconds, the aimag emergency operations centre gets an SMS and a dashboard alert. Confirmed incidents also go by SMS to the soum governor, and to the national emergency operations dashboard.
5. **Spread forecast and fire danger map.** The dashboard shows a 3-hour fire spread forecast and a fire danger map updated every 15 minutes from the nodes' weather readings.

**Technology:** RAK3172-T, BME688, LoRaWAN EU868, ChirpStack v4, MQTT, PostgreSQL/TimescaleDB, Python, Starlink/4G, Docker.

### Results so far

- 23 of 26 software tasks are complete and covered by automated tests: the fire signal algorithm, Incident Engine, SMS alerts, dashboard and spread forecast.
- Bench testing and power measurement of the RAK3172-T firmware are under way.

### First field test (PoC), 27 Nov 2026

On 27 November 2026 the team ran the first field test of the system on snow-covered steppe in Khan-Uul District. A sensor node sent its readings over LoRa to a gateway mounted on a vehicle, and the data reached the monitoring dashboard in real time. The whole chain (node, LoRaWAN network, server and dashboard) worked in winter conditions, so the prototype will now be scaled up.

<div class="gallery"><figure class=""><img src="{{ '/assets/img/news/2026-11-27-poc-node.jpg' | relative_url }}" alt="Sensor node on snow-covered steppe" loading="lazy"><figcaption>Sensor node on snow-covered steppe</figcaption></figure><figure class=""><img src="{{ '/assets/img/news/2026-11-27-poc-gateway.jpg' | relative_url }}" alt="LoRa gateway mounted on a field vehicle" loading="lazy"><figcaption>LoRa gateway mounted on a field vehicle</figcaption></figure><figure class="wide"><img src="{{ '/assets/img/news/2026-11-27-poc-dashboard.jpg' | relative_url }}" alt="Dashboard: 24 hours of temperature, humidity, gas resistance and pressure" loading="lazy"><figcaption>Dashboard: 24 hours of temperature, humidity, gas resistance and pressure</figcaption></figure></div>

### Next steps (2027–2029)

- A pilot network of 50–100 nodes and 1–3 gateways over 50–100 km² in one soum of an eastern aimag (Dornod, Sükhbaatar or Khentii).
- At least 3 controlled burns per fire season with emergency services to validate detection.
- Targets: ≥95% of alerts within 60 s, and ≥90% of controlled burns detected.

### Project team

- **S. Batdalai, Ph.D** — Project lead. IoT, LoRaWAN, wireless sensor networks, energy harvesting.
- **A. Munkhbayar, Ph.D** — Researcher
- **G. Erdenechimeg, MSc** — Researcher
- **P. Nyamsuren, Ph.D** — Researcher
- **Z. Buyankhishig, Ph.D** — Researcher
- Master's and undergraduate students

**Contact:** batdalai@must.edu.mn

</div></section>
