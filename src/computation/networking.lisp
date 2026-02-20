;;;; networking.lisp — Network layers, protocols, devices, and addressing concepts

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; OSI Reference Model Layers
;;; ===========================================================================

(defnode *osi-physical-layer* osi-layer
  :name "OSI Physical Layer"
  :description "Layer 1 of the OSI model, responsible for the transmission and reception of raw
bitstreams over a physical medium such as copper wire, fiber optic cable, or radio waves.
The physical layer defines electrical signaling characteristics, data rates, modulation
schemes, and connector pin assignments. It operates without any awareness of frame
boundaries or higher-level data structures."
  :layer-number 1)

(defnode *osi-data-link-layer* osi-layer
  :name "OSI Data Link Layer"
  :description "Layer 2 of the OSI model, responsible for node-to-node data transfer across a
directly connected physical link. It frames raw bits from the physical layer into
structured data frames, provides MAC addressing for local delivery, and implements
error detection through mechanisms such as CRC checksums. The data link layer is
commonly subdivided into the Logical Link Control and Media Access Control sublayers."
  :layer-number 2)

(defnode *osi-network-layer* osi-layer
  :name "OSI Network Layer"
  :description "Layer 3 of the OSI model, responsible for logical addressing, routing, and
forwarding of packets across multiple interconnected networks. The network layer
determines the optimal path from source to destination using routing algorithms
and protocols such as OSPF and BGP. It abstracts the underlying physical topology
and enables end-to-end communication between hosts that are not directly connected."
  :layer-number 3)

(defnode *osi-transport-layer* osi-layer
  :name "OSI Transport Layer"
  :description "Layer 4 of the OSI model, responsible for end-to-end communication reliability,
flow control, and multiplexing between application processes. The transport layer
segments application data and provides either connection-oriented delivery with
guaranteed ordering and retransmission (as in TCP) or connectionless best-effort
delivery (as in UDP). It uses port numbers to demultiplex traffic to the
appropriate application endpoint."
  :layer-number 4)

(defnode *osi-session-layer* osi-layer
  :name "OSI Session Layer"
  :description "Layer 5 of the OSI model, responsible for establishing, managing, and terminating
sessions between communicating applications. The session layer provides mechanisms
for dialog control, including simplex, half-duplex, and full-duplex communication
modes, as well as synchronization checkpoints for recovering long transfers after
interruption. In practice, session management is often absorbed into application-layer
protocols rather than implemented as a distinct layer."
  :layer-number 5)

(defnode *osi-presentation-layer* osi-layer
  :name "OSI Presentation Layer"
  :description "Layer 6 of the OSI model, responsible for data translation, encryption, and
compression to ensure that information sent by the application layer of one system
is readable by the application layer of another. The presentation layer handles
format conversion between different character encodings, serialization formats, and
byte orderings. It also encompasses negotiation of transfer syntax using standards
such as ASN.1 and XDR."
  :layer-number 6)

(defnode *osi-application-layer* osi-layer
  :name "OSI Application Layer"
  :description "Layer 7 of the OSI model, serving as the interface between network services and
end-user applications. The application layer provides protocols and services that
directly support user activities such as file transfer, electronic mail, remote
login, and web browsing. It defines the semantics of communication, including data
format, authentication procedures, and error recovery at the application level."
  :layer-number 7)

;;; ===========================================================================
;;; TCP/IP Model Layers
;;; ===========================================================================

(defnode *tcpip-link-layer* tcpip-layer
  :name "TCP/IP Link Layer"
  :description "The lowest layer of the TCP/IP four-layer model, encompassing the physical
transmission of data and local network frame delivery. This layer corresponds
to the OSI physical and data link layers combined, handling hardware addressing,
media access control, and frame encapsulation. The TCP/IP model deliberately
leaves this layer loosely specified to accommodate diverse link technologies
including Ethernet, Wi-Fi, PPP, and ATM."
  :layer-number 1)

(defnode *tcpip-internet-layer* tcpip-layer
  :name "TCP/IP Internet Layer"
  :description "The second layer of the TCP/IP model, responsible for internetwork routing and
logical addressing using the Internet Protocol. This layer encapsulates transport
segments into IP datagrams, assigns source and destination IP addresses, and
forwards packets across heterogeneous networks through routers. It implements
fragmentation and reassembly when datagrams exceed the maximum transmission unit
of an intervening link."
  :layer-number 2)

