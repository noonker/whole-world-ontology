;;;; cryptography.lisp — Cryptographic primitives, protocols, and infrastructure

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Block Ciphers
;;; ===========================================================================

(defnode *aes-cipher* block-cipher
  :name "AES"
  :description "The Advanced Encryption Standard, a symmetric block cipher adopted by NIST in
2001 after a five-year competition that selected the Rijndael algorithm. AES operates on
128-bit blocks with key sizes of 128, 192, or 256 bits using substitution-permutation
network rounds. It is the most widely deployed symmetric cipher worldwide, used in TLS,
disk encryption, and government classified communications."
  :key-length 256)

(defnode *des-cipher* block-cipher
  :name "DES"
  :description "The Data Encryption Standard, a symmetric block cipher adopted as a federal
standard in 1977 based on IBM's Lucifer cipher modified with NSA input. DES operates on
64-bit blocks with a 56-bit key using 16 rounds of a Feistel network. Its short key length
renders it vulnerable to brute-force attacks, and it was officially superseded by AES in 2001."
  :key-length 56)

(defnode *triple-des-cipher* block-cipher
  :name "Triple DES"
  :description "A symmetric cipher that applies the DES algorithm three times to each data block
using two or three independent keys, providing an effective key length of 112 or 168 bits.
Triple DES was widely adopted as a backward-compatible strengthening of DES in financial
systems and legacy protocols. NIST deprecated it in 2023 due to its small 64-bit block size
and slow performance compared to AES."
  :key-length 168)

(defnode *blowfish-cipher* block-cipher
  :name "Blowfish"
  :description "A symmetric block cipher designed by Bruce Schneier in 1993 as a fast,
license-free alternative to DES. Blowfish uses a 64-bit block size and variable key lengths
from 32 to 448 bits with a 16-round Feistel network. Its computationally expensive key
schedule makes it particularly suitable for password hashing, forming the basis of the
bcrypt algorithm."
  :key-length 448)

(defnode *twofish-cipher* block-cipher
  :name "Twofish"
  :description "A symmetric block cipher designed by Bruce Schneier and colleagues as an AES
finalist, operating on 128-bit blocks with key sizes up to 256 bits. Twofish uses a
16-round Feistel network with key-dependent S-boxes and a complex key schedule providing
strong security margins. Though not selected as AES, it remains unbroken and is used in
several encryption products including VeraCrypt."
  :key-length 256)

(defnode *camellia-cipher* block-cipher
  :name "Camellia"
  :description "A symmetric block cipher jointly developed by Mitsubishi Electric and NTT,
offering security and performance comparable to AES. Camellia operates on 128-bit blocks
with key sizes of 128, 192, or 256 bits using a Feistel structure. It is endorsed by the
European NESSIE project and Japanese CRYPTREC, and is supported in TLS, IPsec, and
S/MIME standards."
  :key-length 256)

;;; ===========================================================================
;;; Section 2: Stream Ciphers
;;; ===========================================================================

(defnode *rc4-cipher* stream-cipher
  :name "RC4"
  :description "A stream cipher designed by Ron Rivest in 1987 that was the most widely used
software stream cipher for decades, notably in WEP and early TLS. RC4 generates a
pseudorandom keystream through a simple permutation-based algorithm with variable key
length up to 2048 bits. Multiple statistical biases in its output were discovered,
leading to its prohibition in TLS 1.3 and general deprecation."
  :key-length 256)

(defnode *chacha20-cipher* stream-cipher
  :name "ChaCha20"
  :description "A stream cipher designed by Daniel J. Bernstein as a variant of Salsa20 with
improved diffusion per round and resistance to cryptanalysis. ChaCha20 uses a 256-bit key
and 96-bit nonce, performing 20 rounds of quarter-round operations on a 512-bit state.
Combined with Poly1305 as ChaCha20-Poly1305, it is a primary cipher suite in TLS 1.3
and is preferred on platforms lacking AES hardware acceleration."
  :key-length 256)

