;;;; classes.lisp — CLOS class hierarchy for the computation domain
;;;;
;;;; The class hierarchy encodes the primary taxonomic (is-a) relationships.
;;;; Additional cross-cutting relationships are captured as edges in
;;;; relationships.lisp.

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; ARCHITECTURE — CPU, memory, storage, buses, GPUs
;;; ===========================================================================

(defclass cpu-architecture (ontology-node)
  ((bit-width
    :initarg :bit-width
    :accessor arch-bit-width
    :initform nil
    :documentation "Word size in bits, e.g. 32 or 64.")
   (vendor
    :initarg :vendor
    :accessor arch-vendor
    :initform nil
    :documentation "Primary vendor or designer, e.g. \"Intel\", \"ARM\"."))
  (:documentation "A processor architecture or instruction set family."))

(defclass cisc-architecture (cpu-architecture) ()
  (:documentation "Complex Instruction Set Computer — variable-length instructions, rich addressing modes."))

(defclass risc-architecture (cpu-architecture) ()
  (:documentation "Reduced Instruction Set Computer — fixed-length instructions, load-store design."))

(defclass vliw-architecture (cpu-architecture) ()
  (:documentation "Very Long Instruction Word — compiler-scheduled parallel execution units."))

(defclass memory-type (ontology-node) ()
  (:documentation "A type of computer memory (volatile or non-volatile)."))

(defclass storage-type (ontology-node) ()
  (:documentation "A persistent storage technology (HDD, SSD, tape, etc.)."))

(defclass bus-type (ontology-node) ()
  (:documentation "A data bus or interconnect standard."))

(defclass gpu-architecture (ontology-node) ()
  (:documentation "A graphics processing unit architecture or compute model."))

(defclass instruction-set (ontology-node) ()
  (:documentation "A specific instruction set architecture (ISA)."))

;;; ===========================================================================
;;; OPERATING SYSTEMS — kernels, processes, scheduling, file systems
;;; ===========================================================================

(defclass kernel-type (ontology-node) ()
  (:documentation "A category of operating system kernel design."))

(defclass monolithic-kernel (kernel-type) ()
  (:documentation "Kernel with all OS services running in kernel space."))

(defclass microkernel (kernel-type) ()
  (:documentation "Minimal kernel providing only IPC, scheduling, and memory management."))

(defclass hybrid-kernel (kernel-type) ()
  (:documentation "Kernel combining monolithic performance with microkernel modularity."))

(defclass process-concept (ontology-node) ()
  (:documentation "A concept related to operating system processes."))

(defclass thread-concept (ontology-node) ()
  (:documentation "A concept related to threads and concurrency within a process."))

(defclass scheduling-algorithm (ontology-node) ()
  (:documentation "A CPU scheduling algorithm or strategy."))

(defclass memory-management-concept (ontology-node) ()
  (:documentation "A concept in operating system memory management."))

(defclass file-system-type (ontology-node) ()
  (:documentation "A file system format or design."))

(defclass ipc-mechanism (ontology-node) ()
  (:documentation "An inter-process communication mechanism."))

;;; ===========================================================================
;;; NETWORKING — OSI layers, protocols, devices
;;; ===========================================================================

(defclass network-layer (ontology-node)
  ((layer-number
    :initarg :layer-number
    :accessor osi-layer-number
    :initform nil
    :documentation "Numeric layer in the OSI or TCP/IP model."))
  (:documentation "A layer in a network reference model (OSI or TCP/IP)."))

(defclass osi-layer (network-layer) ()
  (:documentation "A layer in the seven-layer OSI reference model."))

(defclass tcpip-layer (network-layer) ()
  (:documentation "A layer in the four-layer TCP/IP model."))

(defclass network-protocol (ontology-node)
  ((port-number
    :initarg :port
    :accessor protocol-port
    :initform nil
    :documentation "Well-known port number, or NIL if not applicable."))
  (:documentation "A network communication protocol."))

