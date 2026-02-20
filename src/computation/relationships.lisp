;;;; relationships.lisp — Computation domain relationships (edges) and initialization

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Define computation-specific relation types
;;; ===========================================================================

(defun define-computation-relations ()
  "Define all relation types specific to the computation domain."
  ;; Attack exploits vulnerability
  (define-relation :exploits
    :inverse :exploited-by
    :description "Attack or threat exploits a vulnerability or weakness")
  ;; Defense mitigates threat
  (define-relation :mitigates
    :inverse :mitigated-by
    :description "Security control or defense mitigates a threat or vulnerability")
  ;; Implementation
  (define-relation :implements
    :inverse :implemented-by
    :description "Component implements a protocol, standard, or specification")
  ;; Platform hosting
  (define-relation :runs-on
    :inverse :hosts
    :description "Software or service runs on a platform or infrastructure")
  ;; Communication
  (define-relation :communicates-via
    :inverse :carried-by
    :description "System communicates via a protocol or channel")
  ;; Dependency
  (define-relation :depends-on
    :inverse :dependency-of
    :transitive t
    :description "Software or system depends on another component")
  ;; Threat targeting
  (define-relation :targets
    :inverse :targeted-by
    :description "Threat actor or attack targets a system or asset")
  ;; Defense protection
  (define-relation :defends
    :inverse :defended-by
    :description "Security control defends or protects a system or asset")
  ;; Protocol stack ordering
  (define-relation :layer-above
    :inverse :layer-below
    :description "Protocol or layer sits above another in a stack")
  ;; Detection capability
  (define-relation :detects
    :inverse :detected-by
    :description "Monitoring tool or technique detects a threat or activity")
  ;; Framework classification
  (define-relation :classifies
    :inverse :classified-by
    :description "Framework or taxonomy classifies a concept or activity")
  ;; Operation layer
  (define-relation :operates-at
    :inverse :operation-layer-for
    :description "Protocol, attack, or device operates at a network layer")
  ;; Technology succession
  (define-relation :successor-to
    :inverse :predecessor-of
    :description "Technology succeeds or replaces an earlier technology")
  ;; Data flow
  (define-relation :input-to
    :inverse :output-of
    :description "Data or artifact flows as input to a process or stage")
  ;; Interoperability
  (define-relation :interoperates-with
    :symmetric t
    :description "Protocols or systems that interoperate with each other")
  ;; Authentication
  (define-relation :authenticates
    :inverse :authenticated-by
    :description "Method or system authenticates a user or entity")
  ;; Encryption
  (define-relation :encrypts
    :inverse :encrypted-by
    :description "Algorithm or protocol encrypts data or communication")
  ;; Patching
  (define-relation :patches
    :inverse :patched-by
    :description "Process or update patches a vulnerability"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-architecture-nodes ()
  "Register all architecture nodes in the current ontology."
  (dolist (node (list *von-neumann-architecture* *harvard-architecture*
                      *x86-architecture* *z-architecture*
                      *arm-architecture* *mips-architecture*
                      *risc-v-architecture* *power-architecture*
                      *sparc-architecture* *itanium-architecture*
                      *x86-64-isa* *armv8-isa* *mips64-isa*
                      *risc-v-rv64-isa* *ia-64-isa*
                      *sram* *dram* *sdram* *ddr-sdram* *gddr* *hbm*
                      *rom* *flash-memory* *cache-memory*
                      *virtual-memory-concept* *ecc-memory*
                      *hard-disk-drive* *solid-state-drive* *nvme-storage*
                      *magnetic-tape* *optical-disc* *network-attached-storage*
                      *pci-express* *usb-bus* *sata-bus* *thunderbolt-bus*
                      *isa-bus* *agp-bus* *nvlink-bus* *infinity-fabric*
                      *cuda-architecture* *rdna-architecture*
                      *intel-xe-architecture* *mali-architecture*
                      *gpgpu-concept*))
    (register-node *ontology* node)))

(defun register-all-operating-systems-nodes ()
  "Register all operating systems nodes in the current ontology."
  (dolist (node (list *linux-kernel* *windows-nt-kernel* *xnu-kernel*
                      *mach-microkernel* *l4-microkernel* *seL4-kernel*
                      *process-state-model* *context-switch*
                      *process-control-block* *fork-exec-model*
                      *zombie-process* *orphan-process* *daemon-process*
                      *process-scheduling-concept*
                      *kernel-thread* *user-thread* *thread-pool* *green-thread*
                      *mutex-concept* *semaphore-concept*
                      *round-robin-scheduling* *priority-scheduling*
                      *multilevel-queue-scheduling* *completely-fair-scheduler*
                      *earliest-deadline-first* *rate-monotonic-scheduling*
                      *paging-concept* *segmentation-concept*
                      *page-replacement-algorithm* *lru-replacement*
                      *memory-mapped-io* *demand-paging*
                      *thrashing-concept* *memory-protection*
                      *ext4-filesystem* *ntfs-filesystem* *zfs-filesystem*
                      *btrfs-filesystem* *fat32-filesystem* *xfs-filesystem*
                      *tmpfs-filesystem* *nfs-protocol-fs*
                      *pipe-ipc* *named-pipe-ipc* *message-queue-ipc*
                      *shared-memory-ipc* *socket-ipc* *signal-ipc* *dbus-ipc*
                      *system-call-interface* *device-driver-concept*
                      *bootloader-concept* *interrupt-handling*
                      *real-time-os-concept* *containerization-concept*))
    (register-node *ontology* node)))

(defun register-all-networking-nodes ()
  "Register all networking nodes in the current ontology."
  (dolist (node (list *osi-physical-layer* *osi-data-link-layer*
                      *osi-network-layer* *osi-transport-layer*
                      *osi-session-layer* *osi-presentation-layer*
                      *osi-application-layer*
                      *tcpip-link-layer* *tcpip-internet-layer*
                      *tcpip-transport-layer* *tcpip-application-layer*
                      *tcp-protocol* *udp-protocol* *sctp-protocol*
                      *quic-protocol* *dccp-protocol*
                      *http-protocol* *https-protocol* *dns-protocol*
                      *ssh-protocol* *ftp-protocol* *smtp-protocol*
                      *imap-protocol* *pop3-protocol* *snmp-protocol*
                      *dhcp-protocol* *telnet-protocol* *ldap-protocol*
                      *ntp-protocol* *sip-protocol* *rdp-protocol*
                      *tls-protocol*
                      *ospf-protocol* *bgp-protocol* *rip-protocol*
                      *eigrp-protocol* *is-is-protocol*
                      *router-device* *switch-device* *hub-device*
                      *access-point-device* *load-balancer-device*
                      *proxy-server-device* *modem-device* *gateway-device*
                      *ipv4-addressing* *ipv6-addressing* *mac-addressing*
                      *subnet-concept* *cidr-notation* *nat-concept*
                      *arp-protocol-concept* *vlan-concept*
                      *dns-resolution-concept* *port-numbering-concept*
                      *ethernet-standard* *wifi-standard*
                      *tcp-handshake* *sliding-window* *congestion-control*
                      *socket-concept* *packet-switching* *circuit-switching*
                      *multiplexing-concept* *qos-concept* *sdn-concept*
                      *mpls-concept* *bgp-peering-concept*
                      *anycast-concept* *multicast-concept*))
    (register-node *ontology* node)))

(defun register-all-programming-nodes ()
  "Register all programming nodes in the current ontology."
  (dolist (node (list *imperative-paradigm* *object-oriented-paradigm*
                      *functional-paradigm* *procedural-paradigm*
                      *logic-paradigm* *declarative-paradigm*
                      *event-driven-paradigm* *concurrent-paradigm*
                      *c-language* *cpp-language* *java-language*
                      *python-language* *javascript-language*
                      *rust-language* *go-language* *haskell-language*
                      *lisp-language* *sql-language* *ruby-language*
                      *swift-language* *kotlin-language* *typescript-language*
                      *assembly-language* *php-language*
                      *array-structure* *linked-list-structure*
                      *stack-structure* *queue-structure*
                      *hash-table-structure* *binary-tree-structure*
                      *binary-search-tree* *heap-structure*
                      *graph-structure* *trie-structure*
                      *bloom-filter* *skip-list-structure*
                      *red-black-tree* *b-tree-structure*
                      *disjoint-set-structure*
                      *sorting-algorithm* *searching-algorithm*
                      *graph-algorithm* *dynamic-programming*
                      *greedy-algorithm* *divide-and-conquer*
                      *backtracking-algorithm* *string-matching-algorithm*
                      *numerical-algorithm* *machine-learning-algorithm*
                      *compression-algorithm* *hashing-algorithm*
                      *lexical-analysis* *parsing-concept*
                      *abstract-syntax-tree* *semantic-analysis*
                      *code-generation* *optimization-pass*
                      *intermediate-representation*
                      *garbage-collection-concept*
                      *static-typing* *dynamic-typing*
                      *strong-typing* *weak-typing*
                      *type-inference* *generics-concept*))
    (register-node *ontology* node)))

(defun register-all-databases-nodes ()
  "Register all databases nodes in the current ontology."
  (dolist (node (list *postgresql-db* *mysql-db* *oracle-db*
                      *sql-server-db* *sqlite-db*
                      *mongodb* *couchdb* *elasticsearch-db*
                      *redis-db* *memcached-db* *dynamodb*
                      *cassandra-db* *hbase-db*
                      *neo4j-db* *janusgraph-db*
                      *acid-properties* *base-properties* *cap-theorem-db*
                      *sql-language-concept* *transaction-concept*
                      *concurrency-control-db* *query-optimization*
                      *stored-procedure-concept* *trigger-concept*
                      *view-concept* *orm-concept* *database-sharding*
                      *first-normal-form* *second-normal-form*
                      *third-normal-form* *bcnf-form*
                      *fourth-normal-form* *fifth-normal-form*
                      *b-tree-index* *hash-index* *bitmap-index*
                      *full-text-index* *spatial-index* *clustered-index*
                      *data-warehouse-concept* *data-lake-concept*
                      *etl-concept* *replication-concept-db*
                      *partitioning-concept* *materialized-view*))
    (register-node *ontology* node)))

(defun register-all-distributed-systems-nodes ()
  "Register all distributed systems nodes in the current ontology."
  (dolist (node (list *cap-theorem* *eventual-consistency* *strong-consistency*
                      *distributed-transactions* *two-phase-commit*
                      *saga-pattern* *vector-clock* *lamport-clock*
                      *split-brain-problem* *idempotency-concept*
                      *exactly-once-delivery* *at-least-once-delivery*
                      *paxos-algorithm* *raft-algorithm* *pbft-algorithm*
                      *zab-protocol* *viewstamped-replication*
                      *proof-of-work-consensus*
                      *leader-follower-replication* *multi-leader-replication*
                      *leaderless-replication*
                      *synchronous-replication* *asynchronous-replication*
                      *api-gateway-pattern* *service-mesh-concept*
                      *circuit-breaker-pattern* *event-sourcing-pattern*
                      *cqrs-pattern* *sidecar-pattern*
                      *service-discovery-pattern*
                      *faas-concept* *baas-concept* *cold-start-problem*
                      *iaas-model* *paas-model* *saas-model* *caas-model*
                      *message-queue-concept* *load-balancing-concept*
                      *consistent-hashing* *gossip-protocol*
                      *mapreduce-concept* *stream-processing-concept*
                      *cdn-concept* *edge-computing-concept*))
    (register-node *ontology* node)))

(defun register-all-cryptography-nodes ()
  "Register all cryptography nodes in the current ontology."
  (dolist (node (list *aes-cipher* *des-cipher* *triple-des-cipher*
                      *blowfish-cipher* *twofish-cipher* *camellia-cipher*
                      *rc4-cipher* *chacha20-cipher* *salsa20-cipher*
                      *ecb-mode* *cbc-mode* *ctr-mode* *gcm-mode* *ccm-mode*
                      *rsa-cipher* *elliptic-curve-crypto*
                      *dsa-algorithm* *elgamal-cipher* *curve25519*
                      *md5-hash* *sha-1-hash* *sha-256-hash*
                      *sha-3-hash* *blake2-hash* *bcrypt-hash*
                      *hmac-algorithm* *cmac-algorithm* *poly1305-mac*
                      *diffie-hellman-exchange* *ecdh-exchange*
                      *key-encapsulation-mechanism* *perfect-forward-secrecy*
                      *certificate-authority* *x509-certificate*
                      *certificate-revocation* *certificate-pinning*
                      *root-of-trust* *certificate-transparency*
                      *rsa-signature* *ecdsa-signature*
                      *eddsa-signature* *schnorr-signature*
                      *tls-1-3-protocol* *ssh-protocol-crypto*
                      *ipsec-protocol* *pgp-protocol* *kerberos-protocol*
                      *signal-protocol* *wireguard-protocol* *noise-framework*
                      *symmetric-encryption-concept*
                      *asymmetric-encryption-concept*
                      *key-derivation-function* *random-number-generator*
                      *zero-knowledge-proof* *homomorphic-encryption*
                      *post-quantum-cryptography* *threshold-cryptography*
                      *oblivious-transfer* *secret-sharing-scheme*))
    (register-node *ontology* node)))

(defun register-all-software-engineering-nodes ()
  "Register all software engineering nodes in the current ontology."
  (dolist (node (list *singleton-pattern* *factory-method-pattern*
                      *abstract-factory-pattern* *builder-pattern*
                      *prototype-pattern*
                      *adapter-pattern* *decorator-pattern* *facade-pattern*
                      *proxy-pattern* *composite-pattern*
                      *observer-pattern* *strategy-pattern* *command-pattern*
                      *iterator-pattern* *state-pattern*
                      *mvc-pattern* *repository-pattern*
                      *dependency-injection-pattern*
                      *agile-methodology* *waterfall-methodology*
                      *technical-debt-concept*
                      *requirements-phase* *design-phase*
                      *implementation-phase* *testing-phase*
                      *deployment-phase* *maintenance-phase*
                      *retirement-phase*
                      *unit-testing* *integration-testing* *system-testing*
                      *acceptance-testing* *regression-testing*
                      *performance-testing* *security-testing* *fuzz-testing*
                      *continuous-integration* *continuous-delivery*
                      *continuous-deployment* *infrastructure-as-code*
                      *configuration-management* *monitoring-observability*
                      *containerization-devops* *orchestration-concept*
                      *site-reliability-engineering*
                      *git-vcs* *branching-strategy*
                      *merge-conflict-resolution* *code-review-practice*
                      *semantic-versioning*))
    (register-node *ontology* node)))

(defun register-all-threats-nodes ()
  "Register all threats nodes in the current ontology."
  (dolist (node (list *nation-state-actor* *cybercriminal-group*
                      *hacktivist-actor* *insider-threat*
                      *script-kiddie* *advanced-persistent-threat*
                      *cyber-terrorist*
                      *computer-virus* *computer-worm*
                      *trojan-horse-malware* *ransomware*
                      *rootkit-malware* *spyware-malware*
                      *adware-malware* *botnet-malware*
                      *keylogger-malware* *fileless-malware*
                      *logic-bomb-malware* *cryptominer-malware*
                      *phishing-vector* *drive-by-download*
                      *supply-chain-attack* *watering-hole-attack*
                      *social-engineering-vector* *zero-day-exploit-vector*
                      *credential-stuffing-vector* *usb-drop-attack*
                      *man-in-the-middle-vector*
                      *reconnaissance-phase* *weaponization-phase*
                      *delivery-phase* *exploitation-phase*
                      *installation-phase* *command-and-control-phase*
                      *actions-on-objectives-phase*
                      *lateral-movement-concept*
                      *privilege-escalation-vector*
                      *data-exfiltration-concept*
                      *persistence-mechanism* *living-off-the-land*))
    (register-node *ontology* node)))

(defun register-all-network-security-nodes ()
  "Register all network security nodes in the current ontology."
  (dolist (node (list *packet-filter-firewall* *stateful-firewall*
                      *next-gen-firewall* *web-application-firewall*
                      *host-based-firewall*
                      *network-ids* *network-ips* *host-ids* *host-ips*
                      *ipsec-vpn* *ssl-tls-vpn*
                      *wireguard-vpn* *openvpn-technology*
                      *syn-flood-attack* *ddos-amplification-attack*
                      *application-layer-ddos*
                      *arp-spoofing-attack* *dns-spoofing-attack*
                      *bgp-hijacking-attack* *vlan-hopping-attack*
                      *ssl-stripping-attack* *packet-sniffing-attack*
                      *network-segmentation* *dmz-concept*
                      *network-access-control* *dns-security*
                      *network-forensics-concept* *honeypot-concept*
                      *sdn-security* *wireless-security*))
    (register-node *ontology* node)))

(defun register-all-application-security-nodes ()
  "Register all application security nodes in the current ontology."
  (dolist (node (list *owasp-broken-access-control*
                      *owasp-cryptographic-failures* *owasp-injection*
                      *owasp-insecure-design*
                      *owasp-security-misconfiguration*
                      *owasp-vulnerable-components*
                      *owasp-auth-failures* *owasp-integrity-failures*
                      *owasp-logging-failures* *owasp-ssrf*
                      *sql-injection* *command-injection*
                      *ldap-injection* *nosql-injection* *xpath-injection*
                      *reflected-xss* *stored-xss* *dom-based-xss*
                      *session-hijacking-vuln* *csrf-vulnerability*
                      *broken-authentication* *insecure-deserialization*
                      *input-validation-control* *output-encoding-control*
                      *content-security-policy*
                      *sast-tool* *dast-tool* *sca-tool*
                      *least-privilege-coding* *defense-in-depth-coding*
                      *secure-defaults* *fail-secure-principle*
                      *secure-session-management* *parameterized-queries*))
    (register-node *ontology* node)))

(defun register-all-system-security-nodes ()
  "Register all system security nodes in the current ontology."
  (dolist (node (list *dac-model* *mac-model* *rbac-model* *abac-model*
                      *capability-based-security* *bell-lapadula-model*
                      *os-hardening* *patch-management*
                      *security-baseline* *endpoint-protection*
                      *secure-boot-concept* *application-whitelisting*
                      *process-sandboxing* *virtualization-isolation*
                      *container-isolation* *network-isolation*
                      *hardware-security-module* *tpm-concept*
                      *vertical-privilege-escalation*
                      *horizontal-privilege-escalation*
                      *kernel-exploit-escalation*
                      *buffer-overflow-vuln* *use-after-free-vuln*
                      *race-condition-vuln* *integer-overflow-vuln*
                      *configuration-vuln*
                      *separation-of-duties* *least-privilege-policy*
                      *defense-in-depth-policy* *need-to-know-principle*
                      *security-by-design*))
    (register-node *ontology* node)))

(defun register-all-defensive-security-nodes ()
  "Register all defensive security nodes in the current ontology."
  (dolist (node (list *ir-preparation* *ir-detection-analysis*
                      *ir-containment* *ir-eradication*
                      *ir-recovery* *ir-lessons-learned*
                      *disk-forensics* *memory-forensics*
                      *network-forensics-analysis* *mobile-forensics*
                      *forensic-timeline-analysis* *chain-of-custody*
                      *siem-platform* *log-correlation*
                      *security-analytics* *soar-platform*
                      *threat-hunting-concept*
                      *soc-analyst-tier1* *soc-analyst-tier2*
                      *soc-analyst-tier3* *soc-manager-role*
                      *incident-commander-role*
                      *strategic-threat-intel* *tactical-threat-intel*
                      *operational-threat-intel* *indicator-of-compromise*
                      *threat-intelligence-platform*
                      *network-traffic-monitoring* *endpoint-monitoring*
                      *user-behavior-analytics* *cloud-security-monitoring*
                      *firewall-logs* *authentication-logs*
                      *application-logs* *dns-query-logs*
                      *signature-based-detection* *anomaly-based-detection*
                      *heuristic-detection* *ml-based-detection*))
    (register-node *ontology* node)))

(defun register-all-offensive-security-nodes ()
  "Register all offensive security nodes in the current ontology."
  (dolist (node (list *pentest-planning* *pentest-reconnaissance*
                      *pentest-exploitation* *pentest-post-exploitation*
                      *pentest-reporting*
                      *red-team-operation* *purple-team-exercise*
                      *assumed-breach-testing* *adversary-emulation*
                      *social-engineering-pentest* *physical-pentest*
                      *network-vulnerability-scan*
                      *web-application-assessment*
                      *code-review-assessment* *cloud-security-assessment*
                      *memory-corruption-exploit* *web-exploit-category*
                      *privilege-escalation-exploit*
                      *authentication-bypass-exploit* *supply-chain-exploit*
                      *bug-bounty-program* *responsible-disclosure*
                      *vulnerability-reward-program*
                      *network-scanner-tool* *vulnerability-scanner-tool*
                      *exploitation-framework-tool*
                      *password-cracking-tool* *packet-capture-tool*
                      *osint-tool*))
    (register-node *ontology* node)))

(defun register-all-identity-access-nodes ()
  "Register all identity and access nodes in the current ontology."
  (dolist (node (list *password-authentication* *passphrase-authentication*
                      *knowledge-based-auth*
                      *fingerprint-auth* *facial-recognition-auth*
                      *iris-recognition-auth* *voice-recognition-auth*
                      *hardware-token-auth* *software-token-auth*
                      *smart-card-auth* *fido2-webauthn*
                      *mfa-concept* *sms-verification*
                      *push-notification-auth*
                      *oauth2-framework* *openid-connect*
                      *policy-based-authorization* *api-key-authorization*
                      *saml-protocol* *oidc-federation*
                      *kerberos-federation* *radius-protocol*
                      *sso-concept* *identity-provider-concept*
                      *directory-service*
                      *zero-trust-architecture*
                      *zero-trust-network-access*
                      *continuous-verification*
                      *microsegmentation-zt* *device-trust*))
    (register-node *ontology* node)))

(defun register-all-security-frameworks-nodes ()
  "Register all security frameworks nodes in the current ontology."
  (dolist (node (list *nist-identify* *nist-protect* *nist-detect*
                      *nist-respond* *nist-recover*
                      *mitre-reconnaissance* *mitre-resource-development*
                      *mitre-initial-access* *mitre-execution*
                      *mitre-persistence* *mitre-privilege-escalation*
                      *mitre-defense-evasion* *mitre-credential-access*
                      *mitre-discovery* *mitre-lateral-movement*
                      *mitre-collection* *mitre-command-and-control*
                      *mitre-exfiltration* *mitre-impact*
                      *cis-inventory-control* *cis-software-inventory*
                      *cis-data-protection* *cis-secure-configuration*
                      *cis-account-management*
                      *cis-access-control-management*
                      *pci-dss-standard* *hipaa-standard*
                      *gdpr-standard* *sox-standard*
                      *iso-27001-standard* *fedramp-standard*
                      *cmmc-model* *nist-csf-tiers*
                      *capability-maturity-model*
                      *internal-audit* *external-audit*
                      *soc2-audit* *gap-analysis*
                      *risk-assessment-concept* *risk-treatment*
                      *threat-modeling-concept* *business-continuity*
                      *security-metrics*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Architecture edges
;;; ===========================================================================

(defun relate-architecture ()
  "Create edges for architecture relationships."
  ;; ISAs implement architectures
  (relate *x86-64-isa*    :implements *x86-architecture*)
  (relate *armv8-isa*     :implements *arm-architecture*)
  (relate *mips64-isa*    :implements *mips-architecture*)
  (relate *risc-v-rv64-isa* :implements *risc-v-architecture*)
  (relate *ia-64-isa*     :implements *itanium-architecture*)

  ;; Memory hierarchy (successor/evolution)
  (relate *dram*     :successor-to *sram*)
  (relate *sdram*    :successor-to *dram*)
  (relate *ddr-sdram* :successor-to *sdram*)
  (relate *hbm*      :successor-to *gddr*)

  ;; Cache uses SRAM
  (relate *cache-memory* :implements *sram*)

  ;; Storage evolution
  (relate *solid-state-drive* :successor-to *hard-disk-drive*)
  (relate *nvme-storage* :successor-to *solid-state-drive*)

  ;; Storage connects via buses
  (relate *solid-state-drive* :communicates-via *sata-bus*)
  (relate *nvme-storage*      :communicates-via *pci-express*)

  ;; GPU architectures use specific buses
  (relate *cuda-architecture* :communicates-via *nvlink-bus*)
  (relate *rdna-architecture* :communicates-via *pci-express*)
  (relate *cuda-architecture* :implements *gpgpu-concept*)
  (relate *rdna-architecture* :implements *gpgpu-concept*)

  ;; Bus evolution
  (relate *pci-express*    :successor-to *agp-bus*)
  (relate *thunderbolt-bus* :successor-to *usb-bus*)

  ;; Virtual memory depends on paging
  (relate *virtual-memory-concept* :depends-on *paging-concept*))

;;; ===========================================================================
;;; Operating systems edges
;;; ===========================================================================

(defun relate-operating-systems ()
  "Create edges for operating systems relationships."
  ;; Kernels run on architectures
  (relate *linux-kernel*      :runs-on *x86-architecture*)
  (relate *linux-kernel*      :runs-on *arm-architecture*)
  (relate *windows-nt-kernel* :runs-on *x86-architecture*)
  (relate *xnu-kernel*        :runs-on *arm-architecture*)

  ;; XNU incorporates Mach
  (relate *xnu-kernel* :depends-on *mach-microkernel*)

  ;; seL4 succeeds L4
  (relate *seL4-kernel* :successor-to *l4-microkernel*)

  ;; Scheduling algorithms implement process scheduling
  (dolist (alg (list *round-robin-scheduling* *priority-scheduling*
                     *multilevel-queue-scheduling* *completely-fair-scheduler*
                     *earliest-deadline-first* *rate-monotonic-scheduling*))
    (relate alg :implements *process-scheduling-concept*))

  ;; CFS is Linux-specific
  (relate *completely-fair-scheduler* :runs-on *linux-kernel*)

  ;; Thread types depend on processes
  (dolist (thr (list *kernel-thread* *user-thread* *thread-pool* *green-thread*))
    (relate thr :depends-on *process-state-model*))

  ;; Synchronization primitives used by threads
  (relate *mutex-concept*     :depends-on *kernel-thread*)
  (relate *semaphore-concept* :depends-on *kernel-thread*)

  ;; Memory management hierarchy
  (relate *demand-paging*           :implements *paging-concept*)
  (relate *lru-replacement*         :implements *page-replacement-algorithm*)
  (relate *memory-protection*       :depends-on *paging-concept*)
  (relate *segmentation-concept*    :depends-on *virtual-memory-concept*)

  ;; File systems run on kernels
  (relate *ext4-filesystem*  :runs-on *linux-kernel*)
  (relate *ntfs-filesystem*  :runs-on *windows-nt-kernel*)
  (relate *zfs-filesystem*   :runs-on *linux-kernel*)
  (relate *btrfs-filesystem* :runs-on *linux-kernel*)
  (relate *xfs-filesystem*   :runs-on *linux-kernel*)

  ;; FS evolution
  (relate *btrfs-filesystem* :successor-to *ext4-filesystem*)
  (relate *ntfs-filesystem*  :successor-to *fat32-filesystem*)

  ;; IPC mechanisms depend on kernel
  (dolist (ipc (list *pipe-ipc* *named-pipe-ipc* *message-queue-ipc*
                     *shared-memory-ipc* *socket-ipc* *signal-ipc* *dbus-ipc*))
    (relate ipc :depends-on *system-call-interface*))

  ;; Containerization depends on kernel features
  (relate *containerization-concept* :depends-on *linux-kernel*)
  (relate *containerization-concept* :depends-on *process-sandboxing*))

;;; ===========================================================================
;;; Networking edges
;;; ===========================================================================

(defun relate-networking ()
  "Create edges for networking relationships."
  ;; OSI layer stack ordering (bottom to top)
  (relate *osi-data-link-layer*   :layer-above *osi-physical-layer*)
  (relate *osi-network-layer*     :layer-above *osi-data-link-layer*)
  (relate *osi-transport-layer*   :layer-above *osi-network-layer*)
  (relate *osi-session-layer*     :layer-above *osi-transport-layer*)
  (relate *osi-presentation-layer* :layer-above *osi-session-layer*)
  (relate *osi-application-layer* :layer-above *osi-presentation-layer*)

  ;; TCP/IP layer stack ordering
  (relate *tcpip-internet-layer*   :layer-above *tcpip-link-layer*)
  (relate *tcpip-transport-layer*  :layer-above *tcpip-internet-layer*)
  (relate *tcpip-application-layer* :layer-above *tcpip-transport-layer*)

  ;; Transport protocols operate at transport layer
  (dolist (proto (list *tcp-protocol* *udp-protocol* *sctp-protocol*
                       *quic-protocol* *dccp-protocol*))
    (relate proto :operates-at *osi-transport-layer*))

  ;; Application protocols operate at application layer
  (dolist (proto (list *http-protocol* *https-protocol* *dns-protocol*
                       *ssh-protocol* *ftp-protocol* *smtp-protocol*
                       *imap-protocol* *pop3-protocol* *snmp-protocol*
                       *dhcp-protocol* *telnet-protocol* *ldap-protocol*
                       *ntp-protocol* *sip-protocol* *rdp-protocol*))
    (relate proto :operates-at *osi-application-layer*))

  ;; Routing protocols operate at network layer
  (dolist (proto (list *ospf-protocol* *bgp-protocol* *rip-protocol*
                       *eigrp-protocol* *is-is-protocol*))
    (relate proto :operates-at *osi-network-layer*))

  ;; TLS operates between transport and application
  (relate *tls-protocol* :operates-at *osi-presentation-layer*)

  ;; HTTPS depends on HTTP + TLS
  (relate *https-protocol* :depends-on *http-protocol*)
  (relate *https-protocol* :depends-on *tls-protocol*)

  ;; QUIC succeeds TCP for HTTP/3
  (relate *quic-protocol* :successor-to *tcp-protocol*)

  ;; Network devices operate at layers
  (relate *hub-device*     :operates-at *osi-physical-layer*)
  (relate *switch-device*  :operates-at *osi-data-link-layer*)
  (relate *router-device*  :operates-at *osi-network-layer*)
  (relate *load-balancer-device* :operates-at *osi-transport-layer*)
  (relate *proxy-server-device*  :operates-at *osi-application-layer*)
  (relate *gateway-device* :operates-at *osi-network-layer*)

  ;; Link layer standards
  (relate *ethernet-standard* :operates-at *osi-data-link-layer*)
  (relate *wifi-standard*     :operates-at *osi-data-link-layer*)

  ;; SSH succeeds Telnet
  (relate *ssh-protocol*  :successor-to *telnet-protocol*)
  (relate *imap-protocol* :successor-to *pop3-protocol*)
  (relate *ipv6-addressing* :successor-to *ipv4-addressing*)

  ;; TCP mechanisms
  (relate *tcp-handshake*    :implements *tcp-protocol*)
  (relate *sliding-window*   :implements *tcp-protocol*)
  (relate *congestion-control* :implements *tcp-protocol*)

  ;; DNS resolution implements DNS protocol
  (relate *dns-resolution-concept* :implements *dns-protocol*))

;;; ===========================================================================
;;; Programming edges
;;; ===========================================================================

(defun relate-programming ()
  "Create edges for programming relationships."
  ;; Languages implement paradigms
  (relate *c-language*          :implements *procedural-paradigm*)
  (relate *c-language*          :implements *imperative-paradigm*)
  (relate *cpp-language*        :implements *object-oriented-paradigm*)
  (relate *java-language*       :implements *object-oriented-paradigm*)
  (relate *python-language*     :implements *object-oriented-paradigm*)
  (relate *javascript-language* :implements *event-driven-paradigm*)
  (relate *rust-language*       :implements *imperative-paradigm*)
  (relate *go-language*         :implements *concurrent-paradigm*)
  (relate *haskell-language*    :implements *functional-paradigm*)
  (relate *lisp-language*       :implements *functional-paradigm*)
  (relate *sql-language*        :implements *declarative-paradigm*)
  (relate *ruby-language*       :implements *object-oriented-paradigm*)
  (relate *swift-language*      :implements *object-oriented-paradigm*)
  (relate *kotlin-language*     :implements *object-oriented-paradigm*)
  (relate *typescript-language* :implements *object-oriented-paradigm*)
  (relate *php-language*        :implements *imperative-paradigm*)
  (relate *assembly-language*   :implements *imperative-paradigm*)

  ;; Language succession
  (relate *cpp-language*        :successor-to *c-language*)
  (relate *typescript-language* :successor-to *javascript-language*)
  (relate *kotlin-language*     :successor-to *java-language*)
  (relate *rust-language*       :successor-to *cpp-language*)
  (relate *go-language*         :successor-to *c-language*)
  (relate *swift-language*      :successor-to *c-language*)

  ;; Compiler pipeline (sequential data flow)
  (relate *lexical-analysis*   :input-to *parsing-concept*)
  (relate *parsing-concept*    :input-to *abstract-syntax-tree*)
  (relate *abstract-syntax-tree* :input-to *semantic-analysis*)
  (relate *semantic-analysis*  :input-to *intermediate-representation*)
  (relate *intermediate-representation* :input-to *optimization-pass*)
  (relate *optimization-pass*  :input-to *code-generation*)

  ;; Data structure implementations
  (relate *binary-search-tree* :depends-on *binary-tree-structure*)
  (relate *red-black-tree*     :depends-on *binary-search-tree*)
  (relate *b-tree-structure*   :depends-on *binary-tree-structure*)
  (relate *heap-structure*     :depends-on *binary-tree-structure*)
  (relate *hash-table-structure* :depends-on *hashing-algorithm*)
  (relate *bloom-filter*       :depends-on *hashing-algorithm*)
  (relate *skip-list-structure* :depends-on *linked-list-structure*)

  ;; Type systems
  (relate *haskell-language* :implements *static-typing*)
  (relate *rust-language*    :implements *static-typing*)
  (relate *python-language*  :implements *dynamic-typing*)
  (relate *javascript-language* :implements *dynamic-typing*)
  (relate *haskell-language* :implements *type-inference*)
  (relate *rust-language*    :implements *type-inference*))

;;; ===========================================================================
;;; Databases edges
;;; ===========================================================================

(defun relate-databases ()
  "Create edges for databases relationships."
  ;; Relational DBs implement SQL
  (dolist (db (list *postgresql-db* *mysql-db* *oracle-db*
                    *sql-server-db* *sqlite-db*))
    (relate db :implements *sql-language-concept*)
    (relate db :implements *acid-properties*))

  ;; NoSQL DBs implement BASE
  (dolist (db (list *mongodb* *couchdb* *redis-db* *cassandra-db*))
    (relate db :implements *base-properties*))

  ;; CAP theorem applies
  (relate *cap-theorem-db* :classifies *acid-properties*)
  (relate *cap-theorem-db* :classifies *base-properties*)

  ;; Normalization sequence
  (relate *second-normal-form* :depends-on *first-normal-form*)
  (relate *third-normal-form*  :depends-on *second-normal-form*)
  (relate *bcnf-form*          :depends-on *third-normal-form*)
  (relate *fourth-normal-form* :depends-on *bcnf-form*)
  (relate *fifth-normal-form*  :depends-on *fourth-normal-form*)

  ;; Index types used by databases
  (relate *b-tree-index* :implements *b-tree-structure*)
  (relate *hash-index*   :implements *hash-table-structure*)

  ;; Graph DBs implement graph model
  (relate *neo4j-db*      :implements *graph-structure*)
  (relate *janusgraph-db* :implements *graph-structure*)

  ;; DB tools and concepts
  (relate *etl-concept*          :input-to *data-warehouse-concept*)
  (relate *data-lake-concept*    :successor-to *data-warehouse-concept*)
  (relate *materialized-view*    :depends-on *view-concept*)
  (relate *database-sharding*    :implements *partitioning-concept*)
  (relate *replication-concept-db* :depends-on *transaction-concept*))

;;; ===========================================================================
;;; Distributed systems edges
;;; ===========================================================================

(defun relate-distributed-systems ()
  "Create edges for distributed systems relationships."
  ;; Consensus algorithms implement consistency
  (dolist (alg (list *paxos-algorithm* *raft-algorithm* *pbft-algorithm*
                     *zab-protocol* *viewstamped-replication*))
    (relate alg :implements *strong-consistency*))

  ;; Raft succeeds Paxos in practical adoption
  (relate *raft-algorithm* :successor-to *paxos-algorithm*)

  ;; Replication strategies
  (relate *leader-follower-replication* :implements *synchronous-replication*)
  (relate *leaderless-replication*      :implements *eventual-consistency*)
  (relate *multi-leader-replication*    :implements *eventual-consistency*)

  ;; Distributed transactions
  (relate *two-phase-commit* :implements *distributed-transactions*)
  (relate *saga-pattern*     :implements *distributed-transactions*)

  ;; Ordering mechanisms
  (relate *vector-clock*  :successor-to *lamport-clock*)

  ;; Cloud service model layering
  (relate *paas-model* :layer-above *iaas-model*)
  (relate *saas-model* :layer-above *paas-model*)
  (relate *caas-model* :layer-above *iaas-model*)
  (relate *faas-concept* :depends-on *paas-model*)

  ;; Microservice patterns
  (relate *service-mesh-concept*     :depends-on *sidecar-pattern*)
  (relate *circuit-breaker-pattern*  :depends-on *service-discovery-pattern*)
  (relate *api-gateway-pattern*      :depends-on *load-balancing-concept*)
  (relate *cqrs-pattern*             :depends-on *event-sourcing-pattern*)

  ;; CAP relationship
  (relate *cap-theorem* :classifies *eventual-consistency*)
  (relate *cap-theorem* :classifies *strong-consistency*)

  ;; CDN depends on edge computing and load balancing
  (relate *cdn-concept* :depends-on *load-balancing-concept*)
  (relate *cdn-concept* :depends-on *edge-computing-concept*))

;;; ===========================================================================
;;; Cryptography edges
;;; ===========================================================================

(defun relate-cryptography ()
  "Create edges for cryptography relationships."
  ;; Block ciphers implement symmetric encryption
  (dolist (cipher (list *aes-cipher* *des-cipher* *triple-des-cipher*
                        *blowfish-cipher* *twofish-cipher* *camellia-cipher*))
    (relate cipher :implements *symmetric-encryption-concept*))

  ;; Stream ciphers implement symmetric encryption
  (dolist (cipher (list *rc4-cipher* *chacha20-cipher* *salsa20-cipher*))
    (relate cipher :implements *symmetric-encryption-concept*))

  ;; Asymmetric ciphers implement asymmetric encryption
  (dolist (cipher (list *rsa-cipher* *elliptic-curve-crypto*
                        *dsa-algorithm* *elgamal-cipher* *curve25519*))
    (relate cipher :implements *asymmetric-encryption-concept*))

  ;; Cipher evolution
  (relate *aes-cipher*        :successor-to *des-cipher*)
  (relate *triple-des-cipher* :successor-to *des-cipher*)
  (relate *twofish-cipher*    :successor-to *blowfish-cipher*)
  (relate *chacha20-cipher*   :successor-to *salsa20-cipher*)
  (relate *chacha20-cipher*   :successor-to *rc4-cipher*)

  ;; Hash evolution
  (relate *sha-1-hash*   :successor-to *md5-hash*)
  (relate *sha-256-hash* :successor-to *sha-1-hash*)
  (relate *sha-3-hash*   :successor-to *sha-256-hash*)

  ;; Modes of operation depend on block ciphers
  (dolist (mode (list *ecb-mode* *cbc-mode* *ctr-mode* *gcm-mode* *ccm-mode*))
    (relate mode :depends-on *aes-cipher*))
  (relate *gcm-mode* :successor-to *cbc-mode*)

  ;; MACs depend on primitives
  (relate *hmac-algorithm* :depends-on *sha-256-hash*)
  (relate *cmac-algorithm* :depends-on *aes-cipher*)
  (relate *poly1305-mac*   :depends-on *chacha20-cipher*)

  ;; Key exchange depends on asymmetric crypto
  (relate *diffie-hellman-exchange* :implements *asymmetric-encryption-concept*)
  (relate *ecdh-exchange*          :depends-on *elliptic-curve-crypto*)
  (relate *perfect-forward-secrecy* :depends-on *diffie-hellman-exchange*)

  ;; PKI hierarchy
  (relate *x509-certificate*      :depends-on *certificate-authority*)
  (relate *certificate-revocation* :depends-on *certificate-authority*)
  (relate *certificate-pinning*   :depends-on *x509-certificate*)
  (relate *certificate-transparency* :depends-on *certificate-authority*)
  (relate *certificate-authority* :depends-on *root-of-trust*)

  ;; Digital signatures depend on asymmetric crypto + hashing
  (relate *rsa-signature*    :depends-on *rsa-cipher*)
  (relate *ecdsa-signature*  :depends-on *elliptic-curve-crypto*)
  (relate *eddsa-signature*  :depends-on *curve25519*)
  (relate *schnorr-signature* :depends-on *elliptic-curve-crypto*)

  ;; Cryptographic protocols use ciphers and exchange
  (relate *tls-1-3-protocol*   :encrypts *http-protocol*)
  (relate *tls-1-3-protocol*   :depends-on *aes-cipher*)
  (relate *tls-1-3-protocol*   :depends-on *ecdh-exchange*)
  (relate *tls-1-3-protocol*   :depends-on *x509-certificate*)
  (relate *ssh-protocol-crypto* :encrypts *ssh-protocol*)
  (relate *ipsec-protocol*     :encrypts *ipv4-addressing*)
  (relate *pgp-protocol*       :encrypts *smtp-protocol*)
  (relate *wireguard-protocol* :depends-on *chacha20-cipher*)
  (relate *wireguard-protocol* :depends-on *curve25519*)
  (relate *signal-protocol*    :depends-on *curve25519*)
  (relate *signal-protocol*    :depends-on *perfect-forward-secrecy*)

  ;; Post-quantum is successor to current public-key crypto
  (relate *post-quantum-cryptography* :successor-to *rsa-cipher*)
  (relate *post-quantum-cryptography* :successor-to *elliptic-curve-crypto*))

;;; ===========================================================================
;;; Software engineering edges
;;; ===========================================================================

(defun relate-software-engineering ()
  "Create edges for software engineering relationships."
  ;; SDLC phase sequence
  (relate *requirements-phase*  :input-to *design-phase*)
  (relate *design-phase*        :input-to *implementation-phase*)
  (relate *implementation-phase* :input-to *testing-phase*)
  (relate *testing-phase*       :input-to *deployment-phase*)
  (relate *deployment-phase*    :input-to *maintenance-phase*)
  (relate *maintenance-phase*   :input-to *retirement-phase*)

  ;; Testing types used in testing phase
  (dolist (test (list *unit-testing* *integration-testing* *system-testing*
                      *acceptance-testing* *regression-testing*
                      *performance-testing* *security-testing* *fuzz-testing*))
    (relate test :implements *testing-phase*))

  ;; CI/CD pipeline
  (relate *continuous-delivery*   :depends-on *continuous-integration*)
  (relate *continuous-deployment* :depends-on *continuous-delivery*)
  (relate *continuous-integration* :depends-on *unit-testing*)

  ;; DevOps depends on VCS
  (relate *continuous-integration* :depends-on *git-vcs*)
  (relate *infrastructure-as-code* :depends-on *configuration-management*)

  ;; Containerization in DevOps
  (relate *containerization-devops* :depends-on *containerization-concept*)
  (relate *orchestration-concept*   :depends-on *containerization-devops*)
  (relate *site-reliability-engineering* :depends-on *monitoring-observability*)

  ;; VCS practices
  (relate *branching-strategy*      :depends-on *git-vcs*)
  (relate *merge-conflict-resolution* :depends-on *git-vcs*)
  (relate *code-review-practice*    :depends-on *git-vcs*)
  (relate *semantic-versioning*     :depends-on *git-vcs*))

;;; ===========================================================================
;;; Threats edges
;;; ===========================================================================

(defun relate-threats ()
  "Create edges for threat relationships."
  ;; Kill chain phase sequence
  (relate *reconnaissance-phase*      :input-to *weaponization-phase*)
  (relate *weaponization-phase*       :input-to *delivery-phase*)
  (relate *delivery-phase*            :input-to *exploitation-phase*)
  (relate *exploitation-phase*        :input-to *installation-phase*)
  (relate *installation-phase*        :input-to *command-and-control-phase*)
  (relate *command-and-control-phase* :input-to *actions-on-objectives-phase*)

  ;; Threat actors use attack vectors
  (relate *nation-state-actor*        :targets *zero-day-exploit-vector*)
  (relate *nation-state-actor*        :targets *supply-chain-attack*)
  (relate *advanced-persistent-threat* :targets *lateral-movement-concept*)
  (relate *cybercriminal-group*       :targets *phishing-vector*)
  (relate *cybercriminal-group*       :targets *credential-stuffing-vector*)
  (relate *hacktivist-actor*          :targets *social-engineering-vector*)
  (relate *insider-threat*            :targets *privilege-escalation-vector*)
  (relate *script-kiddie*             :targets *drive-by-download*)

  ;; Malware uses delivery vectors
  (relate *ransomware*          :communicates-via *phishing-vector*)
  (relate *trojan-horse-malware* :communicates-via *drive-by-download*)
  (relate *botnet-malware*      :communicates-via *command-and-control-phase*)
  (relate *rootkit-malware*     :implements *persistence-mechanism*)
  (relate *fileless-malware*    :implements *living-off-the-land*)
  (relate *computer-worm*       :exploits *zero-day-exploit-vector*)
  (relate *spyware-malware*     :implements *data-exfiltration-concept*)
  (relate *keylogger-malware*   :implements *data-exfiltration-concept*)

  ;; Post-exploitation techniques
  (relate *lateral-movement-concept* :depends-on *privilege-escalation-vector*)
  (relate *data-exfiltration-concept* :depends-on *lateral-movement-concept*)
  (relate *persistence-mechanism*    :depends-on *exploitation-phase*))

;;; ===========================================================================
;;; Network security edges
;;; ===========================================================================

(defun relate-network-security ()
  "Create edges for network security relationships."
  ;; Firewalls defend networks
  (dolist (fw (list *packet-filter-firewall* *stateful-firewall*
                    *next-gen-firewall* *host-based-firewall*))
    (relate fw :defends *osi-network-layer*))
  (relate *web-application-firewall* :defends *osi-application-layer*)

  ;; Firewall evolution
  (relate *stateful-firewall*  :successor-to *packet-filter-firewall*)
  (relate *next-gen-firewall*  :successor-to *stateful-firewall*)

  ;; IDS/IPS detects attacks
  (relate *network-ids* :detects *syn-flood-attack*)
  (relate *network-ids* :detects *arp-spoofing-attack*)
  (relate *network-ips* :mitigates *syn-flood-attack*)
  (relate *network-ips* :mitigates *ddos-amplification-attack*)
  (relate *host-ids*    :detects *packet-sniffing-attack*)
  (relate *host-ips*    :mitigates *packet-sniffing-attack*)

  ;; VPN encrypts network traffic
  (relate *ipsec-vpn*       :encrypts *ipv4-addressing*)
  (relate *ssl-tls-vpn*     :depends-on *tls-protocol*)
  (relate *wireguard-vpn*   :implements *wireguard-protocol*)
  (relate *openvpn-technology* :depends-on *tls-protocol*)
  (relate *wireguard-vpn*   :successor-to *ipsec-vpn*)

  ;; Network attacks target specific layers
  (relate *syn-flood-attack*        :operates-at *osi-transport-layer*)
  (relate *ddos-amplification-attack* :operates-at *osi-network-layer*)
  (relate *application-layer-ddos*  :operates-at *osi-application-layer*)
  (relate *arp-spoofing-attack*     :operates-at *osi-data-link-layer*)
  (relate *dns-spoofing-attack*     :exploits *dns-protocol*)
  (relate *bgp-hijacking-attack*    :exploits *bgp-protocol*)
  (relate *vlan-hopping-attack*     :exploits *vlan-concept*)
  (relate *ssl-stripping-attack*    :exploits *tls-protocol*)
  (relate *man-in-the-middle-vector* :exploits *arp-spoofing-attack*)

  ;; Network security concepts
  (relate *network-segmentation* :mitigates *lateral-movement-concept*)
  (relate *dmz-concept*          :implements *network-segmentation*)
  (relate *dns-security*         :mitigates *dns-spoofing-attack*)
  (relate *honeypot-concept*     :detects *reconnaissance-phase*)
  (relate *wireless-security*    :defends *wifi-standard*)
  (relate *sdn-security*         :depends-on *sdn-concept*))

;;; ===========================================================================
;;; Application security edges
;;; ===========================================================================

(defun relate-application-security ()
  "Create edges for application security relationships."
  ;; Injection types classified by OWASP
  (dolist (inj (list *sql-injection* *command-injection*
                     *ldap-injection* *nosql-injection* *xpath-injection*))
    (relate *owasp-injection* :classifies inj))

  ;; XSS types classified
  (dolist (xss (list *reflected-xss* *stored-xss* *dom-based-xss*))
    (relate *owasp-injection* :classifies xss))

  ;; Auth vulnerabilities classified
  (relate *owasp-auth-failures* :classifies *broken-authentication*)
  (relate *owasp-auth-failures* :classifies *session-hijacking-vuln*)
  (relate *owasp-broken-access-control* :classifies *csrf-vulnerability*)
  (relate *owasp-integrity-failures* :classifies *insecure-deserialization*)
  (relate *owasp-cryptographic-failures* :classifies *ssl-stripping-attack*)

  ;; Controls mitigate vulnerabilities
  (relate *input-validation-control* :mitigates *sql-injection*)
  (relate *input-validation-control* :mitigates *command-injection*)
  (relate *output-encoding-control*  :mitigates *reflected-xss*)
  (relate *output-encoding-control*  :mitigates *stored-xss*)
  (relate *content-security-policy*  :mitigates *dom-based-xss*)
  (relate *parameterized-queries*    :mitigates *sql-injection*)
  (relate *secure-session-management* :mitigates *session-hijacking-vuln*)

  ;; Security testing tools
  (relate *sast-tool* :detects *sql-injection*)
  (relate *dast-tool* :detects *reflected-xss*)
  (relate *sca-tool*  :detects *owasp-vulnerable-components*)

  ;; Secure coding practices mitigate broad categories
  (relate *least-privilege-coding*  :mitigates *owasp-broken-access-control*)
  (relate *defense-in-depth-coding* :mitigates *owasp-insecure-design*)
  (relate *secure-defaults*         :mitigates *owasp-security-misconfiguration*)
  (relate *fail-secure-principle*   :mitigates *owasp-insecure-design*))

;;; ===========================================================================
;;; System security edges
;;; ===========================================================================

(defun relate-system-security ()
  "Create edges for system security relationships."
  ;; Access control models implement security policies
  (relate *rbac-model* :implements *least-privilege-policy*)
  (relate *mac-model*  :implements *bell-lapadula-model*)
  (relate *abac-model* :successor-to *rbac-model*)
  (relate *rbac-model* :successor-to *dac-model*)

  ;; Hardening mitigates vulnerability classes
  (relate *patch-management*       :patches *buffer-overflow-vuln*)
  (relate *patch-management*       :patches *use-after-free-vuln*)
  (relate *patch-management*       :patches *integer-overflow-vuln*)
  (relate *os-hardening*           :mitigates *configuration-vuln*)
  (relate *security-baseline*      :mitigates *configuration-vuln*)
  (relate *application-whitelisting* :mitigates *trojan-horse-malware*)
  (relate *endpoint-protection*    :mitigates *computer-virus*)
  (relate *endpoint-protection*    :mitigates *ransomware*)
  (relate *secure-boot-concept*    :mitigates *rootkit-malware*)

  ;; Isolation mechanisms defend systems
  (relate *process-sandboxing*       :mitigates *privilege-escalation-exploit*)
  (relate *virtualization-isolation* :mitigates *kernel-exploit-escalation*)
  (relate *container-isolation*      :depends-on *containerization-concept*)
  (relate *network-isolation*        :mitigates *lateral-movement-concept*)

  ;; Hardware security
  (relate *hardware-security-module* :implements *root-of-trust*)
  (relate *tpm-concept*             :implements *secure-boot-concept*)

  ;; Privilege escalation exploits vulnerabilities
  (relate *vertical-privilege-escalation* :exploits *buffer-overflow-vuln*)
  (relate *kernel-exploit-escalation*     :exploits *use-after-free-vuln*)

  ;; Policies implement defense in depth
  (relate *separation-of-duties*  :implements *defense-in-depth-policy*)
  (relate *least-privilege-policy* :implements *defense-in-depth-policy*)
  (relate *need-to-know-principle* :depends-on *least-privilege-policy*))

;;; ===========================================================================
;;; Defensive security edges
;;; ===========================================================================

(defun relate-defensive-security ()
  "Create edges for defensive security relationships."
  ;; Incident response phase sequence
  (relate *ir-preparation*       :input-to *ir-detection-analysis*)
  (relate *ir-detection-analysis* :input-to *ir-containment*)
  (relate *ir-containment*       :input-to *ir-eradication*)
  (relate *ir-eradication*       :input-to *ir-recovery*)
  (relate *ir-recovery*          :input-to *ir-lessons-learned*)
  (relate *ir-lessons-learned*   :input-to *ir-preparation*)

  ;; SIEM supports detection and analysis
  (relate *siem-platform*    :implements *ir-detection-analysis*)
  (relate *log-correlation*  :depends-on *siem-platform*)
  (relate *security-analytics* :depends-on *siem-platform*)
  (relate *soar-platform*    :depends-on *siem-platform*)
  (relate *threat-hunting-concept* :depends-on *siem-platform*)

  ;; SOC tier escalation
  (relate *soc-analyst-tier2* :layer-above *soc-analyst-tier1*)
  (relate *soc-analyst-tier3* :layer-above *soc-analyst-tier2*)
  (relate *soc-manager-role* :layer-above *soc-analyst-tier3*)
  (relate *incident-commander-role* :depends-on *ir-containment*)

  ;; Forensics types used in eradication
  (dolist (f (list *disk-forensics* *memory-forensics*
                   *network-forensics-analysis* *mobile-forensics*))
    (relate f :implements *ir-eradication*))
  (relate *forensic-timeline-analysis* :depends-on *disk-forensics*)
  (relate *chain-of-custody* :depends-on *disk-forensics*)

  ;; Threat intelligence feeds detection
  (relate *tactical-threat-intel*     :input-to *siem-platform*)
  (relate *operational-threat-intel*  :input-to *siem-platform*)
  (relate *indicator-of-compromise*   :input-to *siem-platform*)
  (relate *threat-intelligence-platform* :depends-on *indicator-of-compromise*)
  (relate *strategic-threat-intel*    :input-to *risk-assessment-concept*)

  ;; Monitoring techniques feed SIEM
  (dolist (mon (list *network-traffic-monitoring* *endpoint-monitoring*
                     *user-behavior-analytics* *cloud-security-monitoring*))
    (relate mon :input-to *siem-platform*))

  ;; Log sources feed monitoring
  (relate *firewall-logs*       :input-to *network-traffic-monitoring*)
  (relate *authentication-logs* :input-to *user-behavior-analytics*)
  (relate *application-logs*    :input-to *siem-platform*)
  (relate *dns-query-logs*      :input-to *network-traffic-monitoring*)

  ;; Detection techniques
  (relate *signature-based-detection* :detects *computer-virus*)
  (relate *anomaly-based-detection*   :detects *insider-threat*)
  (relate *anomaly-based-detection*   :detects *fileless-malware*)
  (relate *heuristic-detection*       :detects *computer-worm*)
  (relate *ml-based-detection*        :successor-to *signature-based-detection*))

;;; ===========================================================================
;;; Offensive security edges
;;; ===========================================================================

(defun relate-offensive-security ()
  "Create edges for offensive security relationships."
  ;; Pentest phase sequence
  (relate *pentest-planning*          :input-to *pentest-reconnaissance*)
  (relate *pentest-reconnaissance*    :input-to *pentest-exploitation*)
  (relate *pentest-exploitation*      :input-to *pentest-post-exploitation*)
  (relate *pentest-post-exploitation* :input-to *pentest-reporting*)

  ;; Red team techniques map to pentest phases
  (relate *social-engineering-pentest* :implements *pentest-reconnaissance*)
  (relate *adversary-emulation*       :implements *pentest-exploitation*)
  (relate *assumed-breach-testing*    :implements *pentest-post-exploitation*)
  (relate *purple-team-exercise*     :depends-on *red-team-operation*)

  ;; Assessment types target specific areas
  (relate *network-vulnerability-scan* :depends-on *network-scanner-tool*)
  (relate *web-application-assessment* :depends-on *dast-tool*)
  (relate *code-review-assessment*     :depends-on *sast-tool*)

  ;; Tools used in phases
  (relate *network-scanner-tool*      :implements *pentest-reconnaissance*)
  (relate *vulnerability-scanner-tool* :implements *pentest-reconnaissance*)
  (relate *exploitation-framework-tool* :implements *pentest-exploitation*)
  (relate *password-cracking-tool*    :implements *pentest-post-exploitation*)
  (relate *packet-capture-tool*       :implements *pentest-reconnaissance*)
  (relate *osint-tool*                :implements *pentest-reconnaissance*)

  ;; Exploit categories target vulnerability classes
  (relate *memory-corruption-exploit*     :exploits *buffer-overflow-vuln*)
  (relate *memory-corruption-exploit*     :exploits *use-after-free-vuln*)
  (relate *web-exploit-category*          :exploits *sql-injection*)
  (relate *web-exploit-category*          :exploits *reflected-xss*)
  (relate *privilege-escalation-exploit*  :exploits *kernel-exploit-escalation*)
  (relate *authentication-bypass-exploit* :exploits *broken-authentication*)
  (relate *supply-chain-exploit*          :exploits *owasp-vulnerable-components*)

  ;; Bug bounty process
  (relate *responsible-disclosure*     :input-to *bug-bounty-program*)
  (relate *vulnerability-reward-program* :depends-on *bug-bounty-program*))

;;; ===========================================================================
;;; Identity and access edges
;;; ===========================================================================

(defun relate-identity-access ()
  "Create edges for identity and access relationships."
  ;; MFA combines multiple factor types
  (dolist (auth (list *password-authentication* *passphrase-authentication*))
    (relate auth :authenticates *mfa-concept*))
  (dolist (auth (list *hardware-token-auth* *software-token-auth*
                      *smart-card-auth* *fido2-webauthn*))
    (relate auth :authenticates *mfa-concept*))
  (dolist (auth (list *fingerprint-auth* *facial-recognition-auth*
                      *iris-recognition-auth* *voice-recognition-auth*))
    (relate auth :authenticates *mfa-concept*))

  ;; FIDO2 succeeds password-based
  (relate *fido2-webauthn* :successor-to *password-authentication*)

  ;; Push notification auth improvements
  (relate *push-notification-auth* :successor-to *sms-verification*)

  ;; Federation protocols implement SSO
  (relate *saml-protocol*      :implements *sso-concept*)
  (relate *oidc-federation*    :implements *sso-concept*)
  (relate *kerberos-federation* :implements *sso-concept*)

  ;; OIDC succeeds SAML for modern apps
  (relate *oidc-federation* :successor-to *saml-protocol*)

  ;; OpenID Connect depends on OAuth 2.0
  (relate *openid-connect* :depends-on *oauth2-framework*)
  (relate *oidc-federation* :depends-on *openid-connect*)

  ;; Identity provider hosts auth
  (relate *identity-provider-concept* :authenticates *sso-concept*)
  (relate *directory-service*         :depends-on *identity-provider-concept*)

  ;; Kerberos federation uses Kerberos protocol
  (relate *kerberos-federation* :depends-on *kerberos-protocol*)
  (relate *radius-protocol*     :authenticates *network-access-control*)

  ;; Zero trust architecture
  (relate *zero-trust-network-access* :implements *zero-trust-architecture*)
  (relate *continuous-verification*   :implements *zero-trust-architecture*)
  (relate *microsegmentation-zt*      :implements *zero-trust-architecture*)
  (relate *device-trust*              :implements *zero-trust-architecture*)

  ;; Zero trust depends on strong auth
  (relate *zero-trust-architecture* :depends-on *mfa-concept*)
  (relate *zero-trust-network-access* :successor-to *ipsec-vpn*))

;;; ===========================================================================
;;; Security frameworks edges
;;; ===========================================================================

(defun relate-security-frameworks ()
  "Create edges for security frameworks relationships."
  ;; NIST CSF function sequence
  (relate *nist-identify* :input-to *nist-protect*)
  (relate *nist-protect*  :input-to *nist-detect*)
  (relate *nist-detect*   :input-to *nist-respond*)
  (relate *nist-respond*  :input-to *nist-recover*)

  ;; NIST functions classify capabilities
  (relate *nist-identify* :classifies *risk-assessment-concept*)
  (relate *nist-protect*  :classifies *rbac-model*)
  (relate *nist-protect*  :classifies *aes-cipher*)
  (relate *nist-detect*   :classifies *siem-platform*)
  (relate *nist-detect*   :classifies *network-ids*)
  (relate *nist-respond*  :classifies *ir-containment*)
  (relate *nist-recover*  :classifies *ir-recovery*)

  ;; MITRE ATT&CK tactics classify threat techniques
  (relate *mitre-reconnaissance*      :classifies *reconnaissance-phase*)
  (relate *mitre-reconnaissance*      :classifies *osint-tool*)
  (relate *mitre-initial-access*      :classifies *phishing-vector*)
  (relate *mitre-initial-access*      :classifies *drive-by-download*)
  (relate *mitre-execution*           :classifies *exploitation-phase*)
  (relate *mitre-persistence*         :classifies *persistence-mechanism*)
  (relate *mitre-persistence*         :classifies *rootkit-malware*)
  (relate *mitre-privilege-escalation* :classifies *privilege-escalation-vector*)
  (relate *mitre-privilege-escalation* :classifies *kernel-exploit-escalation*)
  (relate *mitre-defense-evasion*     :classifies *fileless-malware*)
  (relate *mitre-defense-evasion*     :classifies *living-off-the-land*)
  (relate *mitre-credential-access*   :classifies *credential-stuffing-vector*)
  (relate *mitre-credential-access*   :classifies *password-cracking-tool*)
  (relate *mitre-discovery*           :classifies *network-scanner-tool*)
  (relate *mitre-lateral-movement*    :classifies *lateral-movement-concept*)
  (relate *mitre-collection*          :classifies *keylogger-malware*)
  (relate *mitre-command-and-control* :classifies *command-and-control-phase*)
  (relate *mitre-command-and-control* :classifies *botnet-malware*)
  (relate *mitre-exfiltration*        :classifies *data-exfiltration-concept*)
  (relate *mitre-impact*              :classifies *ransomware*)
  (relate *mitre-impact*              :classifies *syn-flood-attack*)

  ;; CIS controls implement NIST functions
  (relate *cis-inventory-control*       :implements *nist-identify*)
  (relate *cis-software-inventory*      :implements *nist-identify*)
  (relate *cis-data-protection*         :implements *nist-protect*)
  (relate *cis-secure-configuration*    :implements *nist-protect*)
  (relate *cis-account-management*      :implements *nist-protect*)
  (relate *cis-access-control-management* :implements *nist-protect*)

  ;; Compliance standards require frameworks
  (dolist (std (list *pci-dss-standard* *hipaa-standard* *gdpr-standard*
                     *sox-standard* *iso-27001-standard* *fedramp-standard*))
    (relate std :depends-on *nist-identify*))

  ;; Maturity models
  (relate *cmmc-model*  :depends-on *nist-protect*)
  (relate *nist-csf-tiers* :classifies *capability-maturity-model*)

  ;; Audit types
  (relate *soc2-audit*   :depends-on *external-audit*)
  (relate *gap-analysis* :input-to *risk-treatment*)

  ;; Risk management
  (relate *risk-assessment-concept* :input-to *risk-treatment*)
  (relate *threat-modeling-concept* :input-to *risk-assessment-concept*)
  (relate *business-continuity*     :depends-on *risk-treatment*)
  (relate *security-metrics*        :input-to *risk-assessment-concept*))

;;; ===========================================================================
;;; Cross-subdomain edges (within computation)
;;; ===========================================================================

(defun relate-cross-computation ()
  "Create edges linking concepts across computation subdomains."
  ;; Cryptographic protocols implement network protocols
  (relate *tls-1-3-protocol* :implements *tls-protocol*)
  (relate *ssh-protocol-crypto* :implements *ssh-protocol*)
  (relate *ipsec-protocol*   :implements *ipsec-vpn*)

  ;; Databases run on operating systems
  (relate *postgresql-db* :runs-on *linux-kernel*)
  (relate *sql-server-db* :runs-on *windows-nt-kernel*)

  ;; Security testing integrates with SDLC
  (relate *security-testing* :implements *testing-phase*)
  (relate *sast-tool*        :implements *implementation-phase*)
  (relate *dast-tool*        :implements *testing-phase*)
  (relate *fuzz-testing*     :detects *buffer-overflow-vuln*)

  ;; DevOps security integration
  (relate *continuous-integration* :depends-on *sast-tool*)
  (relate *containerization-devops* :depends-on *container-isolation*)
  (relate *orchestration-concept*   :depends-on *caas-model*)

  ;; Network devices defended by firewalls
  (relate *next-gen-firewall* :defends *router-device*)
  (relate *web-application-firewall* :mitigates *sql-injection*)
  (relate *web-application-firewall* :mitigates *reflected-xss*)

  ;; Application security relates to programming
  (relate *sql-injection* :exploits *sql-language-concept*)
  (relate *parameterized-queries* :implements *sql-language-concept*)

  ;; Access control in operating systems
  (relate *dac-model* :implements *linux-kernel*)
  (relate *mac-model* :implements *seL4-kernel*)
  (relate *rbac-model* :implements *linux-kernel*)

  ;; Log sources from network devices
  (relate *firewall-logs* :output-of *next-gen-firewall*)
  (relate *dns-query-logs* :output-of *dns-protocol*)
  (relate *authentication-logs* :output-of *directory-service*)

  ;; Monitoring detects threats
  (relate *endpoint-monitoring*        :detects *ransomware*)
  (relate *network-traffic-monitoring* :detects *botnet-malware*)
  (relate *user-behavior-analytics*    :detects *insider-threat*)

  ;; Framework assessments use offensive tools
  (relate *red-team-operation* :implements *adversary-emulation*)
  (relate *adversary-emulation* :depends-on *mitre-initial-access*)

  ;; Bcrypt for password storage
  (relate *bcrypt-hash* :implements *password-authentication*)

  ;; Zero trust and network security
  (relate *microsegmentation-zt* :implements *network-segmentation*)
  (relate *zero-trust-network-access* :depends-on *identity-provider-concept*)

  ;; Compliance drives security practices
  (relate *pci-dss-standard*  :depends-on *aes-cipher*)
  (relate *hipaa-standard*    :depends-on *rbac-model*)
  (relate *gdpr-standard*     :depends-on *cis-data-protection*))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-computation ()
  "Initialize the computation domain: define computation relations, register all
nodes, and create all edges. Must be called AFTER initialize-biology."
  ;; 1. Define computation-specific relation types
  (define-computation-relations)

  ;; 2. Register all computation nodes
  (register-all-architecture-nodes)
  (register-all-operating-systems-nodes)
  (register-all-networking-nodes)
  (register-all-programming-nodes)
  (register-all-databases-nodes)
  (register-all-distributed-systems-nodes)
  (register-all-cryptography-nodes)
  (register-all-software-engineering-nodes)
  (register-all-threats-nodes)
  (register-all-network-security-nodes)
  (register-all-application-security-nodes)
  (register-all-system-security-nodes)
  (register-all-defensive-security-nodes)
  (register-all-offensive-security-nodes)
  (register-all-identity-access-nodes)
  (register-all-security-frameworks-nodes)

  ;; 3. Create all computation edges
  (relate-architecture)
  (relate-operating-systems)
  (relate-networking)
  (relate-programming)
  (relate-databases)
  (relate-distributed-systems)
  (relate-cryptography)
  (relate-software-engineering)
  (relate-threats)
  (relate-network-security)
  (relate-application-security)
  (relate-system-security)
  (relate-defensive-security)
  (relate-offensive-security)
  (relate-identity-access)
  (relate-security-frameworks)

  ;; 4. Cross-subdomain edges (within computation)
  (relate-cross-computation)

  ;; Report
  (format t "~&Computation domain initialized: ~A~%" *ontology*)
  *ontology*)