(defnode *salsa20-cipher* stream-cipher
  :name "Salsa20"
  :description "A stream cipher designed by Daniel J. Bernstein and selected for the eSTREAM
portfolio of recommended stream ciphers. Salsa20 operates on a 512-bit state using add-
rotate-XOR operations with a 256-bit key and 64-bit nonce. Its simple, constant-time
design resists timing side-channel attacks while achieving high throughput in software
implementations."
  :key-length 256)

;;; ===========================================================================
;;; Section 3: Block Cipher Modes of Operation
;;; ===========================================================================

(defnode *ecb-mode* cryptographic-primitive
  :name "ECB Mode"
  :description "Electronic Codebook mode, the simplest block cipher mode that encrypts each
block independently with the same key. ECB preserves patterns in plaintext because
identical input blocks produce identical ciphertext blocks. It is unsuitable for encrypting
data longer than one block and serves primarily as a building block for understanding
other modes.")

(defnode *cbc-mode* cryptographic-primitive
  :name "CBC Mode"
  :description "Cipher Block Chaining mode, which XORs each plaintext block with the previous
ciphertext block before encryption, using an initialization vector for the first block.
CBC provides semantic security and was the dominant mode in TLS 1.0-1.2, but is
vulnerable to padding oracle attacks such as POODLE and Lucky Thirteen. It requires
sequential encryption but permits parallel decryption.")

(defnode *ctr-mode* cryptographic-primitive
  :name "CTR Mode"
  :description "Counter mode, which converts a block cipher into a stream cipher by encrypting
successive values of a counter concatenated with a nonce. CTR mode enables fully parallel
encryption and decryption, random access to any block, and requires no padding. It provides
semantic security given a unique nonce per message and forms the basis of the GCM
authenticated encryption mode.")

(defnode *gcm-mode* cryptographic-primitive
  :name "GCM Mode"
  :description "Galois/Counter Mode, an authenticated encryption mode combining CTR-mode
encryption with Galois-field multiplication for authentication. GCM provides both
confidentiality and integrity in a single pass, generating a 128-bit authentication tag.
AES-GCM is the most widely used AEAD cipher suite in TLS 1.3, favored for its high
throughput and hardware acceleration support via AES-NI and CLMUL instructions.")

(defnode *ccm-mode* cryptographic-primitive
  :name "CCM Mode"
  :description "Counter with CBC-MAC mode, an authenticated encryption mode combining CTR-mode
encryption with CBC-MAC authentication. CCM is designed for constrained environments and
is specified in IEEE 802.11i for wireless security and Bluetooth Low Energy. Unlike GCM,
CCM requires two passes over the data but avoids the need for Galois-field multiplication
hardware.")

;;; ===========================================================================
;;; Section 4: Asymmetric Ciphers
;;; ===========================================================================

(defnode *rsa-cipher* asymmetric-cipher
  :name "RSA"
  :description "The Rivest-Shamir-Adleman cryptosystem, the first practical public-key
encryption scheme, published in 1977. RSA security relies on the computational difficulty
of factoring the product of two large prime numbers. It is used for key exchange, digital
signatures, and encryption with typical key sizes of 2048-4096 bits, though it is being
gradually supplanted by elliptic curve cryptography for new deployments."
  :key-length 4096)

(defnode *elliptic-curve-crypto* asymmetric-cipher
  :name "Elliptic Curve Cryptography"
  :description "A family of public-key cryptographic schemes based on the algebraic structure
of elliptic curves over finite fields. ECC provides equivalent security to RSA with
dramatically smaller key sizes: a 256-bit ECC key offers security comparable to a 3072-bit
RSA key. ECC is widely adopted in TLS, cryptocurrency systems, and mobile devices where
computational resources and bandwidth are constrained."
  :key-length 256)

(defnode *dsa-algorithm* asymmetric-cipher
  :name "DSA"
  :description "The Digital Signature Algorithm, proposed by NIST in 1991 and adopted as FIPS
186. DSA is based on the discrete logarithm problem in a prime-order subgroup and provides
digital signatures but not encryption. While historically important for government
applications, DSA has been largely superseded by ECDSA and EdDSA due to their smaller
signatures and faster verification."
  :key-length 3072)

(defnode *elgamal-cipher* asymmetric-cipher
  :name "ElGamal"
  :description "A public-key cryptosystem based on the Diffie-Hellman key exchange, proposed
by Taher Elgamal in 1985. ElGamal provides both encryption and digital signatures using
the discrete logarithm problem over cyclic groups. It is notable for its use in the
original PGP standard and for being semantically secure under the decisional
Diffie-Hellman assumption."
  :key-length 3072)

(defnode *curve25519* asymmetric-cipher
  :name "Curve25519"
  :description "An elliptic curve designed by Daniel J. Bernstein for use in Diffie-Hellman
key exchange (X25519) and digital signatures (Ed25519). Curve25519 operates over the prime
field 2^255-19 and is engineered for constant-time implementation, resistance to
side-channel attacks, and high performance. It has become the default curve in modern
protocols including TLS 1.3, SSH, and Signal."
  :key-length 256)

;;; ===========================================================================
;;; Section 5: Cryptographic Hash Functions
;;; ===========================================================================

(defnode *md5-hash* cryptographic-hash
  :name "MD5"
  :description "Message Digest Algorithm 5, designed by Ronald Rivest in 1991 producing a
128-bit hash value. MD5 was widely used for file integrity verification and password
hashing, but practical collision attacks demonstrated by Wang et al. in 2004 rendered it
cryptographically broken. It should not be used for security-sensitive applications but
remains in use for non-cryptographic checksumming."
  :key-length 128)

(defnode *sha-1-hash* cryptographic-hash
  :name "SHA-1"
  :description "Secure Hash Algorithm 1, an NSA-designed hash function producing a 160-bit
digest, published as FIPS 180-1 in 1995. SHA-1 was the dominant hash function for digital
signatures and certificates until practical collision attacks were demonstrated by Google
and CWI Amsterdam in 2017. Major certificate authorities and browsers have since deprecated
SHA-1 for TLS certificates."
  :key-length 160)

(defnode *sha-256-hash* cryptographic-hash
  :name "SHA-256"
  :description "A member of the SHA-2 family designed by the NSA producing a 256-bit digest,
published as FIPS 180-2 in 2001. SHA-256 uses a Merkle-Damgard construction with 64 rounds
of compression and remains the most widely deployed cryptographic hash for digital
signatures, certificate validation, and blockchain proof-of-work. No practical attacks
against its collision resistance are known."
  :key-length 256)

(defnode *sha-3-hash* cryptographic-hash
  :name "SHA-3"
  :description "The Secure Hash Algorithm 3, based on the Keccak sponge construction selected
by NIST in 2012 after a five-year competition. SHA-3 uses a fundamentally different
internal structure from SHA-2, providing algorithm diversity and resistance to length-
extension attacks inherent in Merkle-Damgard hashes. It supports variable output lengths
through the SHAKE extendable-output functions."
  :key-length 256)

(defnode *blake2-hash* cryptographic-hash
  :name "BLAKE2"
  :description "A cryptographic hash function based on the BLAKE SHA-3 finalist, designed for
high speed in software while maintaining security equivalent to SHA-3. BLAKE2 comes in
two variants: BLAKE2b optimized for 64-bit platforms producing up to 512-bit digests, and
BLAKE2s optimized for 32-bit platforms. It is widely adopted in password hashing, file
deduplication, and cryptocurrency applications."
  :key-length 256)

(defnode *bcrypt-hash* cryptographic-hash
  :name "bcrypt"
  :description "A password hashing function based on the Blowfish cipher, designed by Niels
Provos and David Mazieres in 1999 with an adaptive cost factor. Bcrypt intentionally
requires significant computation and memory to resist brute-force and GPU-accelerated
attacks, with the cost parameter allowing the work factor to increase over time. It
incorporates a built-in salt and remains one of the most recommended password hashing
algorithms."
  :key-length 184)

;;; ===========================================================================
;;; Section 6: Message Authentication Codes
;;; ===========================================================================

(defnode *hmac-algorithm* message-authentication
  :name "HMAC"
  :description "Hash-based Message Authentication Code, a construction for computing MACs using
a cryptographic hash function combined with a secret key, defined in RFC 2104. HMAC's
security proof reduces to the properties of the underlying hash function's compression
function. It is the most widely deployed MAC construction, used in TLS, IPsec, SSH, and
API authentication across virtually all internet protocols.")

(defnode *cmac-algorithm* message-authentication
  :name "CMAC"
  :description "Cipher-based Message Authentication Code, a block-cipher-based MAC algorithm
standardized in NIST SP 800-38B. CMAC uses a block cipher in CBC mode with two derived
subkeys to produce authentication tags without requiring a separate hash function. It is
widely used in financial systems, smart card protocols, and environments where a block
cipher is already available.")

(defnode *poly1305-mac* message-authentication
  :name "Poly1305"
  :description "A one-time authenticator designed by Daniel J. Bernstein that computes a
128-bit authentication tag using polynomial evaluation over a prime field. Poly1305
achieves provable security when used with a unique key per message, typically derived from
a stream cipher such as ChaCha20. The ChaCha20-Poly1305 combination is a primary AEAD
cipher suite in TLS 1.3 and modern VPN protocols.")

;;; ===========================================================================
;;; Section 7: Key Exchange Protocols
;;; ===========================================================================

(defnode *diffie-hellman-exchange* key-exchange-protocol
  :name "Diffie-Hellman Key Exchange"
  :description "The first published public-key protocol, proposed by Whitfield Diffie and
Martin Hellman in 1976, enabling two parties to establish a shared secret over an insecure
channel. Classical DH operates over the multiplicative group of integers modulo a large
prime, with security based on the discrete logarithm problem. It forms the conceptual
foundation for virtually all modern key exchange mechanisms.")

(defnode *ecdh-exchange* key-exchange-protocol
  :name "ECDH"
  :description "Elliptic Curve Diffie-Hellman, an adaptation of the Diffie-Hellman protocol
to elliptic curve groups providing equivalent security with significantly smaller key sizes.
ECDH with curves such as P-256 or X25519 is the dominant key exchange method in TLS 1.3,
offering both strong security and high performance. Ephemeral ECDHE variants provide
perfect forward secrecy by generating fresh key pairs per session.")

(defnode *key-encapsulation-mechanism* key-exchange-protocol
  :name "Key Encapsulation Mechanism"
  :description "A cryptographic primitive that enables a sender to securely transmit a
symmetric key to a recipient using the recipient's public key. KEMs provide a simpler and
more formally analyzable abstraction than traditional public-key encryption for key
exchange. Post-quantum KEMs such as ML-KEM (Kyber) are being standardized by NIST to
replace classical Diffie-Hellman against quantum computer threats.")

(defnode *perfect-forward-secrecy* key-exchange-protocol
  :name "Perfect Forward Secrecy"
  :description "A property of key exchange protocols ensuring that compromise of long-term
private keys does not compromise past session keys. PFS is achieved by using ephemeral
Diffie-Hellman or ECDH key pairs that are generated fresh for each session and discarded
afterward. TLS 1.3 mandates PFS by requiring ephemeral key exchange, eliminating static
RSA key transport.")

;;; ===========================================================================
;;; Section 8: Public Key Infrastructure
;;; ===========================================================================

(defnode *certificate-authority* public-key-infrastructure
  :name "Certificate Authority"
  :description "A trusted entity that issues digital certificates binding public keys to
identities after verifying the certificate applicant's identity. CAs form the root of
trust in the Web PKI, with major CAs such as Let's Encrypt, DigiCert, and Sectigo issuing
certificates used by TLS-secured websites. Compromise of a CA can enable undetectable
man-in-the-middle attacks against all certificates it has issued.")

(defnode *x509-certificate* public-key-infrastructure
  :name "X.509 Certificate"
  :description "The standard format for public key certificates defined by ITU-T X.509 and
used throughout TLS, S/MIME, and code signing. An X.509 certificate binds a public key to
a subject name through a CA's digital signature and includes validity period, key usage
constraints, and extension fields. Certificate chains allow intermediate CAs to issue
certificates while maintaining trust to a root CA.")

(defnode *certificate-revocation* public-key-infrastructure
  :name "Certificate Revocation"
  :description "The process of invalidating a digital certificate before its expiration date,
typically due to key compromise, CA error, or change of affiliation. Revocation is
communicated through Certificate Revocation Lists published by CAs or the Online
Certificate Status Protocol for real-time checking. Both mechanisms have scalability
and privacy limitations that have motivated alternatives such as short-lived certificates.")

(defnode *certificate-pinning* public-key-infrastructure
  :name "Certificate Pinning"
  :description "A technique that associates a host with its expected public key or certificate,
rejecting connections presenting different certificates even if signed by trusted CAs.
Pinning mitigates risks from CA compromise or mis-issuance by narrowing the set of
accepted certificates. HTTP Public Key Pinning was deprecated in favor of Certificate
Transparency, but pinning remains used in mobile applications and high-security contexts.")

(defnode *root-of-trust* public-key-infrastructure
  :name "Root of Trust"
  :description "The foundational entity in a PKI hierarchy whose public key is implicitly
trusted, typically distributed in operating system and browser trust stores. Root CA
certificates are self-signed and undergo rigorous auditing requirements such as WebTrust
and ETSI standards. The security of the entire certificate chain depends on the integrity
of root CA private keys, which are typically stored in hardware security modules.")

(defnode *certificate-transparency* public-key-infrastructure
  :name "Certificate Transparency"
  :description "An ecosystem of publicly auditable, append-only logs that record all issued
TLS certificates, enabling domain owners to detect unauthorized certificate issuance.
Certificate Transparency was developed by Google and standardized in RFC 6962, with all
major browsers requiring CT compliance for new certificates. CT logs use Merkle tree
structures to provide cryptographic proof of log integrity and inclusion.")

;;; ===========================================================================
;;; Section 9: Digital Signature Schemes
;;; ===========================================================================

(defnode *rsa-signature* digital-signature-scheme
  :name "RSA Signature"
  :description "A digital signature scheme based on the RSA cryptosystem using PKCS#1 v1.5 or
PSS padding. RSA signatures are computed by encrypting a hash of the message with the
signer's private key, and verified using the corresponding public key. RSA-PSS provides
provable security under the RSA assumption and is recommended over PKCS#1 v1.5 which has
known theoretical weaknesses in certain contexts.")

(defnode *ecdsa-signature* digital-signature-scheme
  :name "ECDSA"
  :description "The Elliptic Curve Digital Signature Algorithm, an adaptation of DSA to
elliptic curve groups standardized in FIPS 186-4. ECDSA provides equivalent security to
RSA signatures with significantly smaller key and signature sizes, making it dominant in
TLS certificates, code signing, and cryptocurrency systems. It requires a cryptographically
secure random nonce per signature, with nonce reuse enabling private key recovery.")

(defnode *eddsa-signature* digital-signature-scheme
  :name "EdDSA"
  :description "The Edwards-curve Digital Signature Algorithm, a deterministic signature scheme
using twisted Edwards curves, primarily Ed25519 and Ed448. EdDSA eliminates the need for
a random nonce by deriving it deterministically from the private key and message, preventing
the catastrophic nonce-reuse vulnerability of ECDSA. Ed25519 offers fast signing and
verification with strong side-channel resistance and compact 64-byte signatures.")

(defnode *schnorr-signature* digital-signature-scheme
  :name "Schnorr Signature"
  :description "A digital signature scheme proposed by Claus-Peter Schnorr based on the
discrete logarithm problem, notable for its simplicity and provable security. Schnorr
signatures support efficient multi-signature aggregation and threshold signing, making them
valuable for cryptocurrency protocols. After the relevant patents expired, Schnorr
signatures were adopted in Bitcoin's Taproot upgrade and influence modern designs
including EdDSA.")

;;; ===========================================================================
;;; Section 10: Cryptographic Protocols
;;; ===========================================================================

(defnode *tls-1-3-protocol* cryptographic-protocol
  :name "TLS 1.3"
  :description "The latest version of the Transport Layer Security protocol, standardized in
RFC 8446 in 2018, providing encrypted communication between internet applications. TLS 1.3
reduces handshake latency to one round trip, mandates perfect forward secrecy, removes
legacy cipher suites and features such as RSA key transport and CBC modes. It is the
foundation of HTTPS security for the modern web.")

(defnode *ssh-protocol-crypto* cryptographic-protocol
  :name "SSH Protocol"
  :description "The Secure Shell protocol providing encrypted remote login, command execution,
and file transfer over insecure networks. SSH uses a layered architecture with transport,
authentication, and connection protocols, supporting public key, password, and certificate-
based authentication. OpenSSH is the dominant implementation, used to administer the vast
majority of Unix and Linux servers worldwide.")

(defnode *ipsec-protocol* cryptographic-protocol
  :name "IPsec"
  :description "A protocol suite for securing Internet Protocol communications through
authentication and encryption at the network layer. IPsec operates in transport mode for
end-to-end protection or tunnel mode for VPN gateway-to-gateway connections, using the
Authentication Header and Encapsulating Security Payload protocols. It is the standard
protocol for site-to-site VPNs and is mandatory in IPv6 implementations.")

(defnode *pgp-protocol* cryptographic-protocol
  :name "PGP/OpenPGP"
  :description "Pretty Good Privacy and its open standard OpenPGP provide end-to-end
encryption and digital signatures for email and file protection. PGP uses a hybrid
encryption scheme combining symmetric encryption for data with asymmetric encryption for
key management, and a web of trust model for key verification. Despite usability challenges,
it remains the primary standard for encrypted email communication.")

(defnode *kerberos-protocol* cryptographic-protocol
  :name "Kerberos"
  :description "A network authentication protocol using symmetric-key cryptography and a
trusted third-party Key Distribution Center to authenticate users and services. Kerberos
uses time-limited tickets to prove identity without transmitting passwords, providing mutual
authentication and protection against replay attacks. It is the default authentication
protocol in Microsoft Active Directory and many enterprise Unix environments.")

(defnode *signal-protocol* cryptographic-protocol
  :name "Signal Protocol"
  :description "An end-to-end encryption protocol developed by Open Whisper Systems combining
the Double Ratchet algorithm, X3DH key agreement, and prekeys for asynchronous messaging.
The Signal Protocol provides forward secrecy and post-compromise security by continuously
ratcheting encryption keys with each message exchange. It is used by Signal, WhatsApp,
and Facebook Messenger, protecting billions of conversations worldwide.")

(defnode *wireguard-protocol* cryptographic-protocol
  :name "WireGuard"
  :description "A modern VPN protocol designed for simplicity and high performance with a
minimal codebase of approximately 4,000 lines of kernel code. WireGuard uses Noise
protocol framework with Curve25519 for key exchange, ChaCha20-Poly1305 for encryption,
and BLAKE2s for hashing. Its cryptokey routing design maps public keys to allowed IP
addresses, simplifying configuration compared to IPsec and OpenVPN.")

(defnode *noise-framework* cryptographic-protocol
  :name "Noise Protocol Framework"
  :description "A framework for constructing cryptographic handshake protocols by composing
Diffie-Hellman operations with symmetric encryption in predefined patterns. Noise protocols
are specified by pattern names encoding the message flow and key authentication properties.
The framework is used in WireGuard, Lightning Network, and WhatsApp, providing formally
analyzable security properties from a small set of building blocks.")

;;; ===========================================================================
;;; Section 11: Fundamental Cryptographic Concepts
;;; ===========================================================================

(defnode *symmetric-encryption-concept* cryptographic-primitive
  :name "Symmetric Encryption"
  :description "The class of encryption algorithms where the same secret key is used for both
encryption and decryption. Symmetric ciphers are orders of magnitude faster than asymmetric
ciphers and are used for bulk data encryption. Key distribution is their fundamental
challenge, typically addressed by using asymmetric cryptography or key exchange protocols
to establish the shared symmetric key.")

(defnode *asymmetric-encryption-concept* cryptographic-primitive
  :name "Asymmetric Encryption"
  :description "The class of encryption algorithms using mathematically related public and
private key pairs, where data encrypted with one key can only be decrypted with the other.
Asymmetric cryptography solves the key distribution problem but is computationally expensive
compared to symmetric algorithms. In practice, hybrid encryption uses asymmetric
cryptography only to exchange a symmetric session key.")

(defnode *key-derivation-function* cryptographic-primitive
  :name "Key Derivation Function"
  :description "A cryptographic function that derives one or more secret keys from a master
secret, password, or shared secret using a pseudorandom function. KDFs such as HKDF,
PBKDF2, scrypt, and Argon2 are essential for converting passwords into encryption keys,
deriving session keys from key exchange outputs, and generating multiple keys from a single
source. Password-based KDFs intentionally incorporate computational cost to resist
brute-force attacks.")

(defnode *random-number-generator* cryptographic-primitive
  :name "Cryptographic RNG"
  :description "A random number generator producing output indistinguishable from true
randomness, essential for generating keys, nonces, and initialization vectors. Cryptographic
RNGs combine hardware entropy sources with deterministic algorithms such as CTR-DRBG or
HMAC-DRBG. Failures in random number generation have caused catastrophic security breaches,
including the Debian OpenSSL vulnerability that weakened keys for two years.")

(defnode *zero-knowledge-proof* cryptographic-primitive
  :name "Zero-Knowledge Proof"
  :description "An interactive or non-interactive protocol that allows a prover to convince a
verifier that a statement is true without revealing any information beyond the statement's
validity. ZKPs satisfy completeness, soundness, and zero-knowledge properties and are
fundamental to privacy-preserving systems. Practical constructions include zk-SNARKs and
zk-STARKs used in cryptocurrency privacy and identity verification.")

(defnode *homomorphic-encryption* cryptographic-primitive
  :name "Homomorphic Encryption"
  :description "An encryption scheme that permits computation on ciphertexts, producing
encrypted results that when decrypted match operations performed on the plaintexts. Fully
homomorphic encryption was first constructed by Craig Gentry in 2009 based on lattice
cryptography, though practical performance remains orders of magnitude slower than
unencrypted computation. It enables privacy-preserving cloud computing and secure
multi-party computation.")

(defnode *post-quantum-cryptography* cryptographic-primitive
  :name "Post-Quantum Cryptography"
  :description "Cryptographic algorithms designed to remain secure against attacks by quantum
computers, which can break RSA and ECC using Shor's algorithm. NIST selected ML-KEM
(Kyber) for key encapsulation and ML-DSA (Dilithium) for digital signatures in its
post-quantum standardization process. Post-quantum schemes are based on lattice problems,
hash functions, code-based cryptography, and multivariate polynomials.")

(defnode *threshold-cryptography* cryptographic-primitive
  :name "Threshold Cryptography"
  :description "Cryptographic schemes that distribute a secret key among multiple parties such
that a threshold number of participants must cooperate to perform cryptographic operations.
Threshold signatures enable distributed signing without reconstructing the private key,
improving security for cryptocurrency wallets and certificate authorities. Shamir's secret
sharing provides the foundational mathematical framework for threshold schemes.")

(defnode *oblivious-transfer* cryptographic-primitive
  :name "Oblivious Transfer"
  :description "A cryptographic protocol in which a sender transfers information to a receiver
such that the sender does not learn which piece was transferred and the receiver learns
only the selected piece. Oblivious transfer is a fundamental building block for secure
multi-party computation, with Rabin's OT and 1-out-of-2 OT being the canonical variants.
It has been proven sufficient to implement any secure computation protocol.")

(defnode *secret-sharing-scheme* cryptographic-primitive
  :name "Secret Sharing"
  :description "A cryptographic technique for distributing a secret among a group of
participants, each holding a share, such that only authorized subsets can reconstruct the
secret. Shamir's secret sharing uses polynomial interpolation to implement threshold
schemes where any k-of-n shares suffice for reconstruction. Secret sharing is fundamental
to key management, secure multi-party computation, and distributed systems requiring fault
tolerance.")