(defclass transport-protocol (network-protocol) ()
  (:documentation "A transport-layer protocol (TCP, UDP, SCTP, etc.)."))

(defclass application-protocol (network-protocol) ()
  (:documentation "An application-layer protocol (HTTP, DNS, SSH, etc.)."))

(defclass routing-protocol (network-protocol) ()
  (:documentation "A routing protocol (OSPF, BGP, RIP, etc.)."))

(defclass network-device (ontology-node) ()
  (:documentation "A network infrastructure device (router, switch, etc.)."))

(defclass addressing-concept (ontology-node) ()
  (:documentation "A concept related to network addressing (IP, MAC, subnetting)."))

;;; ===========================================================================
;;; PROGRAMMING — paradigms, languages, data structures, algorithms
;;; ===========================================================================

(defclass programming-paradigm (ontology-node) ()
  (:documentation "A programming paradigm or methodology."))

(defclass programming-language (ontology-node)
  ((paradigm
    :initarg :paradigm
    :accessor lang-paradigm
    :initform nil
    :documentation "Primary paradigm keyword, e.g. :imperative, :functional.")
   (year-created
    :initarg :year
    :accessor lang-year
    :initform nil
    :documentation "Year the language was first released."))
  (:documentation "A programming language."))

(defclass compiled-language (programming-language) ()
  (:documentation "A language compiled ahead-of-time to machine code."))

(defclass interpreted-language (programming-language) ()
  (:documentation "A language executed by an interpreter at runtime."))

(defclass jit-compiled-language (programming-language) ()
  (:documentation "A language using just-in-time compilation."))

(defclass data-structure (ontology-node) ()
  (:documentation "A data structure for organizing and storing data."))

(defclass algorithm-class (ontology-node) ()
  (:documentation "A class or category of algorithm."))

(defclass compiler-concept (ontology-node) ()
  (:documentation "A concept in compiler design and implementation."))

(defclass type-system-concept (ontology-node) ()
  (:documentation "A concept related to type systems and type theory."))

;;; ===========================================================================
;;; DATABASES — models, concepts, normalization, indexing
;;; ===========================================================================

(defclass database-model (ontology-node) ()
  (:documentation "A database model or paradigm."))

(defclass relational-database (database-model) ()
  (:documentation "A database based on the relational model with tables, rows, and SQL."))

(defclass nosql-database (database-model) ()
  (:documentation "A non-relational database optimized for specific data models."))

(defclass document-database (nosql-database) ()
  (:documentation "A NoSQL database storing data as semi-structured documents (JSON, BSON)."))

(defclass key-value-store (nosql-database) ()
  (:documentation "A NoSQL database mapping keys to values with minimal structure."))

(defclass column-family-store (nosql-database) ()
  (:documentation "A NoSQL database organizing data by column families for wide-row storage."))

(defclass graph-database (nosql-database) ()
  (:documentation "A NoSQL database using graph structures with nodes, edges, and properties."))

(defclass database-concept (ontology-node) ()
  (:documentation "A general concept in database theory and practice."))

(defclass normalization-form (ontology-node) ()
  (:documentation "A normal form in relational database normalization."))

(defclass index-type (ontology-node) ()
  (:documentation "A type of database index structure."))

;;; ===========================================================================
;;; DISTRIBUTED SYSTEMS — consensus, replication, microservices, cloud
;;; ===========================================================================

(defclass distributed-concept (ontology-node) ()
  (:documentation "A concept in distributed systems theory and practice."))

(defclass consensus-algorithm (ontology-node) ()
  (:documentation "A distributed consensus algorithm."))

(defclass replication-strategy (ontology-node) ()
  (:documentation "A data replication strategy in distributed systems."))

(defclass service-architecture (ontology-node) ()
  (:documentation "A service-oriented architecture pattern."))

(defclass microservice-pattern (service-architecture) ()
  (:documentation "A design pattern specific to microservice architectures."))

(defclass serverless-concept (service-architecture) ()
  (:documentation "A concept in serverless / Function-as-a-Service computing."))

