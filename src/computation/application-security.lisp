;;;; application-security.lisp — OWASP Top 10, injection, XSS, CSRF, WAF, secure coding

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: OWASP Top 10 Categories (2021)
;;; ===========================================================================

(defnode *owasp-broken-access-control* owasp-category
  :name "A01: Broken Access Control"
  :description "The number one risk in the OWASP Top 10 2021, encompassing failures to enforce
policies ensuring users act only within their intended permissions. Broken access control
includes insecure direct object references, missing function-level access control, CORS
misconfiguration, and privilege escalation. It affects 94 percent of tested applications
and enables unauthorized data access, modification, or destruction."
  :rank 1)

(defnode *owasp-cryptographic-failures* owasp-category
  :name "A02: Cryptographic Failures"
  :description "The second-ranked OWASP Top 10 2021 risk, previously known as Sensitive Data
Exposure, focusing on failures related to cryptography that lead to exposure of sensitive
data. Common issues include use of deprecated algorithms, weak key generation, missing
encryption of data in transit or at rest, and improper certificate validation. Effective
mitigation requires proper TLS configuration, strong algorithms, and secure key management."
  :rank 2)

(defnode *owasp-injection* owasp-category
  :name "A03: Injection"
  :description "The third-ranked OWASP Top 10 2021 risk where untrusted data is sent to an
interpreter as part of a command or query, enabling execution of unintended commands or
access to unauthorized data. Injection encompasses SQL injection, NoSQL injection, OS
command injection, LDAP injection, and expression language injection. Prevention requires
parameterized queries, input validation, and the principle of least privilege for database
accounts."
  :rank 3)

(defnode *owasp-insecure-design* owasp-category
  :name "A04: Insecure Design"
  :description "A category new to the OWASP Top 10 2021 focusing on risks related to design
and architectural flaws that cannot be fixed by perfect implementation. Insecure design
includes missing threat modeling, insufficient security requirements, and failure to
implement defense-in-depth. It emphasizes the need for secure design patterns, threat
modeling, and security architecture review as distinct from implementation vulnerabilities."
  :rank 4)

(defnode *owasp-security-misconfiguration* owasp-category
  :name "A05: Security Misconfiguration"
  :description "The fifth-ranked OWASP Top 10 2021 risk covering insecure default
configurations, incomplete configurations, open cloud storage, misconfigured HTTP headers,
and verbose error messages exposing sensitive information. Security misconfiguration is
pervasive because it affects every layer of the application stack from network services to
application frameworks. Automated configuration scanning and hardening baselines are
essential countermeasures."
  :rank 5)

(defnode *owasp-vulnerable-components* owasp-category
  :name "A06: Vulnerable and Outdated Components"
  :description "The sixth-ranked OWASP Top 10 2021 risk addressing the use of software
components with known vulnerabilities, including libraries, frameworks, and other software
modules. Organizations often lack visibility into component versions and vulnerabilities
across their software supply chain. Software composition analysis tools and automated
dependency update mechanisms are critical for managing this risk."
  :rank 6)

(defnode *owasp-auth-failures* owasp-category
  :name "A07: Identification and Authentication Failures"
  :description "The seventh-ranked OWASP Top 10 2021 risk encompassing weaknesses in identity
verification, session management, and authentication mechanisms. Common failures include
permitting weak passwords, credential stuffing, improper session handling, and missing
multi-factor authentication. Defense requires strong password policies, MFA, secure session
management, and rate limiting of authentication attempts."
  :rank 7)

(defnode *owasp-integrity-failures* owasp-category
  :name "A08: Software and Data Integrity Failures"
  :description "The eighth-ranked OWASP Top 10 2021 risk covering assumptions about software
updates, critical data, and CI/CD pipelines without verifying integrity. This category
includes insecure deserialization and reliance on untrusted plugins, libraries, or CDN
sources without integrity verification. Code signing, subresource integrity, and secure
CI/CD pipeline configuration are essential countermeasures."
  :rank 8)

