;;;; identity-access.lisp — Authentication methods, authorization, OAuth/SAML/SSO, MFA, zero trust

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Password-Based Authentication
;;; ===========================================================================

(defnode *password-authentication* password-based-auth
  :name "Password Authentication"
  :description "The most fundamental authentication method where users prove identity by
presenting a secret string known only to them and the verifying system. Password
authentication is the oldest and most widely deployed method but suffers from human
limitations in creating and managing strong, unique passwords across many services.
Proper implementation requires salted hashing with algorithms such as bcrypt, scrypt, or
Argon2, and transmission only over encrypted channels."
  :factor :knowledge)

(defnode *passphrase-authentication* password-based-auth
  :name "Passphrase Authentication"
  :description "An extension of password authentication using longer sequences of words that
provide higher entropy while being easier for humans to remember than complex character
passwords. Passphrases leveraging four or more random words from a large dictionary provide
excellent security against brute-force attacks while remaining memorable. The NIST Digital
Identity Guidelines favor passphrase length over complexity requirements for user-chosen
secrets."
  :factor :knowledge)

(defnode *knowledge-based-auth* password-based-auth
  :name "Knowledge-Based Authentication"
  :description "Authentication using personal information or pre-registered security questions
as an alternative or supplement to password authentication. KBA is widely used for account
recovery and identity verification in financial services, though it has been criticized for
relying on information often obtainable through social media, data breaches, or social
engineering. NIST guidelines recommend against KBA due to its inherent weakness, favoring
stronger alternative recovery mechanisms."
  :factor :knowledge)

;;; ===========================================================================
;;; Section 2: Biometric Authentication
;;; ===========================================================================

(defnode *fingerprint-auth* biometric-auth
  :name "Fingerprint Authentication"
  :description "Biometric authentication using the unique ridge patterns of a person's
fingerprints, captured and matched by optical, capacitive, or ultrasonic sensors. Fingerprint
authentication is the most widely deployed biometric method, integrated into smartphones,
laptops, and physical access systems. Modern implementations store only mathematical
templates rather than fingerprint images and include liveness detection to prevent spoofing
with artificial replicas."
  :factor :inherence)

(defnode *facial-recognition-auth* biometric-auth
  :name "Facial Recognition"
  :description "Biometric authentication that identifies or verifies individuals by analyzing
facial features including the geometry of eyes, nose, mouth, and jawline using camera input.
Modern facial recognition uses deep learning neural networks achieving accuracy exceeding
99 percent under controlled conditions. It is used in smartphone unlock, border control,
and surveillance, but raises significant privacy concerns and exhibits documented accuracy
disparities across demographic groups."
  :factor :inherence)

(defnode *iris-recognition-auth* biometric-auth
  :name "Iris Recognition"
  :description "Biometric authentication using the unique patterns of the iris, captured by
near-infrared cameras and encoded into mathematical templates for matching. Iris recognition
provides extremely high accuracy with false match rates below one in a million, surpassing
fingerprint and facial recognition. It is used in high-security environments including
border control, national ID programs, and data center access, with the advantage that iris
patterns remain stable throughout adult life."
  :factor :inherence)

(defnode *voice-recognition-auth* biometric-auth
  :name "Voice Recognition"
  :description "Biometric authentication analyzing the unique characteristics of an individual's
voice including pitch, cadence, tone, and vocal tract resonance. Voice biometrics can
operate in text-dependent mode requiring a specific passphrase or text-independent mode
analyzing free speech. Advances in voice synthesis and deepfake audio technology are
driving the adoption of liveness detection and multi-factor approaches combining voice
with other authentication factors."
  :factor :inherence)

;;; ===========================================================================
;;; Section 3: Token-Based Authentication
;;; ===========================================================================

(defnode *hardware-token-auth* token-based-auth
  :name "Hardware Security Token"
  :description "A physical device that generates one-time passwords or performs cryptographic
operations to prove possession during authentication. Hardware tokens include FIDO2/WebAuthn
security keys such as YubiKey, RSA SecurID time-based tokens, and smart cards with embedded
cryptographic processors. Hardware tokens provide the strongest protection against phishing
because the cryptographic authentication is bound to the legitimate service origin."
  :factor :possession)

(defnode *software-token-auth* token-based-auth
  :name "Software Token"
  :description "An application-based authentication factor that generates time-based one-time
passwords or receives push notifications for authentication approval. Software tokens
implemented through authenticator apps such as Google Authenticator, Authy, and Microsoft
Authenticator use the TOTP algorithm generating six-digit codes that change every 30
seconds. They provide significantly stronger security than SMS-based verification while
requiring no additional hardware."
  :factor :possession)