(defclass cloud-service-model (ontology-node) ()
  (:documentation "A cloud computing service model (IaaS, PaaS, SaaS)."))

;;; ===========================================================================
;;; CRYPTOGRAPHY — ciphers, hashing, PKI, protocols
;;; ===========================================================================

(defclass cryptographic-primitive (ontology-node)
  ((key-length
    :initarg :key-length
    :accessor cipher-key-length
    :initform nil
    :documentation "Key length in bits, or NIL if variable/not applicable."))
  (:documentation "A fundamental cryptographic building block."))

(defclass symmetric-cipher (cryptographic-primitive) ()
  (:documentation "A cipher using the same key for encryption and decryption."))

(defclass block-cipher (symmetric-cipher) ()
  (:documentation "A symmetric cipher operating on fixed-size blocks of data."))

(defclass stream-cipher (symmetric-cipher) ()
  (:documentation "A symmetric cipher encrypting data one bit or byte at a time."))

(defclass asymmetric-cipher (cryptographic-primitive) ()
  (:documentation "A cipher using a public-private key pair."))

(defclass cryptographic-hash (cryptographic-primitive) ()
  (:documentation "A one-way hash function producing a fixed-size digest."))

(defclass message-authentication (cryptographic-primitive) ()
  (:documentation "A message authentication code (MAC) algorithm."))

(defclass key-exchange-protocol (ontology-node) ()
  (:documentation "A protocol for securely exchanging cryptographic keys."))

(defclass public-key-infrastructure (ontology-node) ()
  (:documentation "A component or concept in public key infrastructure (PKI)."))

(defclass digital-signature-scheme (ontology-node) ()
  (:documentation "A digital signature algorithm or scheme."))

(defclass cryptographic-protocol (ontology-node) ()
  (:documentation "A protocol that uses cryptographic primitives for security."))

;;; ===========================================================================
;;; SOFTWARE ENGINEERING — patterns, testing, SDLC, DevOps
;;; ===========================================================================

(defclass design-pattern (ontology-node) ()
  (:documentation "A reusable software design pattern."))

(defclass creational-pattern (design-pattern) ()
  (:documentation "A design pattern for object creation mechanisms."))

(defclass structural-pattern (design-pattern) ()
  (:documentation "A design pattern for composing classes and objects."))

(defclass behavioral-pattern (design-pattern) ()
  (:documentation "A design pattern for communication between objects."))

(defclass sdlc-phase (ontology-node)
  ((phase-order
    :initarg :order
    :accessor sdlc-phase-order
    :initform nil
    :documentation "Numeric order in the software development lifecycle."))
  (:documentation "A phase of the software development lifecycle."))

(defclass testing-type (ontology-node) ()
  (:documentation "A type or level of software testing."))

(defclass devops-practice (ontology-node) ()
  (:documentation "A practice or tool category in DevOps."))

(defclass version-control-concept (ontology-node) ()
  (:documentation "A concept in version control systems."))

;;; ===========================================================================
;;; THREATS — actors, malware, attack vectors, kill chain
;;; ===========================================================================

(defclass threat-actor (ontology-node)
  ((motivation
    :initarg :motivation
    :accessor actor-motivation
    :initform nil
    :documentation "Primary motivation: :financial, :espionage, :hacktivism, :destruction."))
  (:documentation "A category of threat actor in cybersecurity."))

(defclass malware-type (ontology-node) ()
  (:documentation "A category of malicious software."))

(defclass file-infector (malware-type) ()
  (:documentation "Malware that infects executable files — traditional viruses."))

(defclass trojan-type (malware-type) ()
  (:documentation "Malware disguised as legitimate software."))

(defclass rootkit-type (malware-type) ()
  (:documentation "Malware designed to maintain persistent, stealthy privileged access."))

(defclass ransomware-type (malware-type) ()
  (:documentation "Malware that encrypts data and demands payment for decryption."))

(defclass spyware-type (malware-type) ()
  (:documentation "Malware that covertly collects information from the target system."))