(defnode *tcpip-transport-layer* tcpip-layer
  :name "TCP/IP Transport Layer"
  :description "The third layer of the TCP/IP model, providing host-to-host communication
services for applications through TCP and UDP. This layer implements port-based
demultiplexing so that multiple application processes on a single host can share
the network simultaneously. It optionally provides reliable, ordered byte-stream
delivery with congestion and flow control, or lightweight datagram service for
latency-sensitive applications."
  :layer-number 3)

(defnode *tcpip-application-layer* tcpip-layer
  :name "TCP/IP Application Layer"
  :description "The topmost layer of the TCP/IP model, combining the functionality of the OSI
session, presentation, and application layers into a single abstraction. This
layer encompasses all protocols that interact directly with user-facing software,
including HTTP for web traffic, SMTP for email, and DNS for name resolution. It
relies on the transport layer to provide either reliable or unreliable delivery
semantics as needed by each protocol."
  :layer-number 4)

;;; ===========================================================================
;;; Transport Protocols
;;; ===========================================================================

(defnode *tcp-protocol* transport-protocol
  :name "Transmission Control Protocol"
  :description "A connection-oriented transport protocol that provides reliable, ordered, and
error-checked delivery of a byte stream between applications. TCP establishes
connections through a three-way handshake and uses sequence numbers, acknowledgments,
and retransmission timers to guarantee data integrity. It employs flow control via
a sliding window mechanism and adaptive congestion control algorithms such as
slow start, congestion avoidance, and fast recovery."
  :port nil)

(defnode *udp-protocol* transport-protocol
  :name "User Datagram Protocol"
  :description "A connectionless transport protocol that provides a minimal, best-effort datagram
delivery service without reliability guarantees, ordering, or congestion control.
UDP adds only port-based multiplexing and an optional checksum to IP datagrams,
resulting in very low overhead and latency. It is widely used for real-time
applications such as video streaming, online gaming, and DNS queries where
retransmission delay would be more harmful than occasional packet loss."
  :port nil)

(defnode *sctp-protocol* transport-protocol
  :name "Stream Control Transmission Protocol"
  :description "A message-oriented transport protocol that combines the reliability of TCP with
support for multi-streaming and multi-homing. SCTP delivers messages in independent
streams within a single association, preventing head-of-line blocking across
unrelated data flows. Its multi-homing capability allows an endpoint to bind
multiple IP addresses, providing transparent failover when a network path becomes
unavailable."
  :port nil)

(defnode *quic-protocol* transport-protocol
  :name "QUIC Protocol"
  :description "A multiplexed transport protocol built on top of UDP, designed by Google and
standardized by the IETF to reduce connection establishment latency and eliminate
head-of-line blocking. QUIC integrates TLS 1.3 encryption directly into the
transport handshake, enabling zero-round-trip or one-round-trip connection setup.
It natively supports stream multiplexing with independent loss recovery per stream
and seamless connection migration across changing network addresses."
  :port nil)

(defnode *dccp-protocol* transport-protocol
  :name "Datagram Congestion Control Protocol"
  :description "A message-oriented transport protocol that adds congestion control to unreliable
datagram delivery without imposing the overhead of full reliability. DCCP provides
negotiable congestion control mechanisms, allowing applications to choose between
TCP-like and TCP-friendly rate control profiles. It is designed for applications
such as streaming media and telephony that require timely delivery and can tolerate
some data loss but must still respond to network congestion."
  :port nil)

;;; ===========================================================================
;;; Application Protocols
;;; ===========================================================================

(defnode *http-protocol* application-protocol
  :name "Hypertext Transfer Protocol"
  :description "A stateless request-response application protocol that forms the foundation of
data communication on the World Wide Web. HTTP defines methods such as GET, POST,
PUT, and DELETE for interacting with resources identified by URIs. The protocol has
evolved from HTTP/1.0 through HTTP/1.1 with persistent connections and pipelining,
to HTTP/2 with binary framing and multiplexing, and HTTP/3 using QUIC transport."
  :port 80)

(defnode *https-protocol* application-protocol
  :name "Hypertext Transfer Protocol Secure"
  :description "The secure variant of HTTP that encrypts all communication between client and server
using Transport Layer Security. HTTPS authenticates the server through X.509
certificates, ensures data integrity against tampering, and provides confidentiality
by encrypting the entire HTTP conversation including headers and body. It operates
on port 443 by default and is now considered mandatory for modern web applications."
  :port 443)

