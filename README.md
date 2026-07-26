# Wazuh SIEM Detection Engineering Lab

A defensive home-lab project demonstrating Wazuh SIEM deployment, Linux telemetry collection, custom detection engineering, MITRE ATT&CK mapping, alert validation, and incident investigation.

## Project Highlights

- Containerized Wazuh 4.14.6 single-node deployment
- Ubuntu endpoint monitoring with the Wazuh agent
- SSH authentication and brute-force detection
- Real-time file integrity monitoring
- Linux account-lifecycle monitoring
- Cron-job persistence detection
- Auditd command-execution monitoring
- SSH `authorized_keys` persistence detection
- Seven custom Wazuh correlation and detection rules
- Safe, repeatable simulation scripts

## Architecture

```mermaid
flowchart LR
    A["Ubuntu Endpoint"] -->|1514/TCP| B["Wazuh Manager"]
    B --> C["Wazuh Indexer"]
    C --> D["Wazuh Dashboard"]
    E["Auditd"] --> A
    F["Linux Logs"] --> A
    G["FIM"] --> A
```

## Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation Pro |
| SIEM | Wazuh 4.14.6 |
| Deployment | Docker Compose single-node |
| Endpoint | Ubuntu Linux |
| Agent | Wazuh Agent 4.14.6 |
| Telemetry | Auth logs, Auditd and FIM |
| ATT&CK | MITRE ATT&CK mappings |

## Custom Detections

| Rule ID | Level | Detection | MITRE ATT&CK |
|---|---:|---|---|
| 100100 | 10 | Repeated SSH failures against a nonexistent user | T1110.001 |
| 100110 | 12 | Critical activity in a protected directory | T1565.001 |
| 100120 | 11 | New local Linux account created | T1136.001 |
| 100121 | 7 | Local user or group deleted | Account lifecycle |
| 100130 | 12 | Cron persistence activity | T1053.003 |
| 100140 | 10 | Monitored file-transfer utility executed | T1105 |
| 100150 | 12 | SSH `authorized_keys` persistence | T1098.004 |

## Validated Built-in Rules

| Rule ID | Level | Description |
|---|---:|---|
| 2502 | 10 | User missed the password more than once |
| 5710 | 5 | Attempt to log in using a nonexistent user |
| 550 | 7 | Integrity checksum changed |
| 553 | 7 | File deleted |
| 554 | 5 | File added |
| 5901 | 8 | New group added |
| 5902 | 8 | New user added |
| 5903 | 3 | User or group deleted |
| 5402 | 3 | Successful sudo to root |
| 80705 | 3 | Auditd configuration changed |

## Repository Structure

```text
wazuh-siem-detection-lab/
├── auditd/
│   └── wazuh-soclab.rules
├── configs/
│   └── agent-monitoring.xml
├── detections/
│   └── local_rules.xml
├── simulations/
│   ├── account-lifecycle-test.sh
│   ├── auditd-command-test.sh
│   ├── cron-persistence-test.sh
│   └── fim-test.sh
└── docs/
    ├── incidents/
    └── screenshots/
```

## Detection Scenarios

### SSH Authentication Attacks

Repeated failures are correlated by source IP and mapped to Password Guessing.

```text
rule.id:"100100"
```

### Protected-Directory Monitoring

Creation, modification, permission changes and deletion are detected in real time.

```text
rule.id:"100110"
```

### Account Lifecycle

Local account creation and deletion are elevated into analyst-review alerts.

```text
rule.id:"100120" OR rule.id:"100121"
```

### Cron Persistence

Changes under `/etc/cron.d` are monitored as scheduled-task persistence.

```text
rule.id:"100130"
```

### File-Transfer Utility Execution

Auditd watches executions of `curl` and `wget`.

```text
rule.id:"100140"
```

### SSH-Key Persistence

Changes to `authorized_keys` generate high-severity persistence alerts without collecting key contents.

```text
rule.id:"100150"
```

## Safe Simulation

These scripts are intended only for systems you own or are explicitly authorized to test.

```bash
./simulations/fim-test.sh
sudo ./simulations/account-lifecycle-test.sh
sudo ./simulations/cron-persistence-test.sh
./simulations/auditd-command-test.sh
```

The scripts use temporary files and accounts and include cleanup safeguards.

## Analyst Workflow

1. Validate the affected agent and source IP.
2. Review the triggering event and correlated activity.
3. Establish a timeline.
4. Map observed behavior to MITRE ATT&CK.
5. Determine whether activity is authorized.
6. Escalate confirmed incidents with supporting evidence.
7. Tune legitimate administrative activity to reduce false positives.

## Security Notes

- No credentials, private keys or real malicious payloads are stored.
- SSH-key content reporting is disabled.
- Simulations are limited and non-destructive.
- Default Wazuh credentials should be changed before exposing the dashboard.
- Production thresholds require environment-specific tuning.

## Screenshots

### Active Wazuh Agent

![Active Wazuh agent](docs/screenshots/01-agent-overview.png)

### SSH Brute-Force Detection

![SSH brute-force alerts](docs/screenshots/02-ssh-brute-force.png)

### File Integrity Monitoring

![File integrity alerts](docs/screenshots/03-file-integrity.png)

### Account Lifecycle Monitoring

![Account lifecycle alerts](docs/screenshots/04-account-lifecycle.png)

### Cron Persistence Detection

![Cron persistence alert](docs/screenshots/05-cron-persistence.png)

### Auditd Command Execution

![Auditd command-execution alert](docs/screenshots/06-auditd-command.png)

### SSH-Key Persistence Detection

![SSH authorized keys persistence alert](docs/screenshots/07-ssh-key-persistence.png)

## Disclaimer

This repository is for defensive security education and authorized home-lab testing only.
