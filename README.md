# nlink-jp Homebrew Tap

Homebrew formulae and casks for [nlink-jp](https://github.com/nlink-jp) tools.

> **Apple Silicon only.** Every artifact is a Developer ID signed +
> Apple-notarized `arm64` build. Formulae/casks install the notarized release
> asset as-is — they do **not** build from source, which would strip the
> signature. Intel Macs are out of scope.

## Usage

```sh
brew tap nlink-jp/tap
brew install nlink-jp/tap/<name>          # CLI tools (formulae)
brew install --cask nlink-jp/tap/<name>   # GUI apps (casks)
```

## Formulae (CLI) — 81

| Formula | Description |
|---------|-------------|
| `abuse-lookup` | Check IP address reputation against the AbuseIPDB API |
| `active-lens` | Content-free activity tracker recording when you work, not what |
| `agent-board` | Machine-local shared knowledge board for concurrent AI agent sessions (CLI + hooks + MCP) |
| `agent-report` | Usage summary of gem-agent, lagent and nagent sessions to attach to a report |
| `ask-gemini-mcp` | MCP server exposing ask_gemini(prompt) backed by Vertex AI Gemini |
| `ask-llm-mcp` | MCP server exposing ask_llm(prompt) for OpenAI-compatible endpoints |
| `asn-lookup` | Local IP-to-ASN and ASN-to-prefix lookups from the IPinfo Lite database |
| `bigquery-mcp` | Protection-first BigQuery MCP server with a dry-run budget gate and structured errors |
| `brave-search` | Brave Search API (web, LLM context, answers) as a CLI and MCP server |
| `bucket-mcp` | Read-only MCP server for Amazon S3 and Google Cloud Storage |
| `cert-lookup` | Certificates issued for a domain: issuer, SAN names, revocation, from CT logs |
| `chrome-pilot-mcp` | Chrome automation MCP server with no third-party dependencies (CDP direct) |
| `claude-usage-lens` | Token usage and cost analyzer for Claude Code and Cowork logs |
| `csv-to-json` | Fast CSV-to-JSON converter for shell pipelines |
| `cve-lookup` | Context for a CVE: CVSS, KEV, EPSS, SSVC and internet exposure |
| `data-analyzer` | Large-scale JSON/JSONL analysis CLI using local LLMs |
| `data-toolbox-mcp` | MCP server for DuckDB analysis and sandboxed Python execution |
| `doh-lookup` | Collect a domain's DNS records over DoH (out-of-band, distinguishable) |
| `eml-to-jsonl` | EML parser for shell pipelines, emitting headers and body as JSONL |
| `gem-agent` | Interactive CLI agent runtime on Vertex AI Gemini |
| `gem-cli` | Gemini CLI client with multimodal, streaming, and grounding |
| `gem-image` | Image generation and editing CLI using Vertex AI Gemini |
| `gem-query` | Natural-language data analysis CLI for DuckDB and SQLite via Gemini |
| `gem-scribe` | Cloud speech-to-text CLI and MCP server on Vertex AI Gemini |
| `gem-search` | Agentic web search CLI using Vertex AI Grounding |
| `gem-summary` | Single-call Vertex AI Gemini text summarizer |
| `gem-usage-lens` | Token usage and cost analyzer for gem-agent session logs (Vertex AI Gemini) |
| `gti-lookup` | Curated threat-actor context for an indicator, from Google Threat Intelligence |
| `icloud-relay-lookup` | Check whether an IP address is an iCloud Private Relay egress IP (offline) |
| `image-forge` | Local diffusion image-generation engine and model manager |
| `ir-hub` | Incident-response lifecycle hub as a Slack ChatOps bot |
| `ir-timeline` | Incident-response timeline recorder with browser UI and SQLite |
| `json-filter` | Robust JSON extraction, validation, and repair filter |
| `json-to-sqlite` | Convert JSON to SQLite with automatic schema inference |
| `json-to-table` | Render JSON arrays as text, Markdown, or CSV tables |
| `jstats` | SPL-style stats aggregations for JSON streams |
| `jviz` | Visualize JSON data in the browser from your terminal |
| `lagent` | Sandboxed coding-agent runtime on a local LLM (LM Studio / Ollama) |
| `lite-rag` | RAG CLI for Markdown documents using a local LLM |
| `lite-switch` | Natural-language classifier for shell pipelines |
| `llm-cli` | CLI client for local LLMs via an OpenAI-compatible API |
| `lookup` | Enrich JSON/JSONL streams by looking up values from tables |
| `los` | Autonomous workers that do their jobs day and night by rules you set |
| `mac-lookup` | Resolve a MAC address or BSSID to its vendor and address type (offline) |
| `mail-analyzer` | Suspicious-email analyzer combining rule indicators and Gemini |
| `mail-analyzer-local` | Local-LLM email analyzer via an OpenAI-compatible API |
| `malware-lookup` | Check file hashes against known-good and known-malware databases |
| `mcp-bridge` | Bridge stdio MCP clients to HTTP servers needing a pre-registered OAuth client |
| `mcp-guardian` | Zero-dependency MCP governance proxy |
| `md-to-slack` | Markdown to Slack Block Kit JSON converter |
| `mdv` | Secure single-binary Markdown viewer and file browser |
| `mermaid-to-png` | Turn a mermaid diagram into a PNG, with no browser |
| `msg-to-jsonl` | Outlook MSG parser for shell pipelines, emitting JSONL |
| `nagent` | Agent runtime for Vertex AI Gemini and local LLMs |
| `opencti-lookup` | Read-only threat-intelligence lookups against your OpenCTI instance |
| `otx-lookup` | Campaign context for an indicator, from OTX community pulses |
| `pcap-analyzer-mcp` | MCP server for pcap/pcapng analysis via a containerized, version-pinned tshark |
| `rdns-lookup` | Look up an IP's domains, a domain's subdomains, and reverse CNAMEs |
| `report-studio-mcp` | MCP server that typesets Markdown reports into PDF and Word documents |
| `rex` | Extract and merge fields from text with regular expressions |
| `scat` | Slack CLI for services using bot credentials |
| `scli` | Terminal Slack client for channels, DMs, search, and unread |
| `sdate` | Compute timestamps using Splunk-like relative time syntax |
| `sensor-lens` | Collect SwitchBot temperature, humidity and CO2 into a local history |
| `shodan-lookup` | What an IP exposes to the Internet, read from Shodan |
| `slack-mcp-extender` | Transparent proxy for the official Slack MCP with file-attachment upload tools |
| `slack-router` | Route Slack slash-commands with a cron-like approach |
| `splunk-cli` | Run SPL queries and manage search jobs on Splunk |
| `splunk-mcp` | MCP server for Splunk search with exact result counts over the REST API |
| `stail` | Read-only Slack CLI that streams and exports messages like tail -f |
| `swrite` | Post messages and files to Slack from your terminal |
| `task-clock` | Resident macOS scheduler that does not trust launchd timing |
| `timeout` | Run a command with a time limit (POSIX and GNU compatible) |
| `tor-exit-lookup` | Check whether an IP address is a Tor Exit node (offline) |
| `urlscan-lookup` | Investigate a suspicious URL via the urlscan.io API (CLI + MCP) |
| `video-studio-mcp` | MCP server compositing page images and audio into a narrated MP4 |
| `voice-scribe` | Local speech-to-text engine and MCP server |
| `voice-studio-mcp` | Multi-speaker Japanese speech-synthesis MCP server |
| `vpn-lookup` | Tell whether an IP is a VPN, proxy, Tor, relay or hosting egress, and whose |
| `web-fetch` | Fetch one URL's readable text from this machine, as a CLI and MCP server |
| `webhook-relay` | Authenticated webhook receiver that writes payloads to GCS |
| `whois-lookup` | Look up domain/IP/ASN registration data via RDAP with WHOIS fallback |

## Casks (GUI) — 23

| Cask | Description |
|------|-------------|
| `active-lens-gui` | Menu-bar work-log app that visualizes operating time |
| `claude-usage-lens-gui` | Menu-bar app showing today's Claude usage cost with charts |
| `csv-editor` | Viewer and editor for CSV and TSV files |
| `gem-usage-lens-gui` | Menu-bar app showing today's gem-agent (Vertex AI Gemini) usage cost with charts and a monthly budget |
| `grid-edit` | Native macOS CSV/TSV editor with Japanese-encoding and delimiter auto-detection |
| `image-forge-gui` | SwiftUI front-end for the image-forge local image generator |
| `instant-translate` | Lightweight menu-bar translator using macOS on-device Translation |
| `load-spinner` | Menu-bar indicator that spins with CPU/GPU load, plus a memory gauge |
| `m5-system-panel` | Menu-bar companion that shows CPU, GPU, memory and network on an M5Stack panel |
| `mail-analyzer-gui` | Drag-and-drop desktop app for suspicious email analysis |
| `menubar-spacer` | Adjust macOS menu bar icon spacing, with exact restore |
| `nagent-worker-gui` | Menu-bar view of nagent's autonomous worker: problems, pending decisions and history |
| `net-meter` | Menu bar meter for one network interface: up/down rate as numbers and a graph |
| `nvme-lens` | Menu-bar monitor for NVMe SSD temperature and endurance |
| `quick-translate` | Menu-bar translation tool powered by a local LLM |
| `sensor-lens-gui` | Menu-bar readout of your SwitchBot temperature, humidity and CO2 |
| `share-mounter` | Menu-bar app that auto-mounts SMB shares at login, window-free |
| `shell-agent-v2` | Local-first chat and agent tool with interactive data analysis |
| `spice-client` | Native SPICE client for QEMU and Ravada virtual desktops |
| `status-lens` | Menu-bar service status watcher for Statuspage-hosted pages |
| `task-clock-gui` | Menu-bar front end for the task-clock scheduler |
| `url-shelf` | Menu-bar shelf of URL notes kept as .webloc files, with private-window opening |
| `zip-porter` | Windows-safe ZIP creation and extraction for macOS (junk-free, NFC/CP932-aware, password-capable) |

## Notarization

Installed CLIs keep their Developer ID signature; installed apps pass Gatekeeper
(`spctl -a` → *accepted, source=Notarized Developer ID*) because the notarized,
stapled release asset is installed unmodified.

## Maintenance

Formulae/casks are generated at release time by each repo's `make brew`
(`scripts/gen-brew.sh`, canonical in
[`nlink-jp/.github`](https://github.com/nlink-jp/.github) `templates/`), which
renders the formula/cask from the just-built, notarized `darwin-arm64` zip and
pushes it here. `slack-router` is hand-maintained (its release is a
versioned-directory bundle).

## License

MIT — see [LICENSE](LICENSE).