(defclass attack-vector (ontology-node) ()
  (:documentation "A method or pathway used to gain unauthorized access."))

(defclass kill-chain-phase (ontology-node)
  ((phase-order
    :initarg :order
    :accessor kill-chain-phase-order
    :initform nil
    :documentation "Numeric order in the cyber kill chain."))
  (:documentation "A phase of the Lockheed Martin Cyber Kill Chain."))

;;; ===========================================================================
;;; NETWORK SECURITY — firewalls, IDS/IPS, VPN, attacks
;;; ===========================================================================

(defclass network-security-control (ontology-node) ()
  (:documentation "A network security control or defense mechanism."))

(defclass firewall-type (network-security-control) ()
  (:documentation "A type of network firewall."))

(defclass ids-ips-type (network-security-control) ()
  (:documentation "A type of intrusion detection or prevention system."))

(defclass vpn-type (network-security-control) ()
  (:documentation "A type of virtual private network technology."))

(defclass network-attack-type (ontology-node) ()
  (:documentation "A category of network-layer attack."))

(defclass denial-of-service-type (network-attack-type) ()
  (:documentation "A type of denial-of-service attack."))

(defclass interception-attack (network-attack-type) ()
  (:documentation "An attack that intercepts network communications."))

(defclass network-security-concept (ontology-node) ()
  (:documentation "A general concept in network security."))

;;; ===========================================================================
;;; APPLICATION SECURITY — OWASP, injection, XSS, WAF
;;; ===========================================================================

(defclass web-vulnerability (ontology-node)
  ((cvss-range
    :initarg :cvss-range
    :accessor vuln-cvss-range
    :initform nil
    :documentation "Typical CVSS score range, e.g. \"7.0-9.8\"."))
  (:documentation "A class of web application vulnerability."))

(defclass injection-type (web-vulnerability) ()
  (:documentation "An injection vulnerability (SQL, command, LDAP, etc.)."))

(defclass xss-type (web-vulnerability) ()
  (:documentation "A cross-site scripting vulnerability variant."))

(defclass auth-vulnerability (web-vulnerability) ()
  (:documentation "An authentication or session management vulnerability."))

(defclass application-security-control (ontology-node) ()
  (:documentation "A security control for protecting applications."))

(defclass secure-coding-practice (ontology-node) ()
  (:documentation "A secure coding practice or principle."))

(defclass owasp-category (ontology-node)
  ((rank-number
    :initarg :rank
    :accessor owasp-rank-number
    :initform nil
    :documentation "Position in the OWASP Top 10 list (1-10)."))
  (:documentation "A category in the OWASP Top 10."))

;;; ===========================================================================
;;; SYSTEM SECURITY — access control, hardening, sandboxing
;;; ===========================================================================

(defclass access-control-model (ontology-node) ()
  (:documentation "A model for controlling access to system resources."))

(defclass system-hardening-concept (ontology-node) ()
  (:documentation "A concept or practice in system hardening."))

(defclass isolation-mechanism (ontology-node) ()
  (:documentation "A mechanism for isolating processes, users, or systems."))

(defclass privilege-escalation-type (ontology-node) ()
  (:documentation "A category of privilege escalation technique."))

(defclass vulnerability-class (ontology-node) ()
  (:documentation "A broad class of system vulnerability."))

(defclass security-policy-concept (ontology-node) ()
  (:documentation "A concept in security policy design and enforcement."))

;;; ===========================================================================
;;; DEFENSIVE SECURITY — IR, forensics, SIEM, SOC
;;; ===========================================================================

(defclass incident-response-phase (ontology-node)
  ((phase-order
    :initarg :order
    :accessor ir-phase-order
    :initform nil
    :documentation "Numeric order in the incident response lifecycle."))
  (:documentation "A phase of the incident response lifecycle."))

(defclass forensics-concept (ontology-node) ()
  (:documentation "A concept in digital forensics."))

(defclass siem-concept (ontology-node) ()
  (:documentation "A concept related to Security Information and Event Management."))