(defnode *smart-card-auth* token-based-auth
  :name "Smart Card Authentication"
  :description "Authentication using a physical card containing an embedded microprocessor that
stores cryptographic keys and performs on-card cryptographic operations. Smart cards are
widely used in government and military environments through the Common Access Card and
Personal Identity Verification standards. The private key never leaves the secure chip,
providing strong authentication that is resistant to key extraction and replay attacks."
  :factor :possession)

(defnode *fido2-webauthn* token-based-auth
  :name "FIDO2/WebAuthn"
  :description "A modern passwordless authentication standard combining the W3C Web
Authentication API with the FIDO Alliance's CTAP protocol for phishing-resistant
authentication. FIDO2 uses public-key cryptography with origin-bound credentials, ensuring
authentication responses are cryptographically bound to the legitimate service URL. It
supports both roaming authenticators such as security keys and platform authenticators such
as fingerprint sensors and face recognition built into devices."
  :factor :possession)

;;; ===========================================================================
;;; Section 4: Multi-Factor Authentication
;;; ===========================================================================

(defnode *mfa-concept* authentication-method
  :name "Multi-Factor Authentication"
  :description "An authentication approach requiring users to present two or more independent
factors from the categories of knowledge, possession, and inherence. MFA dramatically
reduces account compromise risk, with Microsoft reporting that MFA blocks 99.9 percent of
automated attacks. Common MFA combinations include password plus authenticator app,
password plus security key, and biometric plus PIN. MFA adoption is increasingly mandated
by regulatory requirements and security frameworks."
  :factor :knowledge)

(defnode *sms-verification* authentication-method
  :name "SMS Verification"
  :description "A second-factor authentication method that sends one-time codes via SMS text
messages to the user's registered phone number. While SMS verification provides some
protection against credential stuffing, it is vulnerable to SIM swapping, SS7 protocol
exploitation, and interception through compromised mobile networks. NIST has deprecated SMS
as a second factor for high-assurance authentication, recommending app-based or hardware
token alternatives."
  :factor :possession)

(defnode *push-notification-auth* authentication-method
  :name "Push Notification Authentication"
  :description "A second-factor authentication method where the identity provider sends a push
notification to the user's registered mobile device for approval or denial of the
authentication request. Push authentication provides better usability than OTP entry and
includes context such as geographic location and requesting application. However, MFA
fatigue attacks that bombard users with repeated push requests can lead to inadvertent
approval."
  :factor :possession)

;;; ===========================================================================
;;; Section 5: Authorization Models
;;; ===========================================================================

