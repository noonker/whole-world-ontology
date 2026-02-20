;;;; offensive-security.lisp — Pentest phases, red teaming, exploits, offensive tools

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Penetration Testing Phases
;;; ===========================================================================

(defnode *pentest-planning* pentest-phase
  :name "Planning and Scoping"
  :description "The initial pentest phase establishing the engagement's objectives, scope,
rules of engagement, legal authorization, and communication protocols with the client.
Planning defines in-scope systems, testing windows, escalation procedures, and out-of-
bounds targets. A clear scope document and signed authorization are essential legal
safeguards that distinguish authorized security testing from unauthorized access."
  :order 1)

(defnode *pentest-reconnaissance* pentest-phase
  :name "Reconnaissance"
  :description "The pentest phase dedicated to gathering information about the target through
passive and active techniques. Passive reconnaissance collects OSINT from public sources
including DNS records, WHOIS data, social media, and job postings. Active reconnaissance
involves network scanning, port enumeration, service fingerprinting, and vulnerability
scanning to map the attack surface and identify potential entry points."
  :order 2)

(defnode *pentest-exploitation* pentest-phase
  :name "Exploitation"
  :description "The pentest phase where identified vulnerabilities are exploited to demonstrate
real-world impact, gain access to target systems, and validate vulnerability severity.
Exploitation uses a combination of automated tools, custom scripts, and manual techniques
to compromise systems through network service exploitation, web application attacks, social
engineering, or physical access. Careful exploitation avoids denial of service or data
corruption in production environments."
  :order 3)

(defnode *pentest-post-exploitation* pentest-phase
  :name "Post-Exploitation"
  :description "The pentest phase following initial compromise, focused on demonstrating the
full impact through privilege escalation, lateral movement, persistence establishment, and
data access or exfiltration simulation. Post-exploitation activities map the internal
network, harvest credentials, access sensitive data, and demonstrate the attacker's
potential reach from the initial foothold. This phase provides the most valuable findings
for improving defensive capabilities."
  :order 4)

(defnode *pentest-reporting* pentest-phase
  :name "Reporting"
  :description "The final pentest phase producing detailed documentation of findings, including
vulnerability descriptions, exploitation evidence, risk ratings, and remediation
recommendations. Reports typically include an executive summary for leadership and technical
details for remediation teams, with findings prioritized by business impact and
exploitability. Quality reporting translates technical findings into actionable risk
information that drives security improvements."
  :order 5)

;;; ===========================================================================
;;; Section 2: Red Team Concepts
;;; ===========================================================================

