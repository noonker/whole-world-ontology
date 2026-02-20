;;;; threats.lisp — Threat actors, malware types, attack vectors, kill chain phases

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Threat Actors
;;; ===========================================================================

(defnode *nation-state-actor* threat-actor
  :name "Nation-State Actor"
  :description "A government-sponsored or government-affiliated threat group conducting cyber
operations for strategic intelligence, military advantage, or geopolitical influence.
Nation-state actors possess the most sophisticated capabilities, including zero-day exploits,
custom malware platforms, and sustained multi-year campaigns. Notable groups include APT28,
APT29, Lazarus Group, and Equation Group, targeting critical infrastructure, defense, and
diplomatic entities."
  :motivation :espionage)

(defnode *cybercriminal-group* threat-actor
  :name "Cybercriminal Group"
  :description "An organized group motivated primarily by financial gain, operating ransomware-
as-a-service platforms, banking trojans, business email compromise schemes, and
cryptocurrency theft operations. Cybercriminal groups such as REvil, Conti, and FIN7
operate with increasingly sophisticated corporate-like structures including recruitment,
customer service, and affiliate programs. They cause an estimated hundreds of billions of
dollars in annual global damages."
  :motivation :financial)

(defnode *hacktivist-actor* threat-actor
  :name "Hacktivist"
  :description "A threat actor motivated by political, social, or ideological goals who uses
cyber attacks to promote causes, embarrass targets, or disrupt operations. Hacktivists
employ website defacement, DDoS attacks, data leaks, and doxxing as forms of digital
protest. Groups such as Anonymous and recent pro-national hacktivism collectives blur
the line between activism and criminal activity."
  :motivation :hacktivism)

(defnode *insider-threat* threat-actor
  :name "Insider Threat"
  :description "A current or former employee, contractor, or business partner who misuses
authorized access to compromise the confidentiality, integrity, or availability of
organizational information. Insider threats are particularly dangerous because they
bypass perimeter defenses and possess legitimate credentials and knowledge of internal
systems. Detection requires behavioral analytics, data loss prevention, and the principle
of least privilege."
  :motivation :financial)

(defnode *script-kiddie* threat-actor
  :name "Script Kiddie"
  :description "An unskilled threat actor who uses pre-built tools, exploit kits, and
publicly available scripts to conduct attacks without understanding the underlying
techniques. Despite limited technical sophistication, script kiddies can cause significant
damage through widely available automated tools and exploit frameworks. Their attacks
are typically opportunistic, targeting known vulnerabilities in unpatched systems."
  :motivation :destruction)

(defnode *advanced-persistent-threat* threat-actor
  :name "Advanced Persistent Threat"
  :description "A classification for threat groups characterized by sustained, targeted
intrusion campaigns using advanced techniques to maintain long-term access to victim
networks. APT groups typically operate with state backing or substantial resources,
employing custom malware, zero-day exploits, and sophisticated social engineering.
The term was coined by the US Air Force in 2006 and is now tracked through numbered
designations by security vendors."
  :motivation :espionage)

(defnode *cyber-terrorist* threat-actor
  :name "Cyber Terrorist"
  :description "A threat actor who uses cyber attacks to cause widespread fear, physical damage,
or disruption of critical infrastructure in pursuit of ideological objectives. While
true destructive cyber terrorism remains relatively rare, attacks on industrial control
systems, power grids, and transportation networks represent credible threats. The
convergence of IT and operational technology increases the potential for cyber-physical
consequences."
  :motivation :destruction)

;;; ===========================================================================
;;; Section 2: Malware Types
;;; ===========================================================================