(defnode *owasp-logging-failures* owasp-category
  :name "A09: Security Logging and Monitoring Failures"
  :description "The ninth-ranked OWASP Top 10 2021 risk addressing insufficient logging,
detection, monitoring, and active response capabilities. Without adequate logging and
monitoring, breaches cannot be detected in a timely manner; the average breach detection
time exceeds 200 days. Effective logging requires capturing authentication events, access
control failures, input validation failures, and integrating with SIEM and alerting systems."
  :rank 9)

(defnode *owasp-ssrf* owasp-category
  :name "A10: Server-Side Request Forgery"
  :description "The tenth-ranked OWASP Top 10 2021 risk where a web application fetches a
remote resource without validating the user-supplied URL, enabling attackers to coerce the
server into making requests to internal services. SSRF can access cloud metadata services,
internal APIs, and network-attached resources behind firewalls. Defense requires URL
validation, network segmentation, and blocking access to cloud instance metadata endpoints."
  :rank 10)

;;; ===========================================================================
;;; Section 2: Injection Vulnerabilities
;;; ===========================================================================

(defnode *sql-injection* injection-type
  :name "SQL Injection"
  :description "A code injection technique that exploits vulnerabilities in applications that
construct SQL queries from user input without proper sanitization. SQL injection can extract
database contents, modify data, execute administrative operations, and in some cases achieve
operating system command execution. It has remained one of the most prevalent and damaging
web vulnerabilities for over two decades despite well-known prevention through parameterized
queries."
  :cvss-range "7.5-10.0")

(defnode *command-injection* injection-type
  :name "OS Command Injection"
  :description "A vulnerability that allows attackers to execute arbitrary operating system
commands on the server by injecting malicious input into system command calls. Command
injection typically occurs when applications pass unsanitized user input to shell commands
through functions like system, exec, or popen. Successful exploitation grants the attacker
the same privileges as the application process, often leading to full server compromise."
  :cvss-range "8.0-10.0")

(defnode *ldap-injection* injection-type
  :name "LDAP Injection"
  :description "An attack technique that exploits applications constructing LDAP queries from
user input without proper sanitization, enabling modification of LDAP query logic. LDAP
injection can bypass authentication, access unauthorized directory data, and modify
directory entries. Prevention requires input validation, LDAP query parameterization, and
the principle of least privilege for LDAP service accounts."
  :cvss-range "6.5-9.8")

(defnode *nosql-injection* injection-type
  :name "NoSQL Injection"
  :description "An injection attack targeting NoSQL databases such as MongoDB, where attacker-
controlled input manipulates query operators or JavaScript execution within database queries.
NoSQL injection exploits the flexible query languages and JSON-based interfaces of document
databases, often using operator injection with characters like dollar signs. It can achieve
authentication bypass, data extraction, and denial of service."
  :cvss-range "7.0-9.8")

(defnode *xpath-injection* injection-type
  :name "XPath Injection"
  :description "An attack that manipulates XPath queries used to navigate XML documents by
injecting malicious input into query construction. XPath injection can extract entire XML
document contents, bypass authentication mechanisms, and access sensitive data stored in
XML configurations. Unlike SQL injection, XPath has no access control mechanism, so
successful injection exposes the complete XML document structure."
  :cvss-range "6.5-9.8")

;;; ===========================================================================
;;; Section 3: Cross-Site Scripting Variants
;;; ===========================================================================

(defnode *reflected-xss* xss-type
  :name "Reflected XSS"
  :description "A cross-site scripting variant where the malicious script is embedded in a URL
or request parameter and reflected back by the server in the response without proper
encoding. Reflected XSS requires the victim to click a crafted link and is typically
delivered through phishing emails or malicious advertisements. It enables session hijacking,
credential theft, and arbitrary actions in the context of the victim's authenticated session."
  :cvss-range "5.4-7.5")

