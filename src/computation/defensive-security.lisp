;;;; defensive-security.lisp — IR phases, forensics, SIEM, SOC, threat intel, monitoring

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Incident Response Phases
;;; ===========================================================================

(defnode *ir-preparation* incident-response-phase
  :name "Preparation"
  :description "The first phase of the NIST incident response lifecycle focused on establishing
and training the incident response team, developing response plans and playbooks, deploying
monitoring tools, and conducting tabletop exercises. Preparation ensures the organization
can detect and respond effectively when incidents occur. It includes establishing
communication channels, legal contacts, and relationships with law enforcement and
information sharing organizations."
  :order 1)

(defnode *ir-detection-analysis* incident-response-phase
  :name "Detection and Analysis"
  :description "The IR phase focused on identifying potential security incidents through
monitoring alerts, user reports, and threat intelligence, then analyzing indicators to
determine scope, impact, and attribution. Detection relies on SIEM correlation, endpoint
detection, network monitoring, and threat hunting. Analysis requires triaging alerts,
correlating indicators across data sources, and determining whether observed activity
constitutes a genuine security incident."
  :order 2)

(defnode *ir-containment* incident-response-phase
  :name "Containment"
  :description "The IR phase focused on limiting the impact of a confirmed incident by
isolating affected systems, blocking attacker communication channels, and preventing
further lateral movement. Short-term containment uses network isolation and credential
resets, while long-term containment implements temporary mitigations that allow continued
business operations during investigation. Containment decisions must balance security
needs with operational impact."
  :order 3)

(defnode *ir-eradication* incident-response-phase
  :name "Eradication"
  :description "The IR phase focused on removing all attacker artifacts, persistence mechanisms,
and compromised accounts from the environment. Eradication requires thorough forensic
analysis to identify all backdoors, web shells, scheduled tasks, and compromised credentials.
Incomplete eradication results in re-compromise, making this phase critical for ensuring
the attacker cannot regain access through previously established footholds."
  :order 4)

(defnode *ir-recovery* incident-response-phase
  :name "Recovery"
  :description "The IR phase focused on restoring affected systems to normal operation,
rebuilding compromised hosts from known-good images, restoring data from clean backups,
and gradually reintroducing systems to the production environment with enhanced monitoring.
Recovery includes validation testing to confirm systems are functioning correctly and free
of compromise. Organizations monitor recovered systems intensively for signs of
re-compromise."
  :order 5)

(defnode *ir-lessons-learned* incident-response-phase
  :name "Lessons Learned"
  :description "The final IR phase focused on conducting post-incident review to document
what happened, evaluate the effectiveness of the response, and identify improvements to
processes, tools, and controls. Lessons learned meetings produce actionable recommendations
for preventing similar incidents and improving detection and response capabilities. This
phase closes the feedback loop, feeding improvements back into the preparation phase."
  :order 6)

;;; ===========================================================================
;;; Section 2: Digital Forensics Concepts
;;; ===========================================================================