(defnode *computer-virus* file-infector
  :name "Computer Virus"
  :description "Self-replicating malware that propagates by inserting copies of itself into
other executable programs, boot sectors, or document macros. Viruses require user action
to execute the infected host program and spread, distinguishing them from worms. Early
viruses such as Brain, ILOVEYOU, and Melissa caused widespread damage, while modern
variants combine viral propagation with other malware capabilities.")

(defnode *computer-worm* malware-type
  :name "Computer Worm"
  :description "Self-replicating malware that propagates autonomously across networks without
requiring user interaction or a host program. Worms exploit vulnerabilities in network
services, email systems, or operating systems to spread rapidly, often consuming bandwidth
and system resources. Historically significant worms include Morris, Code Red, Slammer,
and WannaCry, which combined worm propagation with ransomware.")

(defnode *trojan-horse-malware* trojan-type
  :name "Trojan Horse"
  :description "Malware disguised as legitimate software that performs malicious actions once
installed, including creating backdoors, stealing data, or downloading additional payloads.
Unlike viruses and worms, trojans do not self-replicate but rely on social engineering to
trick users into installation. Remote Access Trojans provide attackers with full control
over compromised systems and are a primary tool of APT groups.")

(defnode *ransomware* ransomware-type
  :name "Ransomware"
  :description "Malware that encrypts victim files or locks systems and demands payment,
typically in cryptocurrency, for restoration of access. Modern ransomware operations use
double extortion, exfiltrating data before encryption and threatening public release.
Ransomware-as-a-Service platforms such as LockBit and BlackCat enable affiliates to
conduct attacks, causing billions of dollars in annual damages to organizations worldwide.")

(defnode *rootkit-malware* rootkit-type
  :name "Rootkit"
  :description "Stealthy malware designed to maintain persistent, privileged access while
actively concealing its presence from detection tools and system administrators. Rootkits
operate at various levels including user-mode, kernel-mode, hypervisor, and firmware,
with deeper levels providing greater stealth and persistence. Kernel rootkits modify
operating system data structures to hide processes, files, network connections, and
registry entries.")

(defnode *spyware-malware* spyware-type
  :name "Spyware"
  :description "Malware designed to covertly collect information from a target system including
keystrokes, screen captures, browsing history, and credentials. Commercial spyware such as
Pegasus can compromise mobile devices through zero-click exploits, enabling surveillance of
calls, messages, and location. Spyware is used by both cybercriminals for credential theft
and by government agencies for targeted surveillance operations.")

(defnode *adware-malware* malware-type
  :name "Adware"
  :description "Software that displays unwanted advertisements, often bundled with free
applications or installed through deceptive download practices. While less destructive than
other malware categories, adware degrades system performance, tracks user behavior for
targeted advertising, and may serve as a vector for more malicious payloads. The boundary
between aggressive advertising and malware remains legally and technically contested.")

(defnode *botnet-malware* malware-type
  :name "Botnet"
  :description "A network of compromised computers controlled remotely through command-and-
control infrastructure to perform coordinated malicious activities. Botnets are used for
distributed denial-of-service attacks, spam distribution, cryptocurrency mining, and
credential stuffing. Notable botnets such as Mirai, Emotet, and TrickBot have comprised
millions of infected devices, with IoT botnets exploiting insecure embedded devices.")

(defnode *keylogger-malware* spyware-type
  :name "Keylogger"
  :description "Malware that records keystrokes on a compromised system to capture passwords,
credit card numbers, and other sensitive information as it is typed. Keyloggers may operate
at the hardware level, kernel driver level, or application level, with software keyloggers
often delivered as components of trojans or spyware. They remain one of the most effective
techniques for credential harvesting in targeted attacks.")

(defnode *fileless-malware* malware-type
  :name "Fileless Malware"
  :description "Malware that operates entirely in memory without writing persistent files to
disk, evading traditional file-based antivirus detection. Fileless attacks leverage
legitimate system tools such as PowerShell, WMI, and macro-enabled documents to execute
malicious code in memory. They achieve persistence through registry modifications, scheduled
tasks, or WMI event subscriptions rather than traditional file-based mechanisms.")

(defnode *logic-bomb-malware* malware-type
  :name "Logic Bomb"
  :description "Malicious code inserted into a legitimate program that lies dormant until
triggered by a specific condition such as a date, event, or absence of a particular user
account. Logic bombs are typically planted by insiders with authorized access and can cause
data destruction, system disruption, or unauthorized disclosure. They are particularly
difficult to detect because they reside within trusted code and may not activate for
extended periods.")

(defnode *cryptominer-malware* malware-type
  :name "Cryptominer"
  :description "Malware that hijacks computing resources to mine cryptocurrency without the
system owner's knowledge or consent, also known as cryptojacking. Cryptominers consume CPU
and GPU resources, increase electricity costs, degrade performance, and may cause hardware
damage through sustained high utilization. They are distributed through compromised
websites, malicious containers, and exploitation of cloud infrastructure credentials.")

;;; ===========================================================================
;;; Section 3: Attack Vectors
;;; ===========================================================================

(defnode *phishing-vector* attack-vector
  :name "Phishing"
  :description "A social engineering attack that uses deceptive communications, typically email,
to trick recipients into revealing credentials, installing malware, or authorizing
fraudulent transactions. Spear phishing targets specific individuals with personalized
lures, while whaling targets senior executives. Phishing remains the most common initial
access vector, with sophisticated campaigns using domain spoofing, HTML smuggling, and
multi-factor authentication bypass techniques.")

(defnode *drive-by-download* attack-vector
  :name "Drive-by Download"
  :description "An attack that automatically downloads and executes malicious code when a user
visits a compromised or malicious website, often exploiting browser or plugin vulnerabilities
without requiring user interaction beyond navigating to the page. Drive-by downloads use
exploit kits that probe for vulnerable software versions and deliver appropriate payloads.
Browser sandboxing and automatic updates have reduced but not eliminated this attack vector.")

(defnode *supply-chain-attack* attack-vector
  :name "Supply Chain Attack"
  :description "An attack that compromises a target by infiltrating a trusted vendor, software
provider, or development tool in the target's supply chain. Notable examples include the
SolarWinds attack compromising the Orion build system, and the compromised npm and PyPI
packages targeting developers. Supply chain attacks are particularly dangerous because they
exploit existing trust relationships and can affect thousands of downstream organizations
simultaneously.")

(defnode *watering-hole-attack* attack-vector
  :name "Watering Hole Attack"
  :description "A targeted attack strategy that compromises websites frequently visited by the
intended victim group, infecting visitors who match the attacker's targeting criteria. The
attacker profiles the target organization's browsing habits, compromises a trusted third-
party site, and deploys selective exploits. Watering hole attacks combine the efficiency of
web-based attacks with the precision of targeted operations.")

(defnode *social-engineering-vector* attack-vector
  :name "Social Engineering"
  :description "Attack techniques that manipulate human psychology to bypass security controls,
exploiting trust, authority, urgency, and other cognitive biases. Social engineering
encompasses phishing, pretexting, baiting, tailgating, and quid pro quo attacks. It is
consistently the most effective attack vector because it targets the human element, which
cannot be patched, and often serves as the initial foothold for sophisticated intrusions.")

(defnode *zero-day-exploit-vector* attack-vector
  :name "Zero-Day Exploit"
  :description "An attack exploiting a previously unknown vulnerability for which no patch or
mitigation exists, giving defenders zero days of advance warning. Zero-day exploits command
premium prices on vulnerability markets, ranging from tens of thousands to millions of
dollars depending on the target software's value. They are primarily used by nation-state
actors and are the cornerstone of sophisticated offensive cyber operations.")

(defnode *credential-stuffing-vector* attack-vector
  :name "Credential Stuffing"
  :description "An automated attack that uses stolen username-password pairs from data breaches
to attempt authentication against other services, exploiting password reuse across accounts.
Credential stuffing attacks leverage billions of leaked credentials and can test thousands
of accounts per second using distributed infrastructure. Defense requires multi-factor
authentication, rate limiting, bot detection, and breach credential monitoring.")

(defnode *usb-drop-attack* attack-vector
  :name "USB Drop Attack"
  :description "A physical social engineering attack in which malicious USB devices are
strategically placed for targets to find and connect to their systems. Malicious USB
devices may contain autorun malware, act as HID keyboard devices executing rapid keystroke
injection, or exploit USB stack vulnerabilities. The attack exploits human curiosity and
was famously used in the Stuxnet campaign against Iranian nuclear facilities.")

(defnode *man-in-the-middle-vector* attack-vector
  :name "Man-in-the-Middle Attack"
  :description "An attack where the adversary secretly intercepts and potentially alters
communications between two parties who believe they are communicating directly with each
other. MitM attacks exploit weaknesses in authentication, encryption, or network routing
to position the attacker between legitimate endpoints. Common techniques include ARP
spoofing, DNS spoofing, SSL stripping, and rogue access points.")

;;; ===========================================================================
;;; Section 4: Cyber Kill Chain Phases
;;; ===========================================================================

(defnode *reconnaissance-phase* kill-chain-phase
  :name "Reconnaissance"
  :description "The first phase of the Lockheed Martin Cyber Kill Chain in which the attacker
researches, identifies, and selects targets through passive and active information gathering.
Reconnaissance includes harvesting email addresses, mapping network infrastructure, scanning
for vulnerabilities, and collecting OSINT from social media and public records. This phase
may span weeks or months for sophisticated threat actors."
  :order 1)

(defnode *weaponization-phase* kill-chain-phase
  :name "Weaponization"
  :description "The kill chain phase in which the attacker combines a remote access tool with
an exploit into a deliverable payload, such as a weaponized document, malicious link, or
trojanized application. Weaponization occurs in the attacker's environment and is not
directly observable by the defender. It involves selecting or developing exploits, creating
command-and-control infrastructure, and testing payloads against security controls."
  :order 2)

(defnode *delivery-phase* kill-chain-phase
  :name "Delivery"
  :description "The kill chain phase in which the weaponized payload is transmitted to the
target environment through vectors such as email attachments, malicious websites, USB
devices, or compromised software updates. Delivery is the first phase where the defender
can detect and block the attack, making it a critical defensive focus. Email remains the
dominant delivery mechanism, with adversaries continuously evolving techniques to bypass
filtering controls."
  :order 3)

(defnode *exploitation-phase* kill-chain-phase
  :name "Exploitation"
  :description "The kill chain phase in which the delivered payload triggers, exploiting a
vulnerability in software, hardware, or human behavior to execute the attacker's code on
the target system. Exploitation may target application vulnerabilities, operating system
flaws, or user trust through social engineering. Defensive measures include patching,
exploit mitigation technologies such as ASLR and DEP, and application sandboxing."
  :order 4)

(defnode *installation-phase* kill-chain-phase
  :name "Installation"
  :description "The kill chain phase in which the attacker installs persistent access mechanisms
on the compromised system, such as backdoors, web shells, rootkits, or scheduled tasks.
Installation establishes a foothold that survives system reboots and user logoffs. Defenders
focus on detecting newly created files, registry modifications, service installations, and
other persistence indicators through endpoint detection and response tools."
  :order 5)

(defnode *command-and-control-phase* kill-chain-phase
  :name "Command and Control"
  :description "The kill chain phase in which the compromised system establishes a communication
channel back to the attacker's infrastructure for receiving commands and exfiltrating data.
C2 channels use techniques such as DNS tunneling, HTTPS beaconing, encrypted custom
protocols, and legitimate cloud services to evade network monitoring. Detecting C2 traffic
requires behavioral analysis, threat intelligence, and anomaly detection."
  :order 6)

(defnode *actions-on-objectives-phase* kill-chain-phase
  :name "Actions on Objectives"
  :description "The final kill chain phase in which the attacker achieves their ultimate goal,
whether data exfiltration, data destruction, lateral movement to additional targets,
ransomware deployment, or long-term espionage. The time from initial access to objective
completion, known as breakout time, ranges from minutes for automated attacks to months
for patient nation-state operations. This phase represents the realization of the threat
actor's motivation."
  :order 7)

;;; ===========================================================================
;;; Section 5: Additional Threat Concepts
;;; ===========================================================================

(defnode *lateral-movement-concept* attack-vector
  :name "Lateral Movement"
  :description "Post-exploitation techniques used by attackers to move through a network from
the initially compromised system to access additional hosts and resources. Lateral movement
techniques include pass-the-hash, pass-the-ticket, remote service exploitation, and abuse
of administrative tools such as PsExec and WMI. Detecting lateral movement requires
monitoring authentication events, network connections, and process execution across
endpoints.")

(defnode *privilege-escalation-vector* attack-vector
  :name "Privilege Escalation"
  :description "Techniques used by attackers to gain higher-level permissions than initially
obtained, progressing from standard user access to administrator or system-level privileges.
Privilege escalation exploits misconfigured services, vulnerable kernel drivers, unpatched
software, or credential exposure. It is a critical step in most attack chains, enabling
persistence, lateral movement, and access to sensitive data and systems.")

(defnode *data-exfiltration-concept* attack-vector
  :name "Data Exfiltration"
  :description "The unauthorized transfer of data from a compromised system to an attacker-
controlled location, representing the objective of many cyber espionage and cybercrime
operations. Exfiltration techniques include encrypted channels, DNS tunneling, steganography,
and abuse of legitimate cloud storage services. Data loss prevention systems, network
monitoring, and egress filtering are primary defenses against exfiltration.")

(defnode *persistence-mechanism* attack-vector
  :name "Persistence Mechanism"
  :description "Techniques used by attackers to maintain access to compromised systems across
reboots, credential changes, and remediation attempts. Common persistence mechanisms include
registry run keys, scheduled tasks, boot sector modification, DLL search order hijacking,
and creation of rogue accounts. Thorough persistence analysis is essential during incident
response to ensure complete eradication of attacker access.")

(defnode *living-off-the-land* attack-vector
  :name "Living off the Land"
  :description "An attack methodology that uses legitimate, pre-installed system tools and
features to conduct malicious activities, avoiding the deployment of custom malware that
might trigger detection. LOLBin techniques exploit tools such as PowerShell, certutil,
mshta, and regsvr32 that are trusted by security controls. This approach significantly
complicates detection because the tools and behaviors are indistinguishable from legitimate
administrative activity.")