(defnode *stored-xss* xss-type
  :name "Stored XSS"
  :description "A cross-site scripting variant where the malicious script is permanently stored
on the target server, typically in a database, message forum, comment field, or user profile.
Stored XSS affects every user who views the infected content, making it more dangerous than
reflected XSS because it requires no user interaction beyond normal browsing. It has been
used in major attacks against social media platforms and web forums."
  :cvss-range "6.1-9.0")

(defnode *dom-based-xss* xss-type
  :name "DOM-Based XSS"
  :description "A cross-site scripting variant where the vulnerability exists in client-side
JavaScript that processes data from untrusted sources and writes it to the DOM without
proper sanitization. DOM-based XSS occurs entirely in the browser and may not be visible
in server-side logs or WAF inspection. Modern single-page applications are particularly
susceptible due to extensive client-side rendering and dynamic DOM manipulation."
  :cvss-range "5.4-7.5")

;;; ===========================================================================
;;; Section 4: Authentication and Session Vulnerabilities
;;; ===========================================================================

(defnode *session-hijacking-vuln* auth-vulnerability
  :name "Session Hijacking"
  :description "An attack that steals or predicts a valid session token to gain unauthorized
access to a user's authenticated session. Session hijacking techniques include sniffing
session cookies over unencrypted connections, cross-site scripting to exfiltrate cookies,
and session fixation to force a known session ID. Defenses include secure cookie attributes,
session regeneration after authentication, and binding sessions to client fingerprints."
  :cvss-range "7.0-9.0")

(defnode *csrf-vulnerability* auth-vulnerability
  :name "Cross-Site Request Forgery"
  :description "An attack that tricks an authenticated user's browser into sending a forged
request to a web application, executing an unwanted action using the user's credentials
and permissions. CSRF exploits the browser's automatic inclusion of cookies with every
request to the application's domain. Prevention requires synchronizer tokens, SameSite
cookie attributes, and verification of request origin headers."
  :cvss-range "4.3-8.0")