(defnode *oauth2-framework* authorization-model
  :name "OAuth 2.0"
  :description "An authorization framework that enables third-party applications to obtain
limited access to web services on behalf of a resource owner without sharing credentials.
OAuth 2.0 defines grant types including authorization code, client credentials, and device
authorization for different use cases. It is the foundation of modern API authorization
and is used by virtually all major web platforms for delegated access to user resources.")

(defnode *openid-connect* authorization-model
  :name "OpenID Connect"
  :description "An identity layer built on top of OAuth 2.0 that adds standardized
authentication and user identity claims through JSON Web Tokens. OIDC provides a simple
identity protocol for web and mobile applications, enabling single sign-on across services
and standardized user profile information exchange. It has largely supplanted SAML for
new web application federation deployments due to its simplicity and mobile-friendly
design.")

(defnode *policy-based-authorization* authorization-model
  :name "Policy-Based Authorization"
  :description "An authorization approach that evaluates access decisions against configurable
policies expressed in policy languages such as Rego, Cedar, or XACML. Policy-based
authorization decouples authorization logic from application code, enabling centralized
policy management and consistent enforcement across services. Open Policy Agent has emerged
as the dominant policy engine for cloud-native authorization in Kubernetes, API gateways,
and microservice architectures.")

(defnode *api-key-authorization* authorization-model
  :name "API Key Authorization"
  :description "A simple authorization mechanism that identifies and authenticates API clients
through unique string tokens included in request headers or parameters. API keys provide
identification and basic access control but lack the granular scoping, expiration, and
delegation capabilities of OAuth 2.0 tokens. They are commonly used for server-to-server
communication, metering, and rate limiting in developer-facing APIs.")

;;; ===========================================================================
;;; Section 6: Identity Federation Protocols
;;; ===========================================================================

(defnode *saml-protocol* identity-federation-protocol
  :name "SAML 2.0"
  :description "The Security Assertion Markup Language, an XML-based standard for exchanging
authentication and authorization assertions between an identity provider and a service
provider. SAML 2.0 enables enterprise single sign-on by allowing users to authenticate once
with their organization's identity provider and access multiple federated services. It
remains the dominant protocol for enterprise SSO in corporate environments, particularly
with legacy applications.")

(defnode *oidc-federation* identity-federation-protocol
  :name "OpenID Connect Federation"
  :description "The use of OpenID Connect for cross-domain identity federation, enabling users
to authenticate with one identity provider and access services in different security
domains. OIDC federation uses JSON Web Tokens for identity assertions, providing a lighter-
weight and more developer-friendly alternative to SAML. It is the preferred federation
protocol for modern web applications, mobile apps, and single-page applications.")

(defnode *kerberos-federation* identity-federation-protocol
  :name "Kerberos Authentication"
  :description "A network authentication protocol using a trusted Key Distribution Center to
issue time-limited tickets for accessing network services without transmitting passwords.
Kerberos is the default authentication mechanism in Microsoft Active Directory environments,
providing single sign-on for Windows domain resources. The protocol uses symmetric
cryptography and is vulnerable to pass-the-ticket, golden ticket, and Kerberoasting
attacks when improperly configured.")

(defnode *radius-protocol* identity-federation-protocol
  :name "RADIUS"
  :description "The Remote Authentication Dial-In User Service protocol providing centralized
authentication, authorization, and accounting for network access, particularly for VPN,
wireless, and switch port authentication. RADIUS servers evaluate access requests against
policies and return authorization attributes to network devices. It supports integration
with directory services and is essential infrastructure for 802.1X network access control
deployments.")

;;; ===========================================================================
;;; Section 7: Single Sign-On Concepts
;;; ===========================================================================

(defnode *sso-concept* authentication-method
  :name "Single Sign-On"
  :description "An authentication approach allowing users to authenticate once and gain access
to multiple applications and services without re-entering credentials. SSO improves user
experience, reduces password fatigue, and centralizes authentication policy enforcement.
Enterprise SSO implementations use SAML, OIDC, or Kerberos to propagate authentication
state across applications, while federated SSO extends this across organizational
boundaries."
  :factor :knowledge)

(defnode *identity-provider-concept* authentication-method
  :name "Identity Provider"
  :description "A trusted system that creates, maintains, and manages digital identities and
provides authentication services to relying applications. Identity providers such as Azure
AD, Okta, and Auth0 centralize user management, enforce authentication policies including
MFA, and issue security tokens for federated access. The identity provider model enables
organizations to maintain a single authoritative source of identity across all applications."
  :factor :knowledge)

(defnode *directory-service* authentication-method
  :name "Directory Service"
  :description "A centralized database and service for storing, organizing, and providing
access to identity information including user accounts, groups, and their attributes.
Microsoft Active Directory is the dominant enterprise directory service, providing
authentication, group policy, and identity management for Windows environments. LDAP-based
directories such as OpenLDAP serve similar functions in cross-platform environments."
  :factor :knowledge)

;;; ===========================================================================
;;; Section 8: Zero Trust Concepts
;;; ===========================================================================

(defnode *zero-trust-architecture* zero-trust-concept
  :name "Zero Trust Architecture"
  :description "A security model based on the principle of never trusting and always verifying,
requiring continuous authentication and authorization for every access request regardless
of network location. Zero trust eliminates the concept of a trusted internal network,
treating all traffic as potentially hostile. NIST SP 800-207 defines the zero trust
architecture, and implementations use identity-centric access policies, microsegmentation,
and continuous monitoring.")

(defnode *zero-trust-network-access* zero-trust-concept
  :name "Zero Trust Network Access"
  :description "A technology that implements zero trust principles for network access by
creating identity-based and context-aware per-session connections to specific applications
rather than providing broad network access. ZTNA replaces traditional VPN with granular,
least-privilege access that verifies user identity, device health, and context before every
connection. It prevents lateral movement by eliminating network-level access and making
applications invisible to unauthorized users.")

(defnode *continuous-verification* zero-trust-concept
  :name "Continuous Verification"
  :description "A zero trust principle requiring ongoing assessment of user and device trust
throughout a session, not just at initial authentication. Continuous verification evaluates
behavioral indicators, device compliance, location changes, and risk signals to dynamically
adjust access permissions or terminate sessions. Conditional access policies implement
continuous verification by re-evaluating trust signals and enforcing step-up authentication
when risk increases.")

(defnode *microsegmentation-zt* zero-trust-concept
  :name "Microsegmentation"
  :description "A zero trust implementation strategy that creates fine-grained security zones
around individual workloads, applications, or data assets, enforcing least-privilege
network access between segments. Microsegmentation uses software-defined policies rather
than physical network boundaries, enabling per-workload security in virtualized and
containerized environments. It prevents lateral movement by requiring explicit
authorization for every network connection between segments.")

(defnode *device-trust* zero-trust-concept
  :name "Device Trust"
  :description "A zero trust component that assesses the security posture of devices before
granting access to resources, verifying compliance with security policies including patch
level, encryption status, and endpoint protection state. Device trust evaluation uses
endpoint management agents and device certificates to establish device identity and health.
Non-compliant devices receive restricted access or are redirected to remediation portals
before accessing sensitive resources.")