(defnode *red-team-operation* red-team-concept
  :name "Red Team Operation"
  :description "A goal-oriented, adversary-simulation engagement that tests an organization's
detection and response capabilities by emulating real threat actor tactics, techniques, and
procedures. Unlike penetration testing which focuses on finding vulnerabilities, red team
operations assess the effectiveness of the entire security program including people,
processes, and technology. Red teams operate covertly with minimal scope restrictions to
simulate realistic attack scenarios.")

(defnode *purple-team-exercise* red-team-concept
  :name "Purple Team Exercise"
  :description "A collaborative exercise where red team attackers and blue team defenders work
together in real-time to test and improve detection and response capabilities. Purple
teaming maximizes the value of offensive testing by providing immediate feedback on which
attacks were detected, which were missed, and how detection can be improved. It
accelerates the development of detection rules, response procedures, and analyst skills.")

(defnode *assumed-breach-testing* red-team-concept
  :name "Assumed Breach Testing"
  :description "A testing methodology that begins from a position of simulated initial
compromise, such as a compromised workstation or stolen credentials, to evaluate internal
security controls and incident response capabilities. Assumed breach testing focuses
resources on post-exploitation assessment rather than initial access, testing network
segmentation, detection capabilities, and incident response processes. It reflects the
reality that initial compromise is often achievable given sufficient motivation.")

(defnode *adversary-emulation* red-team-concept
  :name "Adversary Emulation"
  :description "The practice of replicating the specific tactics, techniques, and procedures
of known threat actors to test defenses against realistic attack scenarios. Adversary
emulation plans are developed from threat intelligence mapped to frameworks such as MITRE
ATT&CK, enabling testing against specific threat profiles relevant to the organization.
MITRE's ATT&CK Evaluations and SCYTHE's community threat emulation plans provide
structured approaches.")

(defnode *social-engineering-pentest* red-team-concept
  :name "Social Engineering Testing"
  :description "Authorized testing of an organization's human security controls through phishing
campaigns, vishing calls, physical access attempts, and pretexting scenarios. Social
engineering assessments measure employee security awareness, evaluate the effectiveness of
security training programs, and identify gaps in physical security controls. Results inform
targeted awareness training and process improvements to reduce human-factor risk.")

(defnode *physical-pentest* red-team-concept
  :name "Physical Penetration Testing"
  :description "Authorized testing of physical security controls including badge access systems,
locks, surveillance cameras, security guard procedures, and visitor management processes.
Physical penetration testers attempt to gain unauthorized access to facilities through
tailgating, lock picking, badge cloning, and social engineering of security personnel.
Findings often reveal gaps in physical security that directly impact information security.")

;;; ===========================================================================
;;; Section 3: Vulnerability Assessment Types
;;; ===========================================================================

(defnode *network-vulnerability-scan* vulnerability-assessment-type
  :name "Network Vulnerability Scanning"
  :description "Automated scanning of network hosts and services to identify known
vulnerabilities, misconfigurations, and compliance deviations using tools such as Nessus,
Qualys, and OpenVAS. Network vulnerability scanners probe open ports, identify service
versions, and match them against vulnerability databases. Regular scanning provides
continuous visibility into the organization's vulnerability posture and prioritizes
remediation efforts.")

(defnode *web-application-assessment* vulnerability-assessment-type
  :name "Web Application Assessment"
  :description "Systematic evaluation of web applications for security vulnerabilities through
a combination of automated scanning and manual testing techniques. Web application
assessments test for OWASP Top 10 vulnerabilities, business logic flaws, and authentication
weaknesses that automated tools may miss. They combine DAST scanning with manual testing
of complex workflows, authorization matrices, and application-specific attack surfaces.")

(defnode *code-review-assessment* vulnerability-assessment-type
  :name "Security Code Review"
  :description "Manual or tool-assisted examination of source code to identify security
vulnerabilities, insecure coding practices, and design-level flaws that automated tools may
miss. Security code review combines SAST tool findings with expert analysis of
authentication logic, authorization enforcement, cryptographic implementations, and data
handling practices. It is particularly valuable for identifying business logic
vulnerabilities and architectural weaknesses.")

(defnode *cloud-security-assessment* vulnerability-assessment-type
  :name "Cloud Security Assessment"
  :description "Evaluation of cloud infrastructure security configurations, identity and access
management policies, network controls, and data protection mechanisms across cloud service
providers. Cloud security assessments check for overly permissive IAM policies, exposed
storage buckets, unencrypted data stores, and misconfigured security groups. They use cloud-
specific tools such as ScoutSuite, Prowler, and cloud-native security posture management
services.")

;;; ===========================================================================
;;; Section 4: Exploit Categories
;;; ===========================================================================

(defnode *memory-corruption-exploit* exploit-category
  :name "Memory Corruption Exploit"
  :description "Exploits that leverage memory safety vulnerabilities such as buffer overflows,
use-after-free, and heap corruption to achieve arbitrary code execution or information
disclosure. Memory corruption exploits must bypass modern mitigations including ASLR, DEP,
stack canaries, and CFI through techniques such as ROP chains, heap spraying, and
information leak chaining. They remain the primary class of high-severity exploits against
systems software.")

(defnode *web-exploit-category* exploit-category
  :name "Web Application Exploit"
  :description "Exploits targeting vulnerabilities in web applications including injection
flaws, authentication bypass, server-side request forgery, and deserialization attacks.
Web exploits often chain multiple vulnerabilities to achieve significant impact, such as
combining SSRF with cloud metadata access for credential theft. The widespread attack
surface of internet-facing web applications makes them the most frequently targeted
technology category.")

(defnode *privilege-escalation-exploit* exploit-category
  :name "Privilege Escalation Exploit"
  :description "Exploits that elevate attacker permissions from a lower to a higher privilege
level, typically targeting kernel vulnerabilities, setuid binaries, service misconfigurations,
or credential exposure. Local privilege escalation to root or SYSTEM is a critical step
in most attack chains following initial access. Public exploit databases track hundreds
of privilege escalation vulnerabilities across operating systems and applications.")

(defnode *authentication-bypass-exploit* exploit-category
  :name "Authentication Bypass Exploit"
  :description "Exploits that circumvent authentication mechanisms to gain unauthorized access
without valid credentials. Authentication bypass techniques include SQL injection in login
forms, exploitation of password reset flaws, session token prediction, and cryptographic
implementation weaknesses. Critical authentication bypass vulnerabilities such as those
in VPN appliances and web management interfaces are frequently exploited in initial access
operations.")

(defnode *supply-chain-exploit* exploit-category
  :name "Supply Chain Exploit"
  :description "Exploits that compromise software distribution mechanisms, build systems, or
trusted third-party components to deliver malicious code to downstream targets. Supply
chain exploits have affected package repositories, software update mechanisms, and hardware
manufacturing processes. The SolarWinds, Codecov, and various npm package compromises
demonstrate the scale and impact of supply chain attacks against the software development
ecosystem.")

;;; ===========================================================================
;;; Section 5: Bug Bounty Concepts
;;; ===========================================================================

(defnode *bug-bounty-program* bug-bounty-concept
  :name "Bug Bounty Program"
  :description "A crowdsourced security testing program that rewards external researchers for
responsibly disclosing security vulnerabilities in an organization's products and services.
Bug bounty programs harness the global security research community to find vulnerabilities
that internal testing may miss. Platforms such as HackerOne and Bugcrowd facilitate programs
ranging from small startups to major technology companies and government agencies.")

(defnode *responsible-disclosure* bug-bounty-concept
  :name "Responsible Disclosure"
  :description "A vulnerability disclosure practice where the discoverer privately reports the
vulnerability to the affected vendor and allows a reasonable time for remediation before
public disclosure. Responsible disclosure, also called coordinated disclosure, balances
the public interest in vulnerability awareness with the need to protect users during the
remediation window. Standard disclosure timelines typically allow 90 days, as established
by Google Project Zero.")

(defnode *vulnerability-reward-program* bug-bounty-concept
  :name "Vulnerability Reward Program"
  :description "A formal program offering monetary rewards scaled to vulnerability severity and
impact for valid security vulnerability reports. Reward amounts range from hundreds of
dollars for low-severity issues to millions for critical remote code execution
vulnerabilities in major platforms. Google, Microsoft, and Apple operate programs with
annual payouts exceeding ten million dollars, incentivizing ethical security research over
black market vulnerability sales.")

;;; ===========================================================================
;;; Section 6: Offensive Tool Types
;;; ===========================================================================

(defnode *network-scanner-tool* offensive-tool-type
  :name "Network Scanner"
  :description "Security tools that discover hosts, open ports, running services, and operating
systems on a network through active probing techniques. Nmap is the predominant network
scanner, using TCP, UDP, and ICMP probes with sophisticated timing and evasion capabilities.
Network scanning is the foundational reconnaissance step in penetration testing, providing
the attack surface map that guides subsequent vulnerability assessment and exploitation.")

(defnode *vulnerability-scanner-tool* offensive-tool-type
  :name "Vulnerability Scanner"
  :description "Automated tools that identify known vulnerabilities in systems and applications
by probing services, checking software versions, and testing for specific vulnerability
conditions. Enterprise vulnerability scanners such as Nessus, Qualys, and Rapid7 maintain
extensive vulnerability databases and provide risk-based prioritization. They are used both
offensively in penetration testing and defensively in vulnerability management programs.")

(defnode *exploitation-framework-tool* offensive-tool-type
  :name "Exploitation Framework"
  :description "Integrated platforms providing exploit modules, payloads, encoders, and post-
exploitation tools for conducting penetration testing and security research. Metasploit
Framework is the dominant open-source exploitation platform with thousands of exploit
modules and post-exploitation capabilities. Commercial frameworks such as Cobalt Strike
provide advanced adversary simulation capabilities including malleable C2 profiles and
beacon payloads.")

(defnode *password-cracking-tool* offensive-tool-type
  :name "Password Cracking Tool"
  :description "Tools that recover plaintext passwords from cryptographic hashes through
dictionary attacks, brute-force enumeration, and rule-based mutations. Hashcat and John
the Ripper support hundreds of hash formats and leverage GPU acceleration to test billions
of password candidates per second. Password cracking is used in penetration testing to
demonstrate weak password policies and in forensics to recover access to encrypted
evidence.")

(defnode *packet-capture-tool* offensive-tool-type
  :name "Packet Capture Tool"
  :description "Tools that capture and analyze network traffic for security testing, network
troubleshooting, and forensic investigation. Wireshark provides detailed protocol analysis
with graphical packet inspection, while tcpdump enables command-line capture for scripting
and automation. In offensive contexts, packet capture tools identify credentials transmitted
in cleartext, map network services, and analyze proprietary protocols.")

(defnode *osint-tool* offensive-tool-type
  :name "OSINT Tool"
  :description "Tools that collect and analyze publicly available information to support
reconnaissance and intelligence gathering during security assessments. OSINT tools such as
Maltego, Shodan, and theHarvester aggregate data from DNS records, WHOIS databases, search
engines, social media, and internet-connected device databases. They enable passive
reconnaissance that reveals organizational structure, technology stack, and potential
attack vectors without direct target interaction.")