(defnode *broken-authentication* auth-vulnerability
  :name "Broken Authentication"
  :description "A class of vulnerabilities arising from improper implementation of
authentication and session management mechanisms, enabling attackers to compromise
passwords, keys, or session tokens. Common weaknesses include allowing brute-force attacks,
storing passwords in plaintext or with weak hashing, and improper session timeout handling.
This vulnerability class is addressed through rate limiting, strong password hashing, MFA,
and secure session management.")

(defnode *insecure-deserialization* auth-vulnerability
  :name "Insecure Deserialization"
  :description "A vulnerability where untrusted data is used to reconstruct objects without
proper validation, enabling remote code execution, replay attacks, injection, and privilege
escalation. Insecure deserialization has been exploited in Java, PHP, Python, and .NET
applications using serialized objects in cookies, API parameters, and message queues.
Defense requires avoiding deserialization of untrusted data, implementing integrity checks,
and using safe serialization formats."
  :cvss-range "7.5-10.0")

;;; ===========================================================================
;;; Section 5: Application Security Controls
;;; ===========================================================================

(defnode *input-validation-control* application-security-control
  :name "Input Validation"
  :description "A fundamental security control that verifies all user-supplied data conforms
to expected formats, types, ranges, and lengths before processing. Input validation should
use allowlist approaches that accept only known-good input rather than denylist approaches
that attempt to block known-bad patterns. Server-side validation is essential because
client-side validation can be bypassed, and validation must be applied at every trust
boundary.")

(defnode *output-encoding-control* application-security-control
  :name "Output Encoding"
  :description "A security control that transforms user-controlled data into a safe
representation before including it in output contexts such as HTML, JavaScript, CSS, URLs,
or SQL. Context-sensitive output encoding is the primary defense against cross-site
scripting, applying HTML entity encoding, JavaScript string escaping, URL encoding, or CSS
hex encoding based on the output context. Frameworks with automatic contextual encoding
significantly reduce XSS risk.")

(defnode *content-security-policy* application-security-control
  :name "Content Security Policy"
  :description "A browser security mechanism that allows web applications to specify which
content sources are permitted, mitigating cross-site scripting and data injection attacks.
CSP is delivered through HTTP headers and defines allowed sources for scripts, styles,
images, fonts, and other resource types. A strict CSP using nonce-based or hash-based
script allowlisting is one of the most effective XSS mitigations available.")

(defnode *sast-tool* application-security-control
  :name "Static Application Security Testing"
  :description "An automated security testing methodology that analyzes application source code,
bytecode, or binary for security vulnerabilities without executing the program. SAST tools
identify vulnerabilities such as injection flaws, buffer overflows, and insecure
cryptographic usage by analyzing data flow and control flow paths. They are integrated into
CI/CD pipelines to detect vulnerabilities early in the development lifecycle.")

(defnode *dast-tool* application-security-control
  :name "Dynamic Application Security Testing"
  :description "An automated security testing methodology that analyzes running web applications
by sending crafted requests and analyzing responses to identify vulnerabilities. DAST tools
simulate attacker behavior by fuzzing parameters, injecting payloads, and testing
authentication mechanisms without access to source code. They complement SAST by finding
runtime-dependent vulnerabilities such as authentication flaws and configuration issues.")

(defnode *sca-tool* application-security-control
  :name "Software Composition Analysis"
  :description "A security tool that identifies open-source and third-party components in
software applications and maps them against known vulnerability databases such as the NVD.
SCA tools analyze package manifests, binary composition, and dependency trees to detect
vulnerable components and license compliance issues. They are essential for managing
software supply chain risk given that modern applications contain 70-90 percent open-source
code.")

;;; ===========================================================================
;;; Section 6: Secure Coding Practices
;;; ===========================================================================

(defnode *least-privilege-coding* secure-coding-practice
  :name "Principle of Least Privilege"
  :description "A secure coding principle that grants code and processes only the minimum
permissions necessary to perform their intended function. Least privilege applies to
database accounts, file system access, API permissions, and process privileges, limiting
the impact of a successful exploitation. It is implemented through restricted service
accounts, capability-based security, and dropping unnecessary privileges after
initialization.")

(defnode *defense-in-depth-coding* secure-coding-practice
  :name "Defense in Depth"
  :description "A security strategy that layers multiple independent controls so that failure
of any single control does not result in complete compromise. In application security,
defense in depth combines input validation, output encoding, parameterized queries, WAF
rules, and security headers to protect against injection and XSS. Each layer provides
independent protection, and an attacker must bypass all layers to succeed.")

(defnode *secure-defaults* secure-coding-practice
  :name "Secure by Default"
  :description "A design principle that configures systems and applications in the most secure
state out of the box, requiring explicit action to reduce security rather than to enable
it. Secure defaults include denying access by default, enabling encryption for all
communications, disabling unnecessary services and features, and applying restrictive
permissions. Systems configured securely by default significantly reduce the attack surface
from misconfiguration.")

(defnode *fail-secure-principle* secure-coding-practice
  :name "Fail Secure"
  :description "A design principle ensuring that when a system encounters an error or
unexpected condition, it defaults to a secure state that denies access rather than granting
it. Fail-secure design prevents exception-based bypasses where error handling paths
inadvertently grant elevated access or expose sensitive information. Exception handling
should log security-relevant details for forensic analysis while presenting generic error
messages to users.")

(defnode *secure-session-management* secure-coding-practice
  :name "Secure Session Management"
  :description "Practices for safely managing user sessions including generating cryptographically
random session identifiers, transmitting them only over TLS with Secure and HttpOnly cookie
attributes, regenerating session IDs after authentication, and implementing appropriate
idle and absolute timeout policies. Secure session management prevents session hijacking,
fixation, and prediction attacks that could allow unauthorized access to authenticated
functionality.")

(defnode *parameterized-queries* secure-coding-practice
  :name "Parameterized Queries"
  :description "A technique for constructing database queries that separates SQL code from user
data by using placeholder parameters, preventing SQL injection regardless of input content.
Parameterized queries, also called prepared statements, ensure user input is always treated
as data rather than executable code. They are supported by every major database API and are
the single most effective defense against SQL injection, the most critical web vulnerability
class.")
