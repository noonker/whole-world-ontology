;;;; system-security.lisp — Access control, hardening, sandboxing, privilege escalation

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Access Control Models
;;; ===========================================================================

(defnode *dac-model* access-control-model
  :name "Discretionary Access Control"
  :description "An access control model where resource owners have discretion to grant or
revoke access to their resources, typically through access control lists or permission bits.
DAC is the standard model in most operating systems including Unix and Windows file systems.
Its weakness is that users can propagate permissions without central oversight, making it
insufficient for environments requiring mandatory information flow control.")

(defnode *mac-model* access-control-model
  :name "Mandatory Access Control"
  :description "An access control model where a central authority enforces access policies based
on security labels assigned to subjects and objects, and no user can override these policies.
MAC implementations include SELinux, AppArmor, and Windows Mandatory Integrity Control,
enforcing models such as Bell-LaPadula for confidentiality and Biba for integrity. MAC
is required in military and government classified information systems.")

(defnode *rbac-model* access-control-model
  :name "Role-Based Access Control"
  :description "An access control model that assigns permissions to roles rather than individual
users, with users acquiring permissions through role membership. RBAC simplifies
administration in large organizations by aligning access rights with job functions and
supporting separation of duties through mutually exclusive roles. It is the dominant
enterprise access control model, implemented in Active Directory, cloud IAM services, and
application frameworks.")

(defnode *abac-model* access-control-model
  :name "Attribute-Based Access Control"
  :description "An access control model that evaluates policies against attributes of the
subject, resource, action, and environment to make access decisions. ABAC enables fine-
grained, context-aware authorization that can consider factors such as time, location,
risk level, and data classification. XACML provides a standard policy language for ABAC,
and it forms the basis of modern cloud IAM conditional access policies.")

(defnode *capability-based-security* access-control-model
  :name "Capability-Based Security"
  :description "An access control approach where access rights are represented as unforgeable
tokens that both designate a resource and authorize access to it. Capability-based
systems enforce the principle of least privilege by design, as processes can only access
resources for which they hold capabilities. This model underlies POSIX capabilities,
WebAssembly's security model, and capability-based operating systems such as seL4.")

(defnode *bell-lapadula-model* access-control-model
  :name "Bell-LaPadula Model"
  :description "A formal state machine model for enforcing information confidentiality in
multi-level security systems, based on the principles of no-read-up and no-write-down.
The Bell-LaPadula model prevents information flow from higher to lower classification
levels, forming the theoretical foundation for MAC in military systems. It was developed
at MITRE Corporation in 1973 and remains influential in government security architecture.")

;;; ===========================================================================
;;; Section 2: System Hardening
;;; ===========================================================================

(defnode *os-hardening* system-hardening-concept
  :name "OS Hardening"
  :description "The process of reducing the attack surface of an operating system by removing
unnecessary services, applying patches, configuring security settings, and enabling
security features such as ASLR, DEP, and secure boot. OS hardening follows benchmarks
published by CIS, DISA STIGs, and vendor security guides. Automated hardening tools
enforce and verify compliance with hardening baselines across enterprise deployments.")

(defnode *patch-management* system-hardening-concept
  :name "Patch Management"
  :description "The systematic process of identifying, acquiring, testing, and deploying
software updates to remediate security vulnerabilities across an organization's systems.
Effective patch management requires vulnerability scanning, risk-based prioritization,
testing in staging environments, and automated deployment with rollback capabilities.
Unpatched vulnerabilities are among the most common attack vectors, with exploitation
often occurring within days of patch release.")

(defnode *security-baseline* system-hardening-concept
  :name "Security Baseline"
  :description "A standardized minimum security configuration for systems based on
organizational requirements, compliance mandates, and industry best practices. Security
baselines define required configurations for operating systems, applications, and network
devices, typically derived from CIS Benchmarks or DISA STIGs. Automated compliance
scanning tools continuously verify systems against baseline configurations and report
deviations.")

(defnode *endpoint-protection* system-hardening-concept
  :name "Endpoint Protection"
  :description "A security solution that protects endpoint devices through integrated
capabilities including antimalware, host firewall, device control, and application control.
Modern Endpoint Protection Platforms combine signature-based detection with behavioral
analysis, machine learning, and exploit prevention. Next-generation EPP and Endpoint
Detection and Response platforms provide real-time threat detection, investigation, and
automated response capabilities.")

(defnode *secure-boot-concept* system-hardening-concept
  :name "Secure Boot"
  :description "A UEFI firmware security feature that validates the digital signatures of
bootloaders and operating system kernels before execution, preventing boot-time rootkits
and unauthorized operating system modifications. Secure boot maintains a database of
trusted signing keys and rejects code signed by unauthorized parties. It forms part of
the trusted boot chain that extends trust from hardware through firmware to the operating
system kernel.")

(defnode *application-whitelisting* system-hardening-concept
  :name "Application Whitelisting"
  :description "A security control that permits only pre-approved applications to execute on
a system, blocking all unauthorized executables, scripts, and libraries. Application
whitelisting provides strong protection against malware, zero-day exploits, and
unauthorized software installation. Tools such as AppLocker, WDAC, and Linux fapolicyd
enforce whitelisting policies based on file paths, hashes, publisher certificates, or
file attributes.")

;;; ===========================================================================
;;; Section 3: Isolation Mechanisms
;;; ===========================================================================

(defnode *process-sandboxing* isolation-mechanism
  :name "Process Sandboxing"
  :description "An isolation technique that restricts a process's access to system resources
by confining it within a controlled environment with limited permissions. Modern browsers
use multi-process sandboxing with seccomp-BPF on Linux and restricted tokens on Windows
to contain web content exploitation. Sandboxing is a critical defense-in-depth layer that
limits the impact of vulnerability exploitation in exposed applications.")

(defnode *virtualization-isolation* isolation-mechanism
  :name "Virtualization"
  :description "The use of hypervisors to create isolated virtual machines that share physical
hardware while maintaining strong security boundaries between workloads. Type-1 hypervisors
such as Xen, KVM, and ESXi provide hardware-enforced isolation through CPU virtualization
extensions. Virtual machine escape vulnerabilities are rare but represent critical security
concerns, motivating defense-in-depth with additional isolation layers.")

(defnode *container-isolation* isolation-mechanism
  :name "Container Isolation"
  :description "Operating system-level isolation using Linux namespaces, cgroups, and seccomp
profiles to separate containerized applications while sharing the host kernel. Containers
provide weaker isolation than virtual machines because they share the kernel attack surface,
motivating hardening through read-only file systems, capability dropping, and non-root
execution. Kata Containers and gVisor provide enhanced isolation by adding virtualization
or system call interception layers.")

(defnode *network-isolation* isolation-mechanism
  :name "Network Isolation"
  :description "The separation of network traffic and resources into distinct security zones
using physical or logical boundaries to prevent unauthorized communication. Network
isolation encompasses air-gapped networks, VLANs, network policies in container
orchestration, and cloud security groups. It is a fundamental control for protecting
sensitive systems and limiting lateral movement after initial compromise.")

(defnode *hardware-security-module* isolation-mechanism
  :name "Hardware Security Module"
  :description "A physical device that safeguards cryptographic keys and performs cryptographic
operations in a tamper-resistant hardware boundary. HSMs provide the highest level of key
protection, certified to FIPS 140-2 Level 3 or 4, ensuring keys never leave the secure
hardware in plaintext. They are used to protect certificate authority root keys, payment
processing operations, database encryption keys, and code signing credentials.")

(defnode *tpm-concept* isolation-mechanism
  :name "Trusted Platform Module"
  :description "A dedicated hardware chip that provides secure generation and storage of
cryptographic keys, platform integrity measurement through PCR registers, and sealed storage
tied to system configuration. TPM 2.0 is required by Windows 11 and supports measured boot,
disk encryption key protection through BitLocker, and remote attestation. It serves as the
hardware root of trust for platform security and integrity verification.")

;;; ===========================================================================
;;; Section 4: Privilege Escalation Types
;;; ===========================================================================

(defnode *vertical-privilege-escalation* privilege-escalation-type
  :name "Vertical Privilege Escalation"
  :description "An attack that elevates a user's access from a lower privilege level to a
higher one, typically from standard user to administrator or system-level access. Vertical
escalation exploits vulnerabilities in setuid binaries, kernel drivers, service
configurations, or access control mechanisms to gain unauthorized elevated privileges. It
is a critical step in most attack chains because administrative access enables persistence,
credential harvesting, and access to all system resources.")

(defnode *horizontal-privilege-escalation* privilege-escalation-type
  :name "Horizontal Privilege Escalation"
  :description "An attack that gains access to resources or functionality belonging to another
user at the same privilege level, typically by manipulating user identifiers or session
tokens. Horizontal escalation exploits insecure direct object references, parameter
tampering, and broken access control to access other users' data or accounts. It is common
in multi-tenant web applications where user isolation depends on application-level controls.")

(defnode *kernel-exploit-escalation* privilege-escalation-type
  :name "Kernel Privilege Escalation"
  :description "Exploitation of vulnerabilities in the operating system kernel to gain the
highest system privilege level, typically root or SYSTEM access. Kernel exploits target
vulnerabilities in system calls, device drivers, memory management, and kernel data
structures. They are particularly valuable to attackers because kernel access bypasses all
user-space security controls and enables complete system compromise including rootkit
installation.")

;;; ===========================================================================
;;; Section 5: Vulnerability Classes
;;; ===========================================================================

(defnode *buffer-overflow-vuln* vulnerability-class
  :name "Buffer Overflow"
  :description "A vulnerability where a program writes data beyond the boundaries of an
allocated memory buffer, potentially overwriting adjacent memory containing control data
such as return addresses, function pointers, or heap metadata. Stack-based and heap-based
buffer overflows can enable arbitrary code execution and have been the most exploited
vulnerability class in systems software. Mitigations include stack canaries, ASLR, DEP,
and memory-safe programming languages.")

(defnode *use-after-free-vuln* vulnerability-class
  :name "Use-After-Free"
  :description "A memory corruption vulnerability where a program continues to use a pointer
after the referenced memory has been freed, potentially leading to arbitrary code execution
when the freed memory is reallocated and attacker-controlled data is written to it.
Use-after-free vulnerabilities are prevalent in complex C and C++ applications, particularly
browsers and operating system kernels. They are the leading vulnerability class in modern
browser exploitation.")

(defnode *race-condition-vuln* vulnerability-class
  :name "Race Condition"
  :description "A vulnerability arising from the timing dependency between multiple processes
or threads accessing shared resources, where the outcome depends on the non-deterministic
order of execution. Time-of-check-to-time-of-use vulnerabilities are a common class where
a security check and a subsequent resource use can be separated by attacker manipulation.
Race conditions in file operations, permission checks, and authentication can lead to
privilege escalation and data corruption.")

(defnode *integer-overflow-vuln* vulnerability-class
  :name "Integer Overflow"
  :description "A vulnerability where an arithmetic operation produces a value that exceeds the
maximum representable value for the integer type, wrapping around to an unexpected value.
Integer overflows can lead to undersized buffer allocations followed by buffer overflows,
incorrect security checks, and logic errors. They are particularly dangerous in size
calculations for memory allocation and loop bounds in C and C++ programs.")

(defnode *configuration-vuln* vulnerability-class
  :name "Security Misconfiguration"
  :description "A vulnerability class arising from insecure system configuration rather than
code defects, including default credentials, unnecessary open ports, excessive permissions,
missing security headers, and verbose error messages. Misconfiguration vulnerabilities
are pervasive across all technology layers and are often exploitable without sophisticated
tools. Automated configuration scanning and infrastructure-as-code with security review
are essential countermeasures.")

;;; ===========================================================================
;;; Section 6: Security Policy Concepts
;;; ===========================================================================

(defnode *separation-of-duties* security-policy-concept
  :name "Separation of Duties"
  :description "A security principle requiring multiple individuals to complete a sensitive
operation, preventing any single person from having sufficient access to commit fraud or
cause significant damage undetected. Separation of duties is implemented through role-based
access control with mutually exclusive roles, dual authorization requirements, and
segregated environments. It is a fundamental control in financial systems, change management,
and privileged access governance.")

(defnode *least-privilege-policy* security-policy-concept
  :name "Least Privilege"
  :description "A security principle dictating that every subject should be granted only the
minimum permissions necessary to perform its authorized functions and no more. Least
privilege applies to user accounts, service accounts, API tokens, network access, and
database permissions. Implementation requires regular access reviews, just-in-time privilege
elevation, and automated deprovisioning of unnecessary access rights.")

(defnode *defense-in-depth-policy* security-policy-concept
  :name "Defense in Depth"
  :description "A security strategy that deploys multiple layers of defensive controls so that
the failure of any single layer does not result in system compromise. Defense in depth
encompasses network perimeter controls, network segmentation, host-based security, application
security, data encryption, and monitoring. The layered approach assumes that any individual
control may fail and ensures that residual risk is addressed by complementary controls.")

(defnode *need-to-know-principle* security-policy-concept
  :name "Need-to-Know Principle"
  :description "A security principle restricting access to sensitive information to only those
individuals who require it for their specific duties, even if they possess the appropriate
security clearance level. Need-to-know compartmentalizes information to limit the impact
of insider threats and compromised accounts. It is enforced through fine-grained access
controls, data classification, and information compartmentalization in both military and
commercial contexts.")

(defnode *security-by-design* security-policy-concept
  :name "Security by Design"
  :description "An approach to systems development that integrates security considerations from
the earliest design phases rather than attempting to add security after implementation.
Security by design incorporates threat modeling, security requirements, secure architecture
patterns, and security testing throughout the development lifecycle. It is mandated by
regulations such as GDPR and is increasingly recognized as more effective and less costly
than retrofitting security.")
