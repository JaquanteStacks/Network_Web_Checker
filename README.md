# Active Network Service Auditor (`network_web_checker.nse`)

A custom network reconnaissance and vulnerability scanning script built natively for the Nmap Scripting Engine (NSE). This tool extends Nmap's core scanning mechanics to passively detect unencrypted HTTP service endpoints (Port 80) and parse remote web-server headers to identify exposed administrative interfaces or structural network vulnerabilities.

## Architectural & Technical Highlights
* **NSE Framework Integration:** Built completely within the native Nmap execution pipeline, utilizing the standardized `shortport` and `http` Lua library wrappers.
* **Targeted Rule Execution:** Leverages a deterministic `portrule` hook, ensuring the script payload only triggers when active TCP Port 80 validation is confirmed.
* **Remote Content Parsing:** Implements non-blocking HTTP GET requests to extract HTML title parameters, providing immediate visibility into the underlying platform identity (e.g., router login screens, administrative consoles).
* **Cybersecurity Categorization:** Registered under the official Nmap `discovery` and `vuln` structural arrays for seamless inclusion in automated enterprise penetration tests.

## File Structure
* `network_web_checker.nse` — Core Nmap script logic and active string parsing engine.
* `LICENSE` — Open-source project governance via the permissive MIT License.

## Getting Started

### Prerequisites
Tested and optimized for **Fedora 44**. Ensure both the Nmap suite and the Lua engine are updated using Fedora's modern `dnf5` package manager:

```bash
# Install the core network scanning architecture
sudo dnf5 check-update
sudo dnf5 install nmap
```

### Installation
Clone this repository to your local network scanner workspace:

```bash
git clone https://github.com/JaquanteStacks/Network_Web_Checker
cd Network_Web_Checker
```

### Execution
Run the custom script against a target IP address or subnet range using Nmap:

```bash
# Execute the script against a local loopback or network gateway
nmap -sV --script=network_web_checker.nse 127.0.0.1
```

*Note: Executing low-level network socket probes and raw network packet analysis requires elevated administrative privileges (`sudo`).*

## Example System Output

```text
Nmap scan report for localhost (127.0.0.1)
Host is up (0.000051s latency).
PORT   STATE SERVICE VERSION
80/tcp open  http    Apache httpd 2.4.6
|_network_web_checker: WARNING: Unencrypted HTTP active! Webpage Title: Router Login Admin
```

## AI Assistance & Methodology
This tool was built using an AI-assisted development workflow. I designed the security scanning parameters, established the targeting constraints (Port 80 TCP), and verified the runtime execution against live local listeners on Fedora 44. I then collaborated with AI models to structure the native Nmap NSE metadata blocks and ensure clean integration with Nmap's built-in HTTP library wrappers.

## License
This project is open-source software licensed under the MIT License.

## Contact
Datavis Battles — hadirshuja@gmail.com
Project Repository: https://github.com/JaquanteStacks/Network_Web_Checker
