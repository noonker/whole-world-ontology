;;;; distributed-systems.lisp — Distributed systems concepts, consensus, replication, microservices, cloud

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; 1. Core Distributed Systems Concepts
;;; ===========================================================================

(defnode *cap-theorem* distributed-concept
  :name "CAP Theorem"
  :description "Brewer's theorem states that a distributed data store cannot simultaneously
provide more than two of three guarantees: consistency, availability, and partition tolerance.
Since network partitions are unavoidable in practice, real systems must choose between
consistency and availability during a partition, leading to the CP vs AP classification
of distributed databases.")

(defnode *eventual-consistency* distributed-concept
  :name "Eventual Consistency"
  :description "A weak consistency model guaranteeing that, given no new updates, all replicas
will eventually converge to the same value. Eventual consistency permits temporary divergence
between replicas in exchange for higher availability and lower latency. It is the default
model for many AP systems such as Amazon DynamoDB and Apache Cassandra, and it relies on
anti-entropy mechanisms like read repair and merkle tree comparison to resolve conflicts.")

(defnode *strong-consistency* distributed-concept
  :name "Strong Consistency"
  :description "A consistency model in which every read operation returns the most recent
write, making the system behave as if there were a single copy of the data. Strong
consistency requires coordination between replicas on every write, typically through
consensus protocols, which increases latency but simplifies application logic. Systems
like Google Spanner achieve strong consistency globally using synchronized clocks and
two-phase commit.")

(defnode *distributed-transactions* distributed-concept
  :name "Distributed Transactions"
  :description "Transactions that span multiple nodes, databases, or services while
maintaining ACID guarantees across the entire operation. Distributed transactions require
coordination protocols to ensure atomicity, since a failure on any participant must cause
the entire transaction to abort. The performance overhead of distributed coordination has
led many modern systems to adopt alternative patterns such as sagas or compensating
transactions.")

(defnode *two-phase-commit* distributed-concept
  :name "Two-Phase Commit"
  :description "An atomic commitment protocol that ensures all participants in a distributed
transaction either commit or abort together through a prepare phase and a commit phase.
In the first phase, the coordinator asks each participant to vote on whether to commit; in
the second phase, the coordinator issues a global commit or abort based on unanimous
agreement. The protocol is blocking, meaning that if the coordinator fails after the
prepare phase, participants may be left in an uncertain state until recovery.")

(defnode *saga-pattern* distributed-concept
  :name "Saga Pattern"
  :description "A pattern for managing distributed transactions as a sequence of local
transactions, each with a corresponding compensating transaction that undoes its effects
upon failure. Sagas avoid the blocking and tight coupling of two-phase commit by trading
atomicity for eventual consistency and using choreography or orchestration to coordinate
steps. Originally proposed by Garcia-Molina and Salem in 1987, sagas have become the
dominant approach for long-lived business transactions in microservice architectures.")

(defnode *vector-clock* distributed-concept
  :name "Vector Clock"
  :description "A logical clock mechanism that maintains a vector of counters, one per
process, to capture the causal ordering of events in a distributed system. Vector clocks
can determine whether two events are causally related or concurrent, unlike scalar Lamport
clocks which can only establish a total order. They are used extensively in systems like
Amazon Dynamo and Riak to detect conflicting updates to replicated data, enabling
application-level conflict resolution.")

(defnode *lamport-clock* distributed-concept
  :name "Lamport Clock"
  :description "A logical clock algorithm proposed by Leslie Lamport in 1978 that assigns
monotonically increasing timestamps to events in a distributed system to establish a partial
causal ordering. Each process maintains a counter that is incremented on local events and
updated to the maximum of its own counter and the received timestamp on message receipt.
Lamport clocks guarantee that if event A causally precedes event B then A's timestamp is
less than B's, but the converse does not hold, which limits their ability to detect
concurrency.")

(defnode *split-brain-problem* distributed-concept
  :name "Split-Brain Problem"
  :description "A failure scenario in distributed systems where a network partition divides
the cluster into two or more subgroups, each believing it is the sole active partition and
independently accepting writes. Split-brain can lead to data divergence, conflicting updates,
and corruption that is difficult to reconcile after the partition heals. Mitigation strategies
include quorum-based approaches, fencing tokens, and STONITH mechanisms that ensure only one
partition remains active.")

(defnode *idempotency-concept* distributed-concept
  :name "Idempotency"
  :description "The property of an operation whereby applying it multiple times produces the
same result as applying it once, making it safe to retry without unintended side effects.
Idempotency is essential in distributed systems because network failures and message
retransmissions can cause duplicate delivery of requests. Techniques for achieving
idempotency include using unique request identifiers, conditional writes, and
deduplication at the receiver.")

(defnode *exactly-once-delivery* distributed-concept
  :name "Exactly-Once Delivery"
  :description "A message delivery semantic guaranteeing that each message is processed
exactly one time, neither lost nor duplicated. True exactly-once delivery is impossible in
the general case due to the Two Generals Problem, but practical systems approximate it
through a combination of at-least-once delivery and idempotent processing or transactional
outbox patterns. Frameworks like Apache Kafka and Apache Flink provide exactly-once
semantics within their processing boundaries through careful state management and
two-phase commit.")

(defnode *at-least-once-delivery* distributed-concept
  :name "At-Least-Once Delivery"
  :description "A message delivery semantic guaranteeing that every message is delivered one
or more times, ensuring no message is lost but permitting duplicates. At-least-once delivery
is achieved through acknowledgment mechanisms and sender-side retransmission upon timeout.
It is simpler to implement than exactly-once semantics and is widely used in message queues
and event streaming platforms, with consumers expected to handle duplicate messages through
idempotent processing.")

;;; ===========================================================================
;;; 2. Consensus Algorithms
;;; ===========================================================================

(defnode *paxos-algorithm* consensus-algorithm
  :name "Paxos"
  :description "A family of consensus protocols proposed by Leslie Lamport that enables a
group of unreliable processes to agree on a single value despite failures. Paxos operates
through proposers, acceptors, and learners, using a two-phase protocol of prepare and accept
to reach agreement. While provably correct and foundational to distributed systems theory,
Paxos is notoriously difficult to understand and implement correctly, leading to the
development of more approachable alternatives like Raft.")

(defnode *raft-algorithm* consensus-algorithm
  :name "Raft"
  :description "A consensus algorithm designed by Diego Ongaro and John Ousterhout as an
understandable alternative to Paxos, decomposing consensus into leader election, log
replication, and safety subproblems. Raft elects a single leader that manages a replicated
log, accepting client requests and replicating entries to followers. Its explicit leadership
and strong invariants make it significantly easier to implement and reason about than Paxos,
and it has been adopted by systems including etcd, CockroachDB, and TiKV.")

(defnode *pbft-algorithm* consensus-algorithm
  :name "Practical Byzantine Fault Tolerance"
  :description "A consensus algorithm designed by Castro and Liskov that enables a distributed
system to reach agreement even when up to one-third of nodes exhibit arbitrary or malicious
behavior. PBFT uses a three-phase protocol of pre-prepare, prepare, and commit, requiring
a minimum of 3f+1 nodes to tolerate f Byzantine faults. While its quadratic message
complexity limits scalability, PBFT pioneered practical Byzantine consensus and influenced
blockchain protocols and permissioned distributed ledger systems.")

(defnode *zab-protocol* consensus-algorithm
  :name "ZAB Protocol"
  :description "Zookeeper Atomic Broadcast is the consensus protocol at the heart of Apache
ZooKeeper, designed to provide totally ordered broadcast with crash recovery guarantees.
ZAB operates in two modes: a discovery and synchronization phase for leader election and
state transfer, and a broadcast phase where the leader proposes and commits transactions.
It guarantees that all committed transactions are delivered in the same order to all
replicas, even across leader failures.")

(defnode *viewstamped-replication* consensus-algorithm
  :name "Viewstamped Replication"
  :description "A replication protocol developed by Oki and Liskov that provides consensus
through a primary-backup approach with view changes to handle primary failures. Each view
has a designated primary that orders requests and replicates them to backups; when the
primary fails, a view change protocol elects a new primary. Viewstamped Replication
predates both Paxos publications and Raft, and its view-change mechanism influenced the
design of many subsequent consensus protocols.")

(defnode *proof-of-work-consensus* consensus-algorithm
  :name "Proof of Work"
  :description "A Sybil-resistance mechanism used in permissionless distributed systems where
participants must expend computational effort to propose blocks, making it prohibitively
expensive to dominate consensus. Proof of work was popularized by Bitcoin, where miners
compete to find a hash below a target difficulty, with the longest chain serving as the
canonical history. While highly resilient to Byzantine failures in open networks, proof of
work consumes enormous amounts of energy and provides only probabilistic finality.")

;;; ===========================================================================
;;; 3. Replication Strategies
;;; ===========================================================================

(defnode *leader-follower-replication* replication-strategy
  :name "Leader-Follower Replication"
  :description "A replication topology in which a single designated leader node accepts all
write operations and propagates changes to one or more follower replicas. Followers serve
read requests and can be promoted to leader upon failure, providing both read scalability
and fault tolerance. This is the most common replication strategy in relational databases
such as PostgreSQL and MySQL, and it simplifies conflict resolution since all writes pass
through a single serialization point.")

(defnode *multi-leader-replication* replication-strategy
  :name "Multi-Leader Replication"
  :description "A replication strategy in which multiple nodes independently accept write
operations and asynchronously synchronize changes with each other. Multi-leader replication
reduces write latency for geographically distributed deployments by allowing local writes
at each datacenter, but introduces the fundamental challenge of write conflicts when
different leaders concurrently modify the same data. Conflict resolution approaches include
last-writer-wins, custom merge functions, and CRDTs.")

(defnode *leaderless-replication* replication-strategy
  :name "Leaderless Replication"
  :description "A replication strategy in which any node can accept both reads and writes,
with no distinguished leader, using quorum-based consistency to coordinate replicas.
Clients send writes to multiple replicas in parallel and reads query multiple replicas,
relying on configurable quorum sizes to ensure consistency guarantees. Popularized by
Amazon Dynamo and implemented in Apache Cassandra and Riak, leaderless replication offers
high availability and resilience to individual node failures.")

(defnode *synchronous-replication* replication-strategy
  :name "Synchronous Replication"
  :description "A replication approach in which the primary node waits for acknowledgment
from one or more replicas before confirming a write to the client, guaranteeing that
committed data exists on multiple nodes. Synchronous replication provides strong durability
and consistency guarantees but increases write latency proportionally to the round-trip time
to the farthest replica. Semi-synchronous variants, which require acknowledgment from only
one replica, balance durability with performance.")

(defnode *asynchronous-replication* replication-strategy
  :name "Asynchronous Replication"
  :description "A replication approach in which the primary node confirms writes to the client
immediately and propagates changes to replicas in the background without waiting for
acknowledgment. Asynchronous replication minimizes write latency and allows the system to
continue operating even when replicas are unavailable, but creates a replication lag window
during which committed data may be lost if the primary fails before propagation completes.")

;;; ===========================================================================
;;; 4. Microservice Patterns
;;; ===========================================================================

(defnode *api-gateway-pattern* microservice-pattern
  :name "API Gateway"
  :description "An architectural pattern that provides a single entry point for all client
requests to a microservice system, handling cross-cutting concerns such as authentication,
rate limiting, request routing, and protocol translation. The API gateway decouples clients
from the internal service topology, enabling independent evolution of backend services.
Implementations like Kong, AWS API Gateway, and Envoy also support request aggregation,
caching, and circuit breaking to improve reliability and performance.")

(defnode *service-mesh-concept* microservice-pattern
  :name "Service Mesh"
  :description "A dedicated infrastructure layer for managing service-to-service communication
in microservice architectures, typically implemented as a network of lightweight sidecar
proxies deployed alongside each service instance. Service meshes like Istio, Linkerd, and
Consul Connect provide observability, traffic management, mutual TLS authentication, and
resilience features without requiring changes to application code. The control plane manages
configuration and policy while the data plane handles actual network traffic.")

(defnode *circuit-breaker-pattern* microservice-pattern
  :name "Circuit Breaker Pattern"
  :description "A stability pattern that prevents cascading failures in distributed systems by
wrapping remote calls in a state machine with closed, open, and half-open states. When
failures exceed a threshold, the circuit opens and immediately fails subsequent requests
without attempting the call, giving the failing service time to recover. After a timeout
period, the circuit enters a half-open state that allows a limited number of test requests
to determine whether the downstream service has recovered.")

(defnode *event-sourcing-pattern* microservice-pattern
  :name "Event Sourcing"
  :description "An architectural pattern that persists the state of a business entity as a
sequence of immutable domain events rather than storing only the current state. The current
state is derived by replaying the event log from the beginning or from a snapshot, providing
a complete audit trail and the ability to reconstruct past states. Event sourcing enables
temporal queries, simplifies debugging of production issues, and naturally supports event-
driven integration between microservices.")

(defnode *cqrs-pattern* microservice-pattern
  :name "CQRS"
  :description "Command Query Responsibility Segregation is a pattern that separates the read
and write models of an application into distinct components, each optimized for its
respective workload. The write side processes commands through domain logic and persists
state changes, while the read side maintains denormalized projections optimized for query
performance. CQRS is often combined with event sourcing, where the event log serves as the
authoritative write model and read-side projections are built asynchronously from events.")

(defnode *sidecar-pattern* microservice-pattern
  :name "Sidecar Pattern"
  :description "A deployment pattern that co-locates a helper process alongside a primary
application container to provide supporting functionality such as logging, monitoring,
configuration management, or network proxying. The sidecar shares the same lifecycle and
network namespace as the main container, enabling transparent interception of traffic without
modifying the application. This pattern is foundational to service mesh architectures and is
natively supported by container orchestration platforms like Kubernetes through multi-
container pods.")

(defnode *service-discovery-pattern* microservice-pattern
  :name "Service Discovery"
  :description "A mechanism that enables services in a distributed system to locate and
communicate with each other without hardcoded network addresses, supporting dynamic
scaling and deployment. Client-side discovery has services query a registry directly, while
server-side discovery routes requests through a load balancer that consults the registry.
Service discovery systems like Consul, etcd, and ZooKeeper maintain a real-time registry of
service instances with health checking to ensure requests are directed only to healthy
endpoints.")

;;; ===========================================================================
;;; 5. Serverless Concepts
;;; ===========================================================================

(defnode *faas-concept* serverless-concept
  :name "Function as a Service"
  :description "A serverless computing model in which developers deploy individual functions
that are executed in response to events, with the cloud provider managing all infrastructure
including provisioning, scaling, and fault tolerance. FaaS platforms like AWS Lambda, Azure
Functions, and Google Cloud Functions automatically scale from zero to handle incoming
requests and charge only for actual compute time consumed. This event-driven execution model
excels for intermittent workloads but introduces constraints around execution duration,
statelessness, and cold start latency.")

(defnode *baas-concept* serverless-concept
  :name "Backend as a Service"
  :description "A cloud service model that provides ready-made backend functionality such as
authentication, database storage, push notifications, and file storage through APIs,
eliminating the need to build and maintain custom server-side infrastructure. BaaS platforms
like Firebase, AWS Amplify, and Supabase enable frontend and mobile developers to build
full-featured applications with minimal backend code. BaaS complements FaaS by providing
persistent state management and common backend capabilities as managed services.")

(defnode *cold-start-problem* serverless-concept
  :name "Cold Start Problem"
  :description "The latency penalty incurred when a serverless function is invoked after a
period of inactivity, requiring the platform to provision a new execution environment
including container initialization, runtime startup, and dependency loading. Cold starts
can add hundreds of milliseconds to several seconds of latency depending on the runtime
language and deployment package size. Mitigation strategies include provisioned concurrency,
keeping functions warm through periodic invocations, and using lightweight runtimes that
minimize initialization overhead.")

;;; ===========================================================================
;;; 6. Cloud Service Models
;;; ===========================================================================

(defnode *iaas-model* cloud-service-model
  :name "Infrastructure as a Service"
  :description "A cloud computing service model that provides virtualized computing resources
including virtual machines, storage, and networking over the internet on a pay-per-use basis.
IaaS gives customers maximum control over the operating system, middleware, and runtime while
the provider manages the physical hardware, hypervisors, and datacenter infrastructure.
Major IaaS providers include Amazon EC2, Google Compute Engine, and Microsoft Azure Virtual
Machines, and IaaS serves as the foundation upon which PaaS and SaaS offerings are built.")

(defnode *paas-model* cloud-service-model
  :name "Platform as a Service"
  :description "A cloud computing service model that provides a managed platform for developing,
running, and managing applications without the complexity of maintaining the underlying
infrastructure, operating systems, and middleware. PaaS offerings like Heroku, Google App
Engine, and AWS Elastic Beanstalk handle provisioning, scaling, load balancing, and patching
automatically. PaaS accelerates development velocity by abstracting operational concerns but
constrains architectural choices to the platform's supported languages, frameworks, and
services.")

(defnode *saas-model* cloud-service-model
  :name "Software as a Service"
  :description "A cloud computing service model that delivers fully managed software
applications over the internet, accessible through web browsers or APIs without local
installation or infrastructure management. SaaS providers handle all aspects of the
application lifecycle including hosting, scaling, security patching, and data backup.
Examples include Salesforce, Google Workspace, and Microsoft 365, and the SaaS model
offers subscription-based pricing, automatic updates, and multi-tenant resource efficiency.")

(defnode *caas-model* cloud-service-model
  :name "Containers as a Service"
  :description "A cloud computing service model that provides managed container orchestration
and runtime environments, sitting between IaaS and PaaS in the abstraction spectrum.
CaaS platforms like Amazon ECS, Google Kubernetes Engine, and Azure Kubernetes Service
manage the lifecycle of containerized applications including deployment, scaling, networking,
and health monitoring. CaaS offers more flexibility than PaaS for polyglot architectures
while abstracting away cluster management and infrastructure provisioning.")

;;; ===========================================================================
;;; 7. Additional Distributed Systems Concepts
;;; ===========================================================================

(defnode *message-queue-concept* distributed-concept
  :name "Message Queue"
  :description "An asynchronous communication mechanism in which producers publish messages to
a queue and consumers retrieve them independently, decoupling the sender and receiver in both
time and space. Message queues provide buffering to absorb load spikes, enable reliable
delivery through persistence and acknowledgments, and support multiple consumption patterns
including point-to-point and publish-subscribe. Systems like RabbitMQ, Apache Kafka, and
Amazon SQS serve as the backbone of event-driven and microservice architectures.")

(defnode *load-balancing-concept* distributed-concept
  :name "Load Balancing"
  :description "The process of distributing incoming network traffic or computational work
across multiple servers or resources to optimize throughput, minimize response time, and
avoid overloading any single node. Load balancers operate at various network layers, from
Layer 4 transport balancing based on IP and port to Layer 7 application balancing based on
HTTP headers and content. Algorithms include round-robin, least connections, weighted
distribution, and consistent hashing, each offering different trade-offs between simplicity,
fairness, and session affinity.")

(defnode *consistent-hashing* distributed-concept
  :name "Consistent Hashing"
  :description "A distributed hashing scheme that maps both data keys and nodes onto a shared
hash ring, assigning each key to the nearest node in the clockwise direction. When nodes are
added or removed, consistent hashing minimizes key redistribution by only remapping keys
between adjacent nodes on the ring, achieving O(K/n) expected remapping versus O(K)
for traditional modular hashing. Virtual nodes are used to improve load distribution, and
the technique is fundamental to distributed hash tables, caching systems like Memcached,
and storage systems like Cassandra.")

(defnode *gossip-protocol* distributed-concept
  :name "Gossip Protocol"
  :description "An epidemic-style communication protocol in which each node periodically
exchanges state information with a randomly selected peer, enabling decentralized
dissemination of data across a cluster. Gossip protocols provide eventual consistency with
probabilistic convergence guarantees and are highly resilient to node failures since there
is no single point of coordination. They are used for failure detection, membership
management, and state propagation in systems like Cassandra, Consul, and SWIM.")

(defnode *mapreduce-concept* distributed-concept
  :name "MapReduce"
  :description "A programming model and execution framework for processing large datasets in
parallel across a distributed cluster, decomposing computation into a map phase that applies
a function to each input record and a reduce phase that aggregates intermediate results by
key. Introduced by Google in 2004, MapReduce abstracts away the complexities of data
distribution, fault tolerance, and task scheduling. While largely superseded by more flexible
frameworks like Apache Spark for iterative workloads, MapReduce established the foundational
paradigm for distributed batch processing.")

(defnode *stream-processing-concept* distributed-concept
  :name "Stream Processing"
  :description "A data processing paradigm that operates on continuous, unbounded streams of
events in real time or near-real time, as opposed to batch processing of bounded datasets.
Stream processing engines like Apache Flink, Apache Kafka Streams, and Apache Storm provide
windowing, stateful computation, and exactly-once processing guarantees over infinite event
sequences. Stream processing is essential for use cases requiring low-latency analytics,
real-time fraud detection, and continuous ETL pipelines.")

(defnode *cdn-concept* distributed-concept
  :name "Content Delivery Network"
  :description "A geographically distributed network of proxy servers and data centers that
caches and serves content from locations close to end users, reducing latency and bandwidth
consumption on origin servers. CDNs replicate static assets, media, and increasingly dynamic
content to edge locations worldwide, using DNS-based or anycast routing to direct users to
the nearest point of presence. Providers like Cloudflare, Akamai, and AWS CloudFront also
offer DDoS protection, TLS termination, and edge computing capabilities.")

(defnode *edge-computing-concept* distributed-concept
  :name "Edge Computing"
  :description "A distributed computing paradigm that brings computation and data storage
closer to the sources of data at the network edge rather than relying on a centralized
datacenter. Edge computing reduces latency for time-sensitive applications, decreases
bandwidth costs by processing data locally, and improves privacy by keeping sensitive data
near its origin. It is critical for IoT deployments, autonomous vehicles, augmented reality,
and industrial automation where millisecond response times and intermittent connectivity
are constraints.")