(defnode *dns-protocol* application-protocol
  :name "Domain Name System"
  :description "A hierarchical, distributed naming system that translates human-readable domain names
into IP addresses and other resource records. DNS operates as a globally distributed
database using a delegation model with authoritative name servers, recursive resolvers,
and extensive caching at multiple levels. It supports numerous record types including A,
AAAA, CNAME, MX, TXT, and SRV, and has been extended with DNSSEC for cryptographic
authentication of responses."
  :port 53)

(defnode *ssh-protocol* application-protocol
  :name "Secure Shell Protocol"
  :description "A cryptographic network protocol providing secure remote login, command execution,
and tunneling over untrusted networks. SSH uses public-key cryptography for server
authentication and supports both password and key-based client authentication. Beyond
interactive shell access, SSH enables secure file transfer through SCP and SFTP
subsystems, as well as port forwarding for tunneling arbitrary TCP connections through
the encrypted channel."
  :port 22)

(defnode *ftp-protocol* application-protocol
  :name "File Transfer Protocol"
  :description "A standard network protocol for transferring files between a client and server using
separate control and data connections. FTP uses port 21 for command exchange and
dynamically negotiated ports for data transfer, supporting both active and passive
connection modes to accommodate different firewall configurations. Originally designed
without encryption, FTP has been extended with TLS support through FTPS, though it
is increasingly superseded by SFTP and HTTP-based transfer mechanisms."
  :port 21)

(defnode *smtp-protocol* application-protocol
  :name "Simple Mail Transfer Protocol"
  :description "The standard protocol for transmitting electronic mail between mail servers across
the Internet. SMTP uses a store-and-forward model where messages are relayed through
intermediate mail transfer agents until reaching the recipient's server. The protocol
defines envelope addressing, message submission, and relay procedures, and has been
extended with ESMTP features including STARTTLS for encryption, authentication
mechanisms, and 8-bit MIME content support."
  :port 25)

(defnode *imap-protocol* application-protocol
  :name "Internet Message Access Protocol"
  :description "A mail retrieval protocol that allows clients to access and manage email messages
stored on a remote mail server. Unlike POP3, IMAP maintains messages on the server
by default, supporting folder hierarchies, server-side search, selective downloading,
and simultaneous access from multiple clients. IMAP's stateful connection model
enables fine-grained message management including flagging, partial fetch, and
shared mailbox access."
  :port 143)

(defnode *pop3-protocol* application-protocol
  :name "Post Office Protocol version 3"
  :description "A simple mail retrieval protocol designed to download messages from a remote server
to a local client. POP3 follows a download-and-delete model by default, transferring
complete messages to the client and removing them from the server, though a keep-on-server
option exists. Its simplicity and minimal server-side storage requirements make it suitable
for single-device email access, but it lacks IMAP's capabilities for multi-device
synchronization and server-side management."
  :port 110)

(defnode *snmp-protocol* application-protocol
  :name "Simple Network Management Protocol"
  :description "An application-layer protocol for collecting, organizing, and modifying management
information from network devices. SNMP uses a manager-agent architecture where
management stations poll agents or receive asynchronous trap notifications from
devices exposing Management Information Bases (MIBs). The protocol has evolved
through versions 1, 2c, and 3, with SNMPv3 adding authentication, encryption,
and access control to address the security weaknesses of earlier versions."
  :port 161)

(defnode *dhcp-protocol* application-protocol
  :name "Dynamic Host Configuration Protocol"
  :description "A network management protocol that automatically assigns IP addresses and other
configuration parameters to devices joining a network. DHCP operates through a
four-step DORA process: Discover, Offer, Request, and Acknowledge, using broadcast
messages to enable communication before the client has an assigned address. It
manages address pools with configurable lease durations and can distribute additional
parameters including subnet mask, default gateway, and DNS server addresses."
  :port 67)

(defnode *telnet-protocol* application-protocol
  :name "Telnet Protocol"
  :description "One of the earliest application protocols, providing bidirectional interactive text
communication over a virtual terminal connection. Telnet transmits all data including
credentials in plaintext, making it inherently insecure for use over untrusted networks.
While largely replaced by SSH for remote administration, Telnet remains used in legacy
systems, embedded device management, and as a debugging tool for testing text-based
network services."
  :port 23)

