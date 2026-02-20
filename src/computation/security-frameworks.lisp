;;;; security-frameworks.lisp — NIST CSF, MITRE ATT&CK, CIS controls, compliance

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: NIST Cybersecurity Framework Functions
;;; ===========================================================================

(defnode *nist-identify* nist-function
  :name "NIST CSF: Identify"
  :description "The first core function of the NIST Cybersecurity Framework focused on
developing organizational understanding of cybersecurity risk to systems, people, assets,
data, and capabilities. The Identify function encompasses asset management, business
environment analysis, governance, risk assessment, and risk management strategy. It forms
the foundation for prioritizing security efforts aligned with business needs and risk
tolerance."
  :order 1)

(defnode *nist-protect* nist-function
  :name "NIST CSF: Protect"
  :description "The second core function of the NIST Cybersecurity Framework focused on
implementing appropriate safeguards to ensure delivery of critical services and limit the
impact of potential cybersecurity events. The Protect function encompasses access control,
awareness training, data security, information protection processes, maintenance, and
protective technology. It represents the proactive security controls that reduce
vulnerability exposure."
  :order 2)

(defnode *nist-detect* nist-function
  :name "NIST CSF: Detect"
  :description "The third core function of the NIST Cybersecurity Framework focused on
implementing capabilities to identify the occurrence of cybersecurity events in a timely
manner. The Detect function encompasses anomalies and events monitoring, security continuous
monitoring, and detection processes. It acknowledges that prevention alone is insufficient
and that rapid detection is essential for limiting incident impact."
  :order 3)

(defnode *nist-respond* nist-function
  :name "NIST CSF: Respond"
  :description "The fourth core function of the NIST Cybersecurity Framework focused on
implementing appropriate activities to take action regarding a detected cybersecurity
incident. The Respond function encompasses response planning, communications, analysis,
mitigation, and improvements. Effective response capabilities reduce the impact of
incidents through rapid containment, eradication, and stakeholder communication."
  :order 4)

(defnode *nist-recover* nist-function
  :name "NIST CSF: Recover"
  :description "The fifth core function of the NIST Cybersecurity Framework focused on
maintaining plans for resilience and restoring capabilities or services impaired by
cybersecurity incidents. The Recover function encompasses recovery planning, improvements,
and communications. It ensures business continuity and return to normal operations while
incorporating lessons learned to improve the organization's security posture."
  :order 5)

;;; ===========================================================================
;;; Section 2: MITRE ATT&CK Tactics
;;; ===========================================================================

(defnode *mitre-reconnaissance* mitre-tactic
  :name "Reconnaissance"
  :description "The MITRE ATT&CK tactic encompassing techniques used by adversaries to gather
information useful for planning future operations. Reconnaissance includes active scanning,
phishing for information, searching open technical databases, and gathering victim identity,
network, and organizational information. Understanding adversary reconnaissance informs
defensive strategies including reducing public information exposure and monitoring for
scanning activity."
  :tactic-id "TA0043")

(defnode *mitre-resource-development* mitre-tactic
  :name "Resource Development"
  :description "The MITRE ATT&CK tactic covering techniques adversaries use to establish
resources to support operations, including acquiring infrastructure, developing capabilities,
and establishing accounts. Resource development occurs outside the victim environment and
includes purchasing domains, provisioning servers, developing malware, and obtaining
credentials. Tracking adversary infrastructure through threat intelligence enables
preemptive defense."
  :tactic-id "TA0042")

(defnode *mitre-initial-access* mitre-tactic
  :name "Initial Access"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to gain their
first foothold within a target network. Initial access vectors include spearphishing,
exploitation of public-facing applications, supply chain compromise, valid account abuse,
and trusted relationship exploitation. Defending against initial access requires a
combination of email security, vulnerability management, network segmentation, and user
awareness training."
  :tactic-id "TA0001")

