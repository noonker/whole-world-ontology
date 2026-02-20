;;;; network-security.lisp — Firewalls, IDS/IPS, VPN, network attacks, security concepts

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Firewall Types
;;; ===========================================================================

(defnode *packet-filter-firewall* firewall-type
  :name "Packet Filter Firewall"
  :description "A first-generation firewall that examines individual packets against a set of
rules based on source and destination IP addresses, ports, and protocol types without
maintaining connection state. Packet filters operate at the network layer with minimal
performance overhead but cannot inspect application-layer content or track connection
states. They are still used in router ACLs and as a basic filtering layer in defense-in-
depth architectures.")

(defnode *stateful-firewall* firewall-type
  :name "Stateful Inspection Firewall"
  :description "A firewall that tracks the state of active network connections and makes
filtering decisions based on the context of traffic within established sessions. Stateful
inspection maintains a connection state table to distinguish legitimate return traffic from
unsolicited inbound connections, providing significantly better security than stateless
packet filters. It is the baseline technology in modern network firewalls and security
appliances.")

(defnode *next-gen-firewall* firewall-type
  :name "Next-Generation Firewall"
  :description "An advanced firewall combining traditional stateful inspection with deep packet
inspection, application awareness, intrusion prevention, and threat intelligence integration.
NGFWs identify and control applications regardless of port or protocol, enabling granular
policy enforcement such as allowing web browsing while blocking specific web applications.
Major NGFW vendors include Palo Alto Networks, Fortinet, and Check Point.")

(defnode *web-application-firewall* firewall-type
  :name "Web Application Firewall"
  :description "A specialized firewall that monitors, filters, and blocks HTTP/HTTPS traffic
between the internet and web applications to protect against application-layer attacks. WAFs
defend against OWASP Top 10 vulnerabilities including SQL injection, cross-site scripting,
and request forgery using signature-based, anomaly-based, and machine learning detection
methods. They are deployed as reverse proxies, cloud services, or application server
modules.")

(defnode *host-based-firewall* firewall-type
  :name "Host-Based Firewall"
  :description "A software firewall running on individual hosts that controls inbound and
outbound network traffic based on application-specific rules. Host-based firewalls such as
Windows Firewall, iptables, and nftables provide defense-in-depth when network firewalls
are bypassed and enable microsegmentation of individual workloads. They are essential
components of endpoint protection platforms and zero trust architectures.")

;;; ===========================================================================
;;; Section 2: Intrusion Detection and Prevention Systems
;;; ===========================================================================

(defnode *network-ids* ids-ips-type
  :name "Network IDS"
  :description "A system that monitors network traffic by examining packets against signatures
of known attacks and behavioral anomalies to detect malicious activity. Network IDS sensors
are deployed at strategic points in the network, typically connected to SPAN ports or network
taps. Signature-based detection identifies known threats while anomaly-based detection can
identify novel attacks, though with higher false positive rates.")

(defnode *network-ips* ids-ips-type
  :name "Network IPS"
  :description "An inline network security system that inspects traffic in real-time and
automatically blocks detected threats by dropping malicious packets or resetting connections.
Network IPS extends IDS capabilities by taking active prevention measures, operating inline
rather than passively monitoring traffic. Modern IPS systems incorporate threat intelligence
feeds, SSL decryption, and behavioral analysis to detect sophisticated attacks.")

(defnode *host-ids* ids-ips-type
  :name "Host-Based IDS"
  :description "An intrusion detection system installed on individual hosts that monitors system
calls, file modifications, registry changes, and log entries to detect compromise indicators.
HIDS tools such as OSSEC and Wazuh compare current system state against known-good baselines
and alert on deviations. They can detect attacks that bypass network monitoring, including
insider threats and encrypted malicious traffic.")

(defnode *host-ips* ids-ips-type
  :name "Host-Based IPS"
  :description "A host-resident security system that monitors and actively prevents malicious
activity by blocking suspicious system calls, file modifications, and process behaviors in
real-time. Host IPS capabilities are typically integrated into endpoint detection and
response platforms and next-generation antivirus products. They provide the last line of
defense against threats that evade network-level controls.")

;;; ===========================================================================
;;; Section 3: VPN Technologies
;;; ===========================================================================

(defnode *ipsec-vpn* vpn-type
  :name "IPsec VPN"
  :description "A virtual private network technology using the IPsec protocol suite to encrypt
and authenticate IP traffic between network endpoints. IPsec VPNs support both site-to-site
tunnels connecting entire networks and remote access tunnels for individual clients. They
operate at the network layer, are transparent to applications, and are the dominant
technology for enterprise site-to-site connectivity.")

(defnode *ssl-tls-vpn* vpn-type
  :name "SSL/TLS VPN"
  :description "A VPN technology that uses TLS encryption to provide secure remote access
through standard web browsers or lightweight clients without requiring dedicated VPN client
software. SSL VPNs typically operate at the application layer, providing portal-based access
to specific applications rather than full network connectivity. Their ease of deployment
and compatibility with NAT traversal made them popular for remote workforce access.")

(defnode *wireguard-vpn* vpn-type
  :name "WireGuard VPN"
  :description "A modern VPN protocol designed for simplicity, performance, and strong
cryptographic foundations using a minimal codebase of approximately 4,000 lines. WireGuard
uses Curve25519, ChaCha20-Poly1305, and BLAKE2s, establishing tunnels through a
cryptokey-routing table that maps public keys to allowed IP addresses. Its low overhead
and efficient handshake make it particularly suitable for mobile and embedded devices.")

(defnode *openvpn-technology* vpn-type
  :name "OpenVPN"
  :description "An open-source VPN solution using a custom security protocol based on SSL/TLS
for key exchange and encryption. OpenVPN supports both UDP and TCP transport modes, can
traverse firewalls and NAT devices, and provides extensive configuration flexibility. It
has been widely deployed for both site-to-site and remote access VPN scenarios across
platforms, though WireGuard is increasingly preferred for new deployments.")

;;; ===========================================================================
;;; Section 4: Network Attack Types
;;; ===========================================================================

(defnode *syn-flood-attack* denial-of-service-type
  :name "SYN Flood"
  :description "A denial-of-service attack that exploits the TCP three-way handshake by sending
a flood of SYN packets with spoofed source addresses, exhausting the target's connection
state table. The server allocates resources for each half-open connection and eventually
cannot accept legitimate connections. Defenses include SYN cookies, rate limiting, and
network-level DDoS mitigation services.")

(defnode *ddos-amplification-attack* denial-of-service-type
  :name "DDoS Amplification"
  :description "A distributed denial-of-service technique that exploits protocols with
asymmetric request-response sizes to amplify attack traffic, using spoofed source addresses
to direct responses at the victim. DNS, NTP, memcached, and SSDP amplification can achieve
amplification factors exceeding 50,000x. Volumetric DDoS attacks have exceeded 3 Tbps,
requiring upstream scrubbing centers and CDN-based mitigation.")

(defnode *application-layer-ddos* denial-of-service-type
  :name "Application-Layer DDoS"
  :description "A denial-of-service attack targeting the application layer with requests that
appear legitimate but are designed to exhaust server resources such as CPU, memory, or
database connections. HTTP flood attacks, Slowloris, and RUDY send carefully crafted
requests that require disproportionate processing effort. Application-layer DDoS is
harder to distinguish from legitimate traffic than volumetric attacks.")

(defnode *arp-spoofing-attack* interception-attack
  :name "ARP Spoofing"
  :description "A layer-2 attack that sends falsified ARP messages to associate the attacker's
MAC address with the IP address of a legitimate host, enabling interception of traffic on
the local network. ARP spoofing enables man-in-the-middle attacks, session hijacking, and
denial of service on switched Ethernet networks. Defenses include Dynamic ARP Inspection,
static ARP entries, and network segmentation through VLANs.")

(defnode *dns-spoofing-attack* interception-attack
  :name "DNS Spoofing"
  :description "An attack that corrupts DNS resolution by injecting forged DNS responses,
redirecting victims to attacker-controlled servers while the domain name appears legitimate.
DNS cache poisoning exploits weaknesses in DNS resolver implementations to insert malicious
records. The Kaminsky attack demonstrated the severity of DNS spoofing, accelerating
deployment of DNSSEC and DNS over HTTPS as countermeasures.")

(defnode *bgp-hijacking-attack* network-attack-type
  :name "BGP Hijacking"
  :description "An attack exploiting the Border Gateway Protocol's trust model to illegitimately
announce IP address prefixes, diverting internet traffic through attacker-controlled
networks for interception, manipulation, or black-holing. BGP hijacking has been used
for cryptocurrency theft, traffic surveillance, and censorship. Defenses include RPKI for
route origin validation and BGP monitoring services that detect suspicious announcements.")

(defnode *vlan-hopping-attack* network-attack-type
  :name "VLAN Hopping"
  :description "An attack that enables traffic from one VLAN to reach another VLAN without
passing through a router, bypassing network segmentation controls. VLAN hopping uses
switch spoofing to negotiate a trunk link or double-tagging to exploit native VLAN
handling in 802.1Q trunking. Defenses include disabling DTP, configuring explicit trunk
ports, and assigning unused ports to an unused VLAN.")

(defnode *ssl-stripping-attack* interception-attack
  :name "SSL Stripping"
  :description "A man-in-the-middle attack that downgrades HTTPS connections to unencrypted
HTTP by intercepting the initial HTTP request before the TLS upgrade occurs. The attacker
maintains a TLS connection with the server while communicating with the victim over
plaintext HTTP, transparently proxying all traffic. HTTP Strict Transport Security and
browser preload lists are the primary defenses against SSL stripping attacks.")

(defnode *packet-sniffing-attack* interception-attack
  :name "Packet Sniffing"
  :description "The capture and analysis of network packets traversing a network segment,
potentially exposing sensitive data transmitted in plaintext including credentials, session
tokens, and personal information. Packet sniffing is trivial on shared media, wireless
networks, and through ARP spoofing on switched networks. While a legitimate network
diagnostic tool, malicious sniffing motivates ubiquitous encryption and network
segmentation.")

;;; ===========================================================================
;;; Section 5: Network Security Concepts
;;; ===========================================================================

(defnode *network-segmentation* network-security-concept
  :name "Network Segmentation"
  :description "The practice of dividing a network into isolated segments or zones to limit
lateral movement, contain breaches, and enforce access policies between segments. Effective
segmentation uses firewalls, VLANs, and software-defined networking to create security
boundaries around critical assets. Microsegmentation extends this concept to individual
workloads, enforcing policies at the virtual machine or container level.")

(defnode *dmz-concept* network-security-concept
  :name "Demilitarized Zone"
  :description "A network architecture pattern that isolates internet-facing services in a
separate network segment between external and internal firewalls. The DMZ allows external
users to access public services such as web servers and email relays while preventing direct
access to the internal network. Compromise of a DMZ host does not directly expose the
internal network, providing defense-in-depth for internet-facing infrastructure.")

(defnode *network-access-control* network-security-concept
  :name "Network Access Control"
  :description "A security approach that enforces policy compliance on devices before granting
network access, verifying identity, security posture, and authorization. NAC solutions
authenticate endpoints using 802.1X, assess device health including patch level and
antivirus status, and quarantine non-compliant devices. NAC is essential for controlling
access in environments with BYOD devices and IoT endpoints.")

(defnode *dns-security* network-security-concept
  :name "DNS Security"
  :description "The collection of techniques for protecting DNS infrastructure and using DNS
as a security control point. DNSSEC provides authentication of DNS responses through
cryptographic signatures. DNS filtering and DNS sinkholing block access to known malicious
domains. DNS monitoring detects tunneling, DGA communication, and data exfiltration through
DNS queries, making DNS a critical layer in defense-in-depth architectures.")

(defnode *network-forensics-concept* network-security-concept
  :name "Network Forensics"
  :description "The capture, recording, and analysis of network traffic to detect intrusions,
investigate security incidents, and gather digital evidence. Network forensics tools perform
full packet capture, flow analysis, and session reconstruction to understand attacker
activity. NetFlow and IPFIX records provide metadata for large-scale traffic analysis
while full packet capture enables detailed content examination.")

(defnode *honeypot-concept* network-security-concept
  :name "Honeypot"
  :description "A deliberately vulnerable system deployed to attract and study attacker behavior,
detect unauthorized access, and divert attention from production systems. Honeypots range
from low-interaction emulations that simulate services to high-interaction systems running
real operating systems and applications. Honeynets extend the concept to entire networks
and provide valuable threat intelligence about attacker tools, techniques, and motivations.")

(defnode *sdn-security* network-security-concept
  :name "SDN Security"
  :description "Security considerations and capabilities introduced by Software-Defined
Networking's separation of the control and data planes. SDN enables dynamic, programmable
security policies, automated threat response, and centralized visibility across the entire
network. However, the centralized controller represents a high-value target, and
vulnerabilities in the OpenFlow protocol or controller software could compromise network-
wide security.")

(defnode *wireless-security* network-security-concept
  :name "Wireless Security"
  :description "The protection of wireless network communications through encryption,
authentication, and access control mechanisms. The evolution from WEP through WPA, WPA2,
and WPA3 addressed successive cryptographic weaknesses, with WPA3 introducing Simultaneous
Authentication of Equals for password-based authentication. Wireless security also
encompasses rogue access point detection, wireless intrusion prevention, and 802.1X
enterprise authentication.")