(defnode *disk-forensics* forensics-concept
  :name "Disk Forensics"
  :description "The acquisition, preservation, and analysis of data stored on hard drives,
solid-state drives, and other storage media to investigate security incidents and gather
digital evidence. Disk forensics involves creating forensic images using write blockers,
recovering deleted files, analyzing file system metadata, and examining unallocated space.
Chain of custody documentation ensures evidence admissibility in legal proceedings.")

(defnode *memory-forensics* forensics-concept
  :name "Memory Forensics"
  :description "The analysis of volatile memory dumps to extract evidence of running processes,
network connections, encryption keys, injected code, and rootkit artifacts that may not be
visible on disk. Memory forensics tools such as Volatility analyze RAM captures to identify
malware operating entirely in memory, detect process hollowing, and recover decrypted data.
It is essential for investigating fileless malware and advanced persistent threats.")

(defnode *network-forensics-analysis* forensics-concept
  :name "Network Forensics Analysis"
  :description "The capture and examination of network traffic to reconstruct attacker activity,
identify compromised systems, and understand data exfiltration patterns during incident
investigation. Network forensics encompasses full packet capture analysis, flow record
examination, DNS query logging, and TLS metadata inspection. It provides timeline
correlation with host-based evidence and can reveal lateral movement and command-and-
control communications.")

(defnode *mobile-forensics* forensics-concept
  :name "Mobile Device Forensics"
  :description "The recovery and analysis of digital evidence from mobile devices including
smartphones, tablets, and wearables using specialized tools and techniques. Mobile forensics
addresses challenges including device encryption, secure enclaves, cloud-synced data, and
rapidly evolving hardware and software platforms. Evidence sources include application data,
communication records, location history, and device artifacts stored in both local and
cloud storage.")

(defnode *forensic-timeline-analysis* forensics-concept
  :name "Timeline Analysis"
  :description "A forensic technique that correlates timestamped artifacts from multiple data
sources into a unified chronological timeline to reconstruct the sequence of events during
a security incident. Timeline analysis integrates file system timestamps, log entries,
registry modifications, browser history, and network connections. Tools such as Plaso and
log2timeline automate artifact extraction and timeline generation across diverse evidence
sources.")

(defnode *chain-of-custody* forensics-concept
  :name "Chain of Custody"
  :description "The documented chronological history of the seizure, custody, control, transfer,
and analysis of digital evidence, ensuring its integrity and admissibility in legal
proceedings. Chain of custody records who handled the evidence, what procedures were
performed, and how the evidence was stored at each point. Cryptographic hashing verifies
that evidence has not been altered, while documented procedures demonstrate proper
handling.")

;;; ===========================================================================
;;; Section 3: SIEM Concepts
;;; ===========================================================================

(defnode *siem-platform* siem-concept
  :name "SIEM Platform"
  :description "A Security Information and Event Management platform that aggregates, correlates,
and analyzes security event data from across the enterprise to detect threats, support
investigation, and meet compliance requirements. SIEM platforms ingest logs from network
devices, servers, applications, and security tools, applying correlation rules and behavioral
analytics to identify security incidents. Major platforms include Splunk, Microsoft Sentinel,
and IBM QRadar.")

(defnode *log-correlation* siem-concept
  :name "Log Correlation"
  :description "The process of analyzing and connecting related events across multiple log
sources to identify patterns indicative of security incidents that individual events would
not reveal. Correlation rules combine events from firewalls, authentication systems, endpoint
agents, and application logs to detect multi-stage attacks, lateral movement, and data
exfiltration. Effective correlation requires normalized log formats, accurate timestamps,
and context-enriched events.")

(defnode *security-analytics* siem-concept
  :name "Security Analytics"
  :description "The application of statistical analysis, machine learning, and behavioral
modeling to security data to detect threats that evade signature-based detection methods.
Security analytics establishes baselines of normal behavior for users, hosts, and network
traffic, detecting anomalies that may indicate compromise. User and Entity Behavior
Analytics represents a key capability that identifies insider threats and compromised
accounts through behavioral deviation.")

(defnode *soar-platform* siem-concept
  :name "SOAR Platform"
  :description "A Security Orchestration, Automation, and Response platform that integrates
security tools, automates routine response actions, and orchestrates complex incident
response workflows through playbooks. SOAR platforms reduce mean time to respond by
automatically enriching alerts with threat intelligence, isolating compromised endpoints,
and creating incident tickets. They address the challenge of alert fatigue by automating
investigation and response for common alert types.")

(defnode *threat-hunting-concept* siem-concept
  :name "Threat Hunting"
  :description "A proactive security practice where analysts iteratively search through
networks and datasets to detect advanced threats that evade existing automated detection
capabilities. Threat hunting uses hypotheses derived from threat intelligence, anomaly
detection, and knowledge of attacker techniques to guide investigation. It assumes that
detection controls have gaps and that persistent adversaries may already be present in the
environment.")

;;; ===========================================================================
;;; Section 4: SOC Roles
;;; ===========================================================================

(defnode *soc-analyst-tier1* soc-role
  :name "SOC Analyst Tier 1"
  :description "The first-line security analyst responsible for monitoring security alerts,
performing initial triage to determine whether alerts represent true positive incidents or
false positives, and escalating confirmed incidents to higher tiers. Tier 1 analysts process
the highest volume of alerts, following documented playbooks and standard operating
procedures. They require strong foundational knowledge of networking, operating systems,
and common attack patterns.")

(defnode *soc-analyst-tier2* soc-role
  :name "SOC Analyst Tier 2"
  :description "A senior security analyst who performs deep-dive investigation of escalated
incidents, conducting detailed forensic analysis, malware assessment, and attacker
technique identification. Tier 2 analysts determine incident scope and impact, coordinate
containment actions, and develop remediation recommendations. They possess advanced skills
in log analysis, packet capture examination, and endpoint forensics.")

(defnode *soc-analyst-tier3* soc-role
  :name "SOC Analyst Tier 3"
  :description "An expert-level security analyst or threat hunter who proactively searches for
advanced threats, develops detection logic, performs malware reverse engineering, and leads
response to the most complex incidents. Tier 3 analysts create SIEM correlation rules,
develop custom detection signatures, and contribute threat intelligence. They often
specialize in areas such as digital forensics, malware analysis, or threat intelligence.")

(defnode *soc-manager-role* soc-role
  :name "SOC Manager"
  :description "The leadership role responsible for the overall operation of the Security
Operations Center, including staffing, shift scheduling, performance metrics, process
improvement, and stakeholder communication. SOC managers ensure adequate coverage, develop
analyst training programs, manage tool procurement, and report security posture metrics to
executive leadership. They bridge the gap between technical operations and organizational
risk management.")

(defnode *incident-commander-role* soc-role
  :name "Incident Commander"
  :description "The designated leader during major security incident response who coordinates
cross-functional teams, makes containment and remediation decisions, manages stakeholder
communications, and ensures the incident response plan is executed effectively. The
incident commander maintains situational awareness, allocates resources, documents key
decisions, and interfaces with legal, communications, and executive leadership throughout
the incident lifecycle.")

;;; ===========================================================================
;;; Section 5: Threat Intelligence
;;; ===========================================================================

(defnode *strategic-threat-intel* threat-intelligence-concept
  :name "Strategic Threat Intelligence"
  :description "High-level threat intelligence consumed by executives and decision-makers
addressing broad trends in the threat landscape, threat actor motivations, geopolitical
cyber risks, and industry-specific targeting patterns. Strategic intelligence informs
security investment priorities, risk assessments, and organizational security strategy.
It is typically delivered through reports, briefings, and assessments from government
agencies and commercial intelligence providers.")

(defnode *tactical-threat-intel* threat-intelligence-concept
  :name "Tactical Threat Intelligence"
  :description "Threat intelligence detailing the tactics, techniques, and procedures used by
threat actors, enabling security teams to understand how attacks are conducted and improve
detection capabilities. Tactical intelligence maps attacker behavior to frameworks such as
MITRE ATT&CK, informing detection rule development, threat hunting hypotheses, and security
architecture decisions. It bridges the gap between strategic context and operational
indicators.")

(defnode *operational-threat-intel* threat-intelligence-concept
  :name "Operational Threat Intelligence"
  :description "Actionable threat intelligence about specific impending attacks, active
campaigns, or emerging threats that enables immediate defensive action. Operational
intelligence includes details about attack infrastructure, campaign timelines, targeting
criteria, and attacker capabilities. It is often shared through ISACs, government
advisories, and private intelligence sharing communities under TLP marking protocols.")

(defnode *indicator-of-compromise* threat-intelligence-concept
  :name "Indicators of Compromise"
  :description "Observable artifacts such as IP addresses, domain names, file hashes, URLs,
registry keys, and behavioral patterns that indicate a system may have been compromised.
IOCs are shared through threat intelligence feeds in standardized formats such as STIX and
TAXII and are consumed by SIEM, IDS, and endpoint tools for automated detection. Their
effectiveness decreases as adversaries change infrastructure and modify tool signatures.")

(defnode *threat-intelligence-platform* threat-intelligence-concept
  :name "Threat Intelligence Platform"
  :description "A system that aggregates threat intelligence from multiple sources, normalizes
and enriches indicators, manages indicator lifecycle, and distributes actionable intelligence
to security tools and analysts. TIPs integrate with SIEMs, firewalls, and endpoint tools to
automate indicator matching and alerting. Platforms such as MISP, ThreatConnect, and
Anomali enable organizations to operationalize threat intelligence at scale.")

;;; ===========================================================================
;;; Section 6: Monitoring and Detection Techniques
;;; ===========================================================================

(defnode *network-traffic-monitoring* monitoring-technique
  :name "Network Traffic Monitoring"
  :description "Continuous analysis of network traffic patterns, flows, and packet contents to
detect malicious activity, policy violations, and performance anomalies. Network monitoring
encompasses NetFlow analysis for traffic patterns, deep packet inspection for content
examination, and encrypted traffic analysis through metadata and behavioral indicators.
It provides visibility into lateral movement, data exfiltration, and command-and-control
communications.")

(defnode *endpoint-monitoring* monitoring-technique
  :name "Endpoint Monitoring"
  :description "Continuous collection and analysis of endpoint telemetry including process
execution, file system changes, registry modifications, network connections, and user
activity. Endpoint Detection and Response platforms provide real-time visibility and
automated response capabilities at the endpoint level. EDR telemetry is essential for
detecting fileless malware, living-off-the-land techniques, and post-exploitation
activity that bypasses network monitoring.")

(defnode *user-behavior-analytics* monitoring-technique
  :name "User Behavior Analytics"
  :description "Security analytics that establishes baseline behavioral profiles for users and
entities, detecting anomalies that may indicate compromised accounts, insider threats, or
policy violations. UBA and UEBA systems analyze authentication patterns, data access
patterns, network activity, and application usage to identify deviations from normal
behavior. They are particularly effective at detecting credential misuse and slow-and-low
data exfiltration.")

(defnode *cloud-security-monitoring* monitoring-technique
  :name "Cloud Security Monitoring"
  :description "Monitoring of cloud infrastructure, services, and workloads for security events,
misconfigurations, and compliance violations. Cloud monitoring ingests API activity logs,
resource configuration changes, network flow logs, and workload telemetry from cloud
providers. Cloud Security Posture Management tools continuously assess configurations
against security benchmarks while Cloud Workload Protection Platforms secure running
workloads.")

;;; ===========================================================================
;;; Section 7: Log Sources
;;; ===========================================================================

(defnode *firewall-logs* log-source-type
  :name "Firewall Logs"
  :description "Security event records generated by network firewalls documenting permitted and
denied connections, including source and destination addresses, ports, protocols, and
actions taken. Firewall logs provide essential perimeter visibility and are among the most
valuable data sources for detecting unauthorized access attempts, reconnaissance activity,
and policy violations. They are typically the highest-volume log source in enterprise SIEM
deployments.")

(defnode *authentication-logs* log-source-type
  :name "Authentication Logs"
  :description "Records of authentication events from directory services, identity providers,
VPN gateways, and applications, capturing successful and failed login attempts, password
changes, and account lockouts. Authentication logs are critical for detecting brute-force
attacks, credential stuffing, pass-the-hash attacks, and unauthorized access. Windows
Security Event Logs and Linux auth logs are primary sources for authentication monitoring.")

(defnode *application-logs* log-source-type
  :name "Application Logs"
  :description "Event records generated by applications documenting business transactions,
errors, access control decisions, and security-relevant events. Application logs provide
context that infrastructure logs cannot, such as which user accessed which data through
which application function. Structured logging with security-relevant fields enables
detection of application-layer attacks including injection, access control bypass, and
business logic abuse.")

(defnode *dns-query-logs* log-source-type
  :name "DNS Query Logs"
  :description "Records of DNS resolution requests capturing queried domain names, response
codes, and resolver information. DNS logs are invaluable for detecting communication with
known malicious domains, domain generation algorithm activity, DNS tunneling for data
exfiltration, and command-and-control beaconing. Passive DNS collection and analysis has
become a cornerstone of modern threat detection and intelligence.")

;;; ===========================================================================
;;; Section 8: Detection Techniques
;;; ===========================================================================

(defnode *signature-based-detection* detection-technique
  :name "Signature-Based Detection"
  :description "A threat detection approach that compares observed activity against a database
of known threat signatures, patterns, or indicators of compromise. Signature-based
detection provides high accuracy with low false positive rates for known threats but
cannot detect novel or modified attacks. It is the foundation of antivirus engines, IDS
rules, and YARA-based malware detection, requiring continuous signature updates to remain
effective.")

(defnode *anomaly-based-detection* detection-technique
  :name "Anomaly-Based Detection"
  :description "A threat detection approach that identifies deviations from established
baselines of normal behavior, potentially detecting novel attacks that lack known
signatures. Anomaly detection uses statistical models, machine learning, and behavioral
profiling to identify unusual patterns in network traffic, user behavior, and system
activity. Its primary challenge is balancing detection sensitivity with false positive
rates, requiring careful baseline tuning and contextual analysis.")

(defnode *heuristic-detection* detection-technique
  :name "Heuristic Detection"
  :description "A threat detection approach that uses rules-of-thumb and behavioral
characteristics to identify potentially malicious activity based on suspicious properties
rather than exact signature matches. Heuristic detection can identify malware variants and
polymorphic threats by analyzing code structure, API calls, and execution behavior. It
bridges the gap between signature and anomaly detection, providing some ability to detect
unknown threats while maintaining interpretable detection logic.")

(defnode *ml-based-detection* detection-technique
  :name "Machine Learning Detection"
  :description "The application of machine learning algorithms to security data for automated
threat detection, classification, and prediction. ML-based detection uses supervised
learning for malware classification, unsupervised learning for anomaly detection, and deep
learning for network traffic analysis and natural language processing of threat reports.
While powerful, ML detection requires large training datasets, is susceptible to adversarial
evasion, and must be supplemented with human analysis.")