(defnode *ldap-protocol* application-protocol
  :name "Lightweight Directory Access Protocol"
  :description "An application protocol for accessing and managing distributed directory information
services organized in a hierarchical tree structure. LDAP uses a distinguished name
(DN) based naming model with entries composed of attribute-value pairs conforming to
a schema defined by object classes. It is the standard protocol for querying enterprise
directory services such as Microsoft Active Directory and OpenLDAP, supporting
authentication, search filters, and modification operations."
  :port 389)

(defnode *ntp-protocol* application-protocol
  :name "Network Time Protocol"
  :description "A networking protocol for clock synchronization between computer systems using a
hierarchical system of stratum levels, where stratum 0 represents reference clocks
such as GPS receivers and atomic clocks. NTP uses sophisticated algorithms to
compensate for variable network latency, achieving sub-millisecond accuracy on local
networks and low-millisecond accuracy across the Internet. The protocol employs
intersection, clustering, and combining algorithms to select the best time sources
and mitigate the effects of asymmetric network paths."
  :port 123)

(defnode *sip-protocol* application-protocol
  :name "Session Initiation Protocol"
  :description "A signaling protocol for initiating, maintaining, modifying, and terminating
real-time multimedia sessions including voice and video calls over IP networks.
SIP uses a text-based request-response model similar to HTTP, with methods such
as INVITE, ACK, BYE, and REGISTER for session management. It works in conjunction
with the Session Description Protocol (SDP) for media negotiation and Real-time
Transport Protocol (RTP) for actual media delivery."
  :port 5060)

(defnode *rdp-protocol* application-protocol
  :name "Remote Desktop Protocol"
  :description "A proprietary protocol developed by Microsoft for providing graphical remote access
to another computer over a network connection. RDP transmits display output from
the remote server to the client and relays keyboard and mouse input back, supporting
features including clipboard sharing, audio redirection, printer mapping, and multi-
monitor displays. The protocol uses TLS encryption and Network Level Authentication
to secure connections against eavesdropping and unauthorized access."
  :port 3389)

(defnode *tls-protocol* application-protocol
  :name "Transport Layer Security"
  :description "A cryptographic protocol that provides end-to-end communication security over
computer networks, securing higher-layer protocols such as HTTP, SMTP, and IMAP.
TLS uses a handshake protocol to negotiate cipher suites, authenticate endpoints
through X.509 certificates, and establish shared session keys using asymmetric
cryptography. Version 1.3 significantly streamlined the handshake to a single
round trip, removed legacy algorithms, and mandated forward secrecy through
ephemeral Diffie-Hellman key exchange."
  :port 443)

;;; ===========================================================================
;;; Routing Protocols
;;; ===========================================================================

(defnode *ospf-protocol* routing-protocol
  :name "Open Shortest Path First"
  :description "A link-state interior gateway protocol that uses Dijkstra's shortest path first
algorithm to compute optimal routes within an autonomous system. OSPF routers
exchange link-state advertisements to build a synchronized topological database,
enabling rapid convergence after network changes. The protocol supports hierarchical
routing through area partitioning, equal-cost multi-path load balancing, and
authentication of routing updates."
  :port nil)

(defnode *bgp-protocol* routing-protocol
  :name "Border Gateway Protocol"
  :description "The exterior gateway protocol that maintains routing tables between autonomous
systems and forms the backbone routing mechanism of the global Internet. BGP is a
path-vector protocol that exchanges full AS path information, enabling complex
policy-based routing decisions based on attributes such as AS path length, local
preference, multi-exit discriminator, and community tags. It establishes persistent
TCP sessions between peers and uses incremental updates to propagate routing changes."
  :port 179)

(defnode *rip-protocol* routing-protocol
  :name "Routing Information Protocol"
  :description "One of the oldest distance-vector routing protocols, using hop count as its sole
metric for determining the best route to a destination network. RIP limits the
maximum hop count to 15, making any destination 16 or more hops away unreachable
and effectively restricting its use to small networks. The protocol broadcasts
its entire routing table to neighbors every 30 seconds and employs split horizon,
route poisoning, and hold-down timers to mitigate counting-to-infinity problems."
  :port nil)

(defnode *eigrp-protocol* routing-protocol
  :name "Enhanced Interior Gateway Routing Protocol"
  :description "A Cisco-developed advanced distance-vector routing protocol that combines aspects
of both distance-vector and link-state approaches using the Diffusing Update
Algorithm for loop-free route computation. EIGRP maintains a topology table of
all routes learned from neighbors, storing feasible successors for instant failover
without recomputation. It uses a composite metric based on bandwidth, delay,
reliability, and load, and supports unequal-cost load balancing across multiple paths."
  :port nil)