(defnode *mitre-execution* mitre-tactic
  :name "Execution"
  :description "The MITRE ATT&CK tactic covering techniques that result in adversary-controlled
code running on a local or remote system. Execution techniques include command-line
interpreters, scripting, exploitation for client execution, and inter-process communication.
Application whitelisting, script block logging, and endpoint detection provide defense
against execution techniques by limiting or monitoring code execution."
  :tactic-id "TA0002")

(defnode *mitre-persistence* mitre-tactic
  :name "Persistence"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to maintain
their foothold across system restarts, credential changes, and other interruptions. Common
persistence techniques include registry run keys, scheduled tasks, boot or logon autostart
execution, and server software components. Detection focuses on monitoring for new autostart
entries, service installations, and configuration changes that could enable persistent
access."
  :tactic-id "TA0003")

(defnode *mitre-privilege-escalation* mitre-tactic
  :name "Privilege Escalation"
  :description "The MITRE ATT&CK tactic covering techniques adversaries use to gain higher-
level permissions on a system or network. Privilege escalation often involves exploiting
system weaknesses, misconfigurations, and vulnerabilities including access token manipulation,
exploitation for privilege escalation, and process injection. Defenses include least
privilege enforcement, vulnerability patching, and monitoring for abnormal process behavior."
  :tactic-id "TA0004")

(defnode *mitre-defense-evasion* mitre-tactic
  :name "Defense Evasion"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to avoid
detection throughout their intrusion. Defense evasion techniques include obfuscated files,
indicator removal, masquerading, process injection, rootkits, and disabling security tools.
This is the largest tactic category in ATT&CK, reflecting the significant effort adversaries
invest in avoiding detection. Defense requires multiple detection layers and integrity
monitoring."
  :tactic-id "TA0005")

(defnode *mitre-credential-access* mitre-tactic
  :name "Credential Access"
  :description "The MITRE ATT&CK tactic covering techniques for stealing account names and
passwords through credential dumping, brute force, input capture, and exploitation of
credential stores. Techniques include OS credential dumping with tools like Mimikatz,
Kerberoasting, LLMNR/NBT-NS poisoning, and keylogging. Credential access enables lateral
movement and persistence, making credential protection through MFA and privileged access
management critical defenses."
  :tactic-id "TA0006")

(defnode *mitre-discovery* mitre-tactic
  :name "Discovery"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to gain
knowledge about the system and internal network environment. Discovery techniques include
system information, network share, permission group, and remote system discovery. While
discovery activities often use legitimate tools and commands, their detection through
behavioral analysis and command-line monitoring can reveal post-compromise activity."
  :tactic-id "TA0007")

(defnode *mitre-lateral-movement* mitre-tactic
  :name "Lateral Movement"
  :description "The MITRE ATT&CK tactic covering techniques adversaries use to enter and
control remote systems on a network, pivoting through the environment to reach their
ultimate objectives. Lateral movement techniques include remote services, internal
spearphishing, exploitation of remote services, and use of alternate authentication material.
Network segmentation, privileged access workstations, and authentication monitoring are
primary defenses."
  :tactic-id "TA0008")

(defnode *mitre-collection* mitre-tactic
  :name "Collection"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to gather data
of interest to their objectives from the target environment. Collection techniques include
data from local systems, network shared drives, cloud storage, email, and input capture.
Data loss prevention, encryption of sensitive data, and monitoring for unusual data access
patterns help detect and prevent collection activities."
  :tactic-id "TA0009")

(defnode *mitre-command-and-control* mitre-tactic
  :name "Command and Control"
  :description "The MITRE ATT&CK tactic covering techniques adversaries use to communicate
with compromised systems under their control. C2 techniques include encrypted channels,
protocol tunneling, proxy usage, web services, and non-application layer protocols.
Network monitoring, DNS analysis, and threat intelligence-based detection are essential
for identifying C2 communications amid legitimate traffic."
  :tactic-id "TA0011")