(defclass soc-role (ontology-node) ()
  (:documentation "A role or function within a Security Operations Center."))

(defclass threat-intelligence-concept (ontology-node) ()
  (:documentation "A concept in cyber threat intelligence."))

(defclass monitoring-technique (ontology-node) ()
  (:documentation "A security monitoring technique or approach."))

(defclass log-source-type (ontology-node) ()
  (:documentation "A type of log source for security monitoring."))

(defclass detection-technique (ontology-node) ()
  (:documentation "A technique for detecting security threats or anomalies."))

;;; ===========================================================================
;;; OFFENSIVE SECURITY — pentesting, red teaming, exploits
;;; ===========================================================================

(defclass pentest-phase (ontology-node)
  ((phase-order
    :initarg :order
    :accessor pentest-phase-order
    :initform nil
    :documentation "Numeric order in the penetration testing methodology."))
  (:documentation "A phase of a penetration testing engagement."))

(defclass red-team-concept (ontology-node) ()
  (:documentation "A concept in red team operations."))

(defclass vulnerability-assessment-type (ontology-node) ()
  (:documentation "A type of vulnerability assessment methodology."))

(defclass exploit-category (ontology-node) ()
  (:documentation "A category of software exploit."))

(defclass bug-bounty-concept (ontology-node) ()
  (:documentation "A concept related to bug bounty programs."))

(defclass offensive-tool-type (ontology-node) ()
  (:documentation "A category of offensive security tool."))

;;; ===========================================================================
;;; IDENTITY & ACCESS — authentication, authorization, federation
;;; ===========================================================================

(defclass authentication-method (ontology-node)
  ((factor-type
    :initarg :factor
    :accessor auth-factor-type
    :initform nil
    :documentation "Authentication factor: :knowledge, :possession, :inherence."))
  (:documentation "A method of authenticating users or systems."))

(defclass password-based-auth (authentication-method) ()
  (:documentation "Authentication based on passwords or passphrases."))

(defclass biometric-auth (authentication-method) ()
  (:documentation "Authentication based on biometric characteristics."))

(defclass token-based-auth (authentication-method) ()
  (:documentation "Authentication based on physical or digital tokens."))

(defclass authorization-model (ontology-node) ()
  (:documentation "A model for authorizing access to resources."))

(defclass identity-federation-protocol (ontology-node) ()
  (:documentation "A protocol for federating identity across domains (SAML, OAuth, OIDC)."))

(defclass zero-trust-concept (ontology-node) ()
  (:documentation "A concept in zero trust security architecture."))

;;; ===========================================================================
;;; SECURITY FRAMEWORKS — NIST, MITRE, CIS, compliance
;;; ===========================================================================

(defclass security-framework (ontology-node) ()
  (:documentation "A cybersecurity framework, standard, or control catalog."))

(defclass nist-function (security-framework)
  ((function-order
    :initarg :order
    :accessor nist-function-order
    :initform nil
    :documentation "Numeric order in the NIST CSF: 1=Identify … 5=Recover."))
  (:documentation "A core function in the NIST Cybersecurity Framework."))

(defclass mitre-tactic (security-framework)
  ((tactic-id
    :initarg :tactic-id
    :accessor mitre-tactic-id
    :initform nil
    :documentation "MITRE ATT&CK tactic ID, e.g. \"TA0001\"."))
  (:documentation "A tactic in the MITRE ATT&CK framework."))

(defclass cis-control (security-framework) ()
  (:documentation "A control in the CIS Critical Security Controls."))

(defclass compliance-standard (ontology-node) ()
  (:documentation "A regulatory or industry compliance standard."))

(defclass security-maturity-model (ontology-node) ()
  (:documentation "A model for assessing security program maturity."))

(defclass security-audit-concept (ontology-node) ()
  (:documentation "A concept in security auditing and assessment."))

(defclass risk-management-concept (ontology-node) ()
  (:documentation "A concept in cybersecurity risk management."))