(defnode *is-is-protocol* routing-protocol
  :name "Intermediate System to Intermediate System"
  :description "A link-state interior gateway protocol originally designed for the OSI network
layer (CLNP) and later extended to support IP routing as Integrated IS-IS. Like
OSPF, it uses a shortest path first algorithm and builds a link-state database,
but operates directly over Layer 2 rather than IP, giving it protocol-family
independence. IS-IS is widely deployed in large service provider networks due to
its scalability, extensibility through type-length-value (TLV) encoding, and
efficient two-level hierarchical routing."
  :port nil)

;;; ===========================================================================
;;; Network Devices
;;; ===========================================================================

(defnode *router-device* network-device
  :name "Router"
  :description "A network device that forwards data packets between different networks by examining
destination IP addresses and consulting its routing table to determine the optimal
next hop. Routers operate at Layer 3 of the OSI model and maintain routing information
through static configuration or dynamic routing protocols. They segment broadcast
domains, perform network address translation, implement access control lists for
traffic filtering, and interconnect heterogeneous network technologies.")

(defnode *switch-device* network-device
  :name "Network Switch"
  :description "A Layer 2 network device that forwards Ethernet frames based on MAC addresses stored
in a content-addressable memory (CAM) table. Switches learn MAC addresses dynamically
by inspecting source addresses of incoming frames, creating dedicated collision-free
communication paths between ports. Layer 3 switches additionally incorporate routing
functionality, enabling inter-VLAN routing and wire-speed IP forwarding without
requiring a separate router.")

(defnode *hub-device* network-device
  :name "Network Hub"
  :description "A basic Layer 1 network device that broadcasts incoming electrical signals to all
connected ports regardless of the intended destination. Hubs operate as simple
multiport repeaters, amplifying and retransmitting signals without any frame
inspection or MAC address learning. All devices connected to a hub share a single
collision domain, which severely limits effective bandwidth and makes hubs obsolete
in favor of switches for virtually all modern network deployments.")

(defnode *access-point-device* network-device
  :name "Wireless Access Point"
  :description "A network device that allows wireless client devices to connect to a wired network
using IEEE 802.11 Wi-Fi standards. An access point bridges the wireless and wired
segments by translating between 802.11 frames and Ethernet frames, managing client
associations and authentication. Modern enterprise access points support multiple
radios, band steering, roaming assistance, and centralized controller-based
management for large-scale deployments.")

(defnode *load-balancer-device* network-device
  :name "Load Balancer"
  :description "A network device or appliance that distributes incoming network traffic across
multiple backend servers to optimize resource utilization, maximize throughput,
and ensure high availability. Load balancers operate at Layer 4 using transport-level
information or at Layer 7 with application-aware content switching, enabling
sophisticated routing decisions based on URL paths, headers, or cookies. They
perform health checks to detect failed servers and automatically redirect traffic
to healthy instances.")

(defnode *proxy-server-device* network-device
  :name "Proxy Server"
  :description "An intermediary network device that sits between clients and servers, forwarding
requests and responses on behalf of either party. Forward proxies act on behalf of
clients to provide anonymity, caching, and content filtering, while reverse proxies
front backend servers to provide load balancing, SSL termination, and DDoS mitigation.
Proxy servers can inspect and modify traffic at the application layer, enabling URL
filtering, data loss prevention, and protocol-specific security enforcement.")

(defnode *modem-device* network-device
  :name "Modem"
  :description "A device that modulates digital data onto an analog carrier signal for transmission
over a communication medium and demodulates received analog signals back into digital
form. Modems bridge the gap between digital networking equipment and analog transmission
systems such as telephone lines, cable television infrastructure, or fiber optic
plant. Modern broadband modems (DSL, DOCSIS, PON) use advanced modulation schemes
to achieve high data rates over legacy analog infrastructure.")

(defnode *gateway-device* network-device
  :name "Network Gateway"
  :description "A network device that serves as an entry and exit point between two networks,
often performing protocol translation when the networks use different communication
architectures. Gateways operate at any layer of the OSI model and can convert
between disparate protocols such as SIP-to-PSTN for voice calls or HTTP-to-MQTT
for IoT communication. In common usage, the term also refers to a default router
that provides the path from a local network to external networks including the Internet.")

;;; ===========================================================================
;;; Addressing Concepts
;;; ===========================================================================

(defnode *ipv4-addressing* addressing-concept
  :name "IPv4 Addressing"
  :description "The 32-bit addressing scheme used by Internet Protocol version 4, representing
addresses in dotted-decimal notation as four octets separated by periods. IPv4
provides approximately 4.3 billion unique addresses, a space that has been exhausted
globally, necessitating widespread use of NAT and the transition to IPv6. The address
space is divided into classful legacy ranges (A, B, C, D, E) and modern CIDR
allocations managed by regional Internet registries.")

(defnode *ipv6-addressing* addressing-concept
  :name "IPv6 Addressing"
  :description "The 128-bit addressing scheme used by Internet Protocol version 6, providing an
astronomically large address space of approximately 3.4 x 10^38 unique addresses.
IPv6 addresses are written as eight groups of four hexadecimal digits separated by
colons, with rules for zero compression and abbreviation. The protocol incorporates
stateless address autoconfiguration (SLAAC), mandates IPsec support, and eliminates
the need for NAT by providing globally routable addresses to every device.")

(defnode *mac-addressing* addressing-concept
  :name "MAC Addressing"
  :description "The hardware-level addressing scheme using 48-bit Media Access Control addresses
burned into network interface controllers at manufacture. MAC addresses are expressed
as six pairs of hexadecimal digits and provide unique identification within a local
network segment for Layer 2 frame delivery. The first three octets form the
organizationally unique identifier (OUI) assigned to the manufacturer, while the
remaining three octets are assigned by the vendor to each device.")

(defnode *subnet-concept* addressing-concept
  :name "Subnetting"
  :description "The practice of dividing a larger IP network into smaller, logically distinct
subnetworks by borrowing bits from the host portion of an IP address to create
additional network identifiers. Subnetting reduces broadcast domain size, improves
network performance, and enables hierarchical address management and security
segmentation. A subnet mask or prefix length specifies the boundary between the
network and host portions of an address.")

(defnode *cidr-notation* addressing-concept
  :name "Classless Inter-Domain Routing"
  :description "An IP addressing scheme that replaces the original classful network architecture
with a flexible, prefix-length-based system for allocating addresses and routing
traffic. CIDR notation appends a slash and prefix length to an IP address (e.g.,
192.168.1.0/24), enabling variable-length subnet masks and efficient aggregation
of routing table entries through supernetting. Its adoption dramatically slowed
the exhaustion of IPv4 address space and reduced the growth of global routing tables.")

(defnode *nat-concept* addressing-concept
  :name "Network Address Translation"
  :description "A method of remapping IP addresses in packet headers as they traverse a router or
firewall, enabling multiple devices on a private network to share a single public
IP address. NAT operates through static mappings, dynamic pool-based allocation,
or port address translation (PAT) which multiplexes connections using unique
source port numbers. While essential for IPv4 address conservation, NAT breaks
end-to-end connectivity and complicates protocols that embed IP addresses in their
payloads.")

(defnode *arp-protocol-concept* addressing-concept
  :name "Address Resolution Protocol"
  :description "A Layer 2 protocol that maps known IP addresses to unknown MAC addresses within a
local network segment by broadcasting ARP request frames. When a host needs to send
an IP packet to a local destination, ARP resolves the corresponding hardware address
and caches the mapping in an ARP table for subsequent use. ARP is susceptible to
spoofing attacks where a malicious host sends falsified ARP replies to poison the
caches of other hosts, enabling man-in-the-middle interception.")

(defnode *vlan-concept* addressing-concept
  :name "Virtual LAN"
  :description "A logical partitioning of a physical network switch into multiple isolated broadcast
domains, enabling network segmentation without requiring separate physical infrastructure.
VLANs are identified by 12-bit VLAN IDs carried in IEEE 802.1Q tags inserted into
Ethernet frames as they traverse trunk links between switches. They provide security
isolation, traffic management, and organizational flexibility by grouping ports
across multiple switches into logical networks independent of physical location.")

(defnode *dns-resolution-concept* addressing-concept
  :name "DNS Resolution"
  :description "The process by which a domain name is translated into its corresponding IP address
through a series of queries to the hierarchical Domain Name System. A recursive
resolver accepts queries from clients and iteratively contacts root, top-level
domain, and authoritative name servers to resolve the name, caching responses
according to their time-to-live values. The resolution process supports both
forward lookups (name to address) and reverse lookups (address to name via PTR
records in the in-addr.arpa and ip6.arpa zones).")

(defnode *port-numbering-concept* addressing-concept
  :name "Port Numbering"
  :description "The transport-layer addressing mechanism that uses 16-bit unsigned integers (0-65535)
to identify specific application endpoints on a host, enabling multiple network
services to operate simultaneously on a single IP address. Port numbers are divided
into well-known ports (0-1023) assigned by IANA to standard services, registered
ports (1024-49151) used by applications, and dynamic or ephemeral ports (49152-65535)
assigned temporarily for client-side connections. The combination of IP address
and port number forms a socket address that uniquely identifies a communication
endpoint.")

;;; ===========================================================================
;;; Network Standards and Concepts
;;; ===========================================================================

(defnode *ethernet-standard* network-protocol
  :name "Ethernet"
  :description "The dominant wired local area network technology, standardized as IEEE 802.3,
that defines frame formats, MAC addressing, and media access control for data
transmission over copper and fiber media. Ethernet has evolved from 10 Mbps shared
coaxial cable using CSMA/CD to modern switched full-duplex implementations
supporting 10, 25, 40, 100, and 400 Gigabit speeds. Its ubiquity, low cost,
and backward compatibility have made it the universal foundation for enterprise,
data center, and carrier networking infrastructure."
  :port nil)

(defnode *wifi-standard* network-protocol
  :name "Wi-Fi"
  :description "A family of wireless local area network protocols based on the IEEE 802.11 standards,
enabling devices to communicate without physical cable connections using radio
frequencies in the 2.4 GHz, 5 GHz, and 6 GHz bands. Wi-Fi has progressed through
generations from 802.11b at 11 Mbps to Wi-Fi 7 (802.11be) supporting multi-gigabit
throughput using OFDMA, MU-MIMO, and multi-link operation. The technology uses
carrier-sense multiple access with collision avoidance (CSMA/CA) and WPA3
encryption for secure wireless access."
  :port nil)

(defnode *tcp-handshake* addressing-concept
  :name "TCP Three-Way Handshake"
  :description "The connection establishment procedure in TCP consisting of a synchronized exchange
of SYN and ACK segments between client and server. The client initiates with a SYN
segment containing an initial sequence number, the server responds with a SYN-ACK
acknowledging the client's sequence number and providing its own, and the client
completes the handshake with an ACK. This three-step process establishes bidirectional
communication parameters and protects against stale duplicate connections through
sequence number validation.")

(defnode *sliding-window* addressing-concept
  :name "Sliding Window Protocol"
  :description "A flow control mechanism in TCP that allows a sender to transmit multiple segments
before requiring an acknowledgment, with the number of outstanding unacknowledged
bytes limited by the receiver's advertised window size. The window slides forward
as acknowledgments arrive, enabling continuous data flow and efficient utilization
of available bandwidth. The receiver dynamically adjusts the window size to prevent
buffer overflow, while the sender further constrains transmission rate through the
congestion window to avoid overwhelming the network.")

(defnode *congestion-control* addressing-concept
  :name "Congestion Control"
  :description "A set of mechanisms that regulate the rate at which a sender injects data into the
network to prevent collapse from excessive traffic load. TCP implements congestion
control through algorithms such as slow start, congestion avoidance, fast retransmit,
and fast recovery, adapting the congestion window in response to packet loss and
delay signals. Modern variants including CUBIC, BBR, and DCTCP use different
strategies for estimating available bandwidth and responding to congestion, balancing
throughput efficiency against fairness and latency.")

(defnode *socket-concept* addressing-concept
  :name "Network Socket"
  :description "An endpoint for bidirectional inter-process communication across a computer network,
identified by the combination of an IP address, port number, and transport protocol.
The Berkeley sockets API provides the standard programming interface for creating,
binding, listening, accepting, connecting, and exchanging data through sockets.
Sockets abstract the underlying network protocols, enabling applications to communicate
using stream (SOCK_STREAM), datagram (SOCK_DGRAM), or raw (SOCK_RAW) semantics.")

(defnode *packet-switching* addressing-concept
  :name "Packet Switching"
  :description "A communication method in which data is broken into discrete packets that are
independently routed through the network, potentially taking different paths to
reach the same destination. Each packet carries addressing information sufficient
for intermediate routers to forward it toward its destination without requiring a
dedicated end-to-end circuit. Packet switching enables statistical multiplexing
of network resources, providing more efficient bandwidth utilization than circuit
switching at the cost of variable latency and the need for reassembly at the receiver.")

(defnode *circuit-switching* addressing-concept
  :name "Circuit Switching"
  :description "A communication method that establishes a dedicated, fixed-bandwidth path between
two endpoints for the entire duration of a session before any data transfer begins.
The traditional telephone network (PSTN) is the canonical example, where a physical
or virtual circuit is reserved through a sequence of switches from caller to callee.
Circuit switching guarantees consistent bandwidth and latency but wastes capacity
during idle periods, making it less efficient than packet switching for bursty
data traffic.")

(defnode *multiplexing-concept* addressing-concept
  :name "Multiplexing"
  :description "A technique for combining multiple communication signals onto a single shared
transmission medium or channel to maximize utilization of available bandwidth.
Major multiplexing approaches include time-division multiplexing (TDM) which
allocates fixed time slots, frequency-division multiplexing (FDM) which assigns
separate frequency bands, wavelength-division multiplexing (WDM) used in fiber
optics, and statistical multiplexing which dynamically allocates resources based
on demand. The choice of multiplexing scheme fundamentally affects the capacity,
latency, and fairness characteristics of a communication system.")

(defnode *qos-concept* addressing-concept
  :name "Quality of Service"
  :description "A set of technologies and mechanisms for managing network traffic to meet the
performance requirements of different applications, including bandwidth guarantees,
latency bounds, jitter control, and packet loss limits. QoS implementations use
traffic classification, marking with DSCP or 802.1p values, queuing disciplines
such as weighted fair queuing, and policing or shaping mechanisms to prioritize
latency-sensitive traffic over best-effort flows. End-to-end QoS requires
coordinated policy enforcement across all network devices in the traffic path.")

(defnode *sdn-concept* addressing-concept
  :name "Software-Defined Networking"
  :description "A network architecture that decouples the control plane from the data plane,
centralizing network intelligence in software-based controllers that program
forwarding behavior in switches and routers via standardized interfaces such as
OpenFlow. SDN enables dynamic, programmatic network configuration and management,
allowing operators to treat the network as a programmable platform rather than a
collection of independent devices. This separation facilitates network automation,
rapid service deployment, and holistic traffic engineering across the entire
network fabric.")

(defnode *mpls-concept* addressing-concept
  :name "Multiprotocol Label Switching"
  :description "A forwarding mechanism that directs data through a network using short path labels
rather than long network addresses, avoiding complex routing table lookups at
each hop. MPLS inserts a 32-bit label header between the Layer 2 and Layer 3
headers, enabling label-switched routers to forward packets along pre-established
label-switched paths with deterministic behavior. It provides the foundation for
traffic engineering, virtual private networks (L2VPN and L3VPN), and fast reroute
capabilities in service provider networks.")

(defnode *bgp-peering-concept* addressing-concept
  :name "BGP Peering"
  :description "The establishment of a TCP-based session between two BGP routers for the purpose
of exchanging routing information about reachable IP prefixes and their associated
path attributes. Peering relationships are classified as internal BGP (iBGP) between
routers within the same autonomous system or external BGP (eBGP) between routers
in different autonomous systems. Peering policies defined through route filters,
prefix lists, and community-based rules determine which routes are advertised,
accepted, or preferred, forming the policy framework that governs Internet routing.")

(defnode *anycast-concept* addressing-concept
  :name "Anycast"
  :description "A network addressing and routing methodology in which a single IP address is
assigned to multiple hosts, with traffic routed to the topologically nearest
instance based on routing protocol metrics. Anycast leverages BGP to advertise
the same IP prefix from multiple locations, enabling automatic failover and
geographic load distribution. It is extensively used for DNS root servers, content
delivery networks, and DDoS mitigation services, where directing users to the
closest available server minimizes latency and improves resilience.")

(defnode *multicast-concept* addressing-concept
  :name "Multicast"
  :description "A one-to-many communication method where a single data stream is delivered
simultaneously to a group of interested receivers without requiring the sender
to transmit individual copies to each recipient. IP multicast uses Class D
addresses (224.0.0.0/4 in IPv4) and relies on group management protocols such
as IGMP for hosts to join and leave multicast groups, while multicast routing
protocols like PIM build distribution trees through the network. Multicast
significantly reduces bandwidth consumption for applications such as live video
streaming, software updates, and financial data feeds.")