(defnode *mitre-exfiltration* mitre-tactic
  :name "Exfiltration"
  :description "The MITRE ATT&CK tactic encompassing techniques adversaries use to steal data
from the target network, transferring collected information to attacker-controlled
infrastructure. Exfiltration techniques include transfer over C2 channels, alternative
protocols, physical media, and web services. Data loss prevention, network monitoring for
unusual outbound transfers, and egress filtering are primary defenses against exfiltration."
  :tactic-id "TA0010")

(defnode *mitre-impact* mitre-tactic
  :name "Impact"
  :description "The MITRE ATT&CK tactic covering techniques adversaries use to disrupt
availability or compromise integrity by manipulating business and operational processes.
Impact techniques include data destruction, data encryption for impact (ransomware),
defacement, denial of service, and resource hijacking. Backup strategies, incident response
plans, and business continuity capabilities are essential for mitigating impact techniques."
  :tactic-id "TA0040")

;;; ===========================================================================
;;; Section 3: CIS Critical Security Controls
;;; ===========================================================================

(defnode *cis-inventory-control* cis-control
  :name "CIS Control 1: Inventory and Control of Enterprise Assets"
  :description "The first CIS Critical Security Control requiring organizations to actively
manage all enterprise assets connected to the network so that only authorized assets are
given access and unauthorized assets are identified and prevented from gaining access.
Asset inventory enables vulnerability management, configuration management, and incident
response by ensuring defenders know what they are protecting. Automated asset discovery
and CMDB integration are essential implementation tools.")

(defnode *cis-software-inventory* cis-control
  :name "CIS Control 2: Inventory and Control of Software Assets"
  :description "The second CIS Critical Security Control requiring organizations to actively
manage all software on the network so that only authorized software is installed and
executed. Software inventory identifies unauthorized applications, shadow IT, and outdated
software that may contain known vulnerabilities. Application whitelisting, software
metering, and automated inventory tools implement this control across enterprise
environments.")

(defnode *cis-data-protection* cis-control
  :name "CIS Control 3: Data Protection"
  :description "The third CIS Critical Security Control focused on developing processes and
technical controls to identify, classify, securely handle, retain, and dispose of data.
Data protection encompasses encryption at rest and in transit, data loss prevention,
data classification labeling, and secure disposal of media. It addresses the fundamental
security objective of protecting the confidentiality and integrity of sensitive information
throughout its lifecycle.")

(defnode *cis-secure-configuration* cis-control
  :name "CIS Control 4: Secure Configuration"
  :description "The fourth CIS Critical Security Control requiring establishment and maintenance
of secure configurations for enterprise assets and software. Secure configuration addresses
default credentials, unnecessary services, excessive permissions, and missing security
settings that create exploitable attack surface. CIS Benchmarks provide detailed
configuration guidance for operating systems, applications, and network devices, with
automated compliance scanning verifying adherence.")

(defnode *cis-account-management* cis-control
  :name "CIS Control 5: Account Management"
  :description "The fifth CIS Critical Security Control focusing on using processes and tools
to assign and manage authorization to credentials for user accounts, including administrator
and service accounts. Account management encompasses lifecycle management, privileged access
controls, multi-factor authentication, and regular access reviews. Compromised credentials
are the leading initial access vector, making account management a foundational security
control.")

(defnode *cis-access-control-management* cis-control
  :name "CIS Control 6: Access Control Management"
  :description "The sixth CIS Critical Security Control focused on using processes and tools
to create, assign, manage, and revoke access credentials and privileges for user, admin,
and service accounts. Access control management implements the principle of least privilege,
role-based access, and regular entitlement reviews. It ensures that access is granted
based on business need and revoked promptly when no longer required.")

;;; ===========================================================================
;;; Section 4: Compliance Standards
;;; ===========================================================================

(defnode *pci-dss-standard* compliance-standard
  :name "PCI DSS"
  :description "The Payment Card Industry Data Security Standard, a set of security
requirements for organizations that store, process, or transmit payment card data.
PCI DSS defines twelve requirement categories covering network security, access control,
vulnerability management, monitoring, and security policy. Compliance is validated through
self-assessment questionnaires or qualified security assessor audits depending on
transaction volume.")

(defnode *hipaa-standard* compliance-standard
  :name "HIPAA"
  :description "The Health Insurance Portability and Accountability Act, US federal legislation
establishing national standards for protecting individuals' electronic personal health
information. The HIPAA Security Rule requires covered entities and business associates to
implement administrative, physical, and technical safeguards including access controls,
audit controls, integrity controls, and transmission security. Violations can result in
civil and criminal penalties.")

(defnode *gdpr-standard* compliance-standard
  :name "GDPR"
  :description "The General Data Protection Regulation, a European Union regulation on data
protection and privacy that applies to all organizations processing personal data of EU
residents regardless of the organization's location. GDPR establishes principles including
lawfulness, data minimization, and purpose limitation, and grants individuals rights
including access, erasure, and portability. Non-compliance can result in fines up to four
percent of annual global turnover.")

(defnode *sox-standard* compliance-standard
  :name "SOX"
  :description "The Sarbanes-Oxley Act, US federal legislation enacted in 2002 requiring
publicly traded companies to maintain adequate internal controls over financial reporting.
SOX Section 404 requires management assessment and external audit of internal controls,
with significant implications for IT systems that process financial data. IT controls
including access management, change management, and audit logging are critical SOX
compliance components.")

(defnode *iso-27001-standard* compliance-standard
  :name "ISO 27001"
  :description "An international standard specifying requirements for establishing,
implementing, maintaining, and continually improving an Information Security Management
System. ISO 27001 provides a systematic approach to managing sensitive information security
through risk assessment, control selection from Annex A, and ongoing monitoring. Certification
by accredited auditors demonstrates to customers and partners that an organization follows
recognized security management practices.")

(defnode *fedramp-standard* compliance-standard
  :name "FedRAMP"
  :description "The Federal Risk and Authorization Management Program, a US government program
that provides a standardized approach to security assessment, authorization, and continuous
monitoring for cloud products and services. FedRAMP uses NIST SP 800-53 controls as its
baseline and classifies systems at Low, Moderate, or High impact levels. Authorization
enables cloud service providers to serve federal agencies without duplicating security
assessments.")

;;; ===========================================================================
;;; Section 5: Security Maturity Models
;;; ===========================================================================

(defnode *cmmc-model* security-maturity-model
  :name "CMMC"
  :description "The Cybersecurity Maturity Model Certification, a framework developed by the
US Department of Defense to assess and enhance the cybersecurity posture of companies in
the Defense Industrial Base. CMMC defines three levels of maturity from foundational through
advanced, requiring increasingly rigorous implementation of NIST SP 800-171 controls.
Certification is required for DoD contracts handling Controlled Unclassified Information.")

(defnode *nist-csf-tiers* security-maturity-model
  :name "NIST CSF Implementation Tiers"
  :description "The four implementation tiers of the NIST Cybersecurity Framework that
characterize an organization's cybersecurity risk management practices from Partial through
Adaptive. Tiers assess the degree to which cybersecurity risk management is informed by
business needs, integrated into organizational risk management, and capable of adapting to
a changing threat landscape. They provide context for how an organization views cybersecurity
risk and its processes for managing that risk.")

(defnode *capability-maturity-model* security-maturity-model
  :name "Security Capability Maturity Model"
  :description "A framework for assessing the maturity of security processes across defined
levels from initial and ad-hoc through optimized and continuously improving. Security
maturity models help organizations benchmark their current capabilities, identify gaps,
and plan incremental improvements. Common maturity levels range from reactive and undefined
processes to proactive, measured, and continuously optimized security operations.")

;;; ===========================================================================
;;; Section 6: Security Audit Concepts
;;; ===========================================================================

(defnode *internal-audit* security-audit-concept
  :name "Internal Security Audit"
  :description "An assessment conducted by an organization's own audit or security team to
evaluate the effectiveness of security controls, policies, and procedures against internal
standards and regulatory requirements. Internal audits provide ongoing assurance, identify
control gaps, and verify remediation of previously identified findings. They are conducted
more frequently than external audits and enable continuous improvement of the security
program.")

(defnode *external-audit* security-audit-concept
  :name "External Security Audit"
  :description "An independent assessment conducted by qualified third-party auditors to
evaluate an organization's security controls against specific standards or frameworks.
External audits provide objective assurance to stakeholders, customers, and regulators
and are often required for compliance certifications such as ISO 27001, SOC 2, and PCI DSS.
The independence of external auditors adds credibility to the assessment findings.")

(defnode *soc2-audit* security-audit-concept
  :name "SOC 2 Audit"
  :description "A service organization control audit developed by the AICPA that evaluates an
organization's controls relevant to security, availability, processing integrity,
confidentiality, and privacy. SOC 2 reports are the predominant mechanism for technology
service providers to demonstrate security controls to enterprise customers. Type I reports
evaluate control design at a point in time, while Type II reports evaluate operational
effectiveness over a period.")

(defnode *gap-analysis* security-audit-concept
  :name "Gap Analysis"
  :description "A systematic comparison of an organization's current security posture against
a desired state defined by a framework, standard, or regulatory requirement. Gap analysis
identifies specific controls that are missing, partially implemented, or ineffective, and
provides the foundation for remediation planning and resource allocation. It is typically
the first step in compliance programs and security improvement initiatives.")

;;; ===========================================================================
;;; Section 7: Risk Management Concepts
;;; ===========================================================================

(defnode *risk-assessment-concept* risk-management-concept
  :name "Risk Assessment"
  :description "A systematic process for identifying, analyzing, and evaluating cybersecurity
risks to organizational assets, operations, and individuals. Risk assessment combines
threat identification, vulnerability analysis, and impact assessment to determine risk
levels and prioritize mitigation efforts. Quantitative methods assign monetary values to
risks while qualitative methods use ordinal scales, with both approaches informing risk
treatment decisions.")

(defnode *risk-treatment* risk-management-concept
  :name "Risk Treatment"
  :description "The process of selecting and implementing measures to modify identified risks,
choosing from four fundamental strategies: mitigation through controls, acceptance of
residual risk, transfer through insurance or contracts, and avoidance by eliminating the
risk source. Risk treatment decisions balance the cost of controls against the potential
impact of realized threats. A risk treatment plan documents selected strategies, responsible
parties, and implementation timelines.")

(defnode *threat-modeling-concept* risk-management-concept
  :name "Threat Modeling"
  :description "A structured approach to identifying and prioritizing potential threats to a
system by analyzing its architecture, data flows, and trust boundaries. Common threat
modeling methodologies include STRIDE for categorizing threats, PASTA for risk-centric
analysis, and attack trees for structured decomposition. Threat modeling conducted during
system design enables proactive security architecture decisions that are significantly more
cost-effective than post-implementation remediation.")

(defnode *business-continuity* risk-management-concept
  :name "Business Continuity Planning"
  :description "The process of developing advance arrangements and procedures to ensure that
an organization can continue essential functions during and after a disaster or major
disruption. BCP encompasses business impact analysis, recovery strategy development,
plan development, and regular testing. It addresses scenarios from natural disasters to
ransomware attacks, with recovery time objectives and recovery point objectives defining
acceptable downtime and data loss thresholds.")

(defnode *security-metrics* risk-management-concept
  :name "Security Metrics"
  :description "Quantitative measurements used to assess the effectiveness of security controls,
track security program performance, and communicate security posture to stakeholders.
Meaningful security metrics include mean time to detect and respond to incidents, percentage
of assets patched within SLA, phishing simulation click rates, and vulnerability scan
coverage. Effective metrics programs align measurements with organizational risk objectives
and drive continuous improvement.")
