;;;; databases.lisp — Database systems, concepts, normalization, and indexing

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Relational Databases
;;; ===========================================================================

(defnode *postgresql-db* relational-database
  :name "PostgreSQL"
  :description "An advanced open-source object-relational database system renowned for its
extensibility, standards compliance, and robust support for complex queries. PostgreSQL
implements multiversion concurrency control (MVCC) for high-performance transaction
isolation and supports advanced data types including JSON, arrays, and geometric primitives.
Its write-ahead logging and point-in-time recovery mechanisms provide exceptional durability
and fault tolerance for mission-critical workloads.")

(defnode *mysql-db* relational-database
  :name "MySQL"
  :description "A widely deployed open-source relational database that serves as the backbone of
countless web applications and is a core component of the LAMP stack. MySQL offers
pluggable storage engines, with InnoDB providing ACID-compliant transactions and
row-level locking while MyISAM offers fast read-heavy performance. Its replication
capabilities support primary-replica topologies for horizontal read scaling and high
availability configurations.")

(defnode *oracle-db* relational-database
  :name "Oracle Database"
  :description "A proprietary enterprise relational database system developed by Oracle Corporation,
known for its comprehensive feature set and scalability in large-scale deployments.
Oracle Database provides Real Application Clusters (RAC) for shared-storage clustering,
Automatic Storage Management, and sophisticated optimizer statistics for complex query
planning. Its flashback technology enables point-in-time recovery at the row, table,
and database levels without requiring full backup restoration.")

(defnode *sql-server-db* relational-database
  :name "Microsoft SQL Server"
  :description "A relational database management system developed by Microsoft, tightly integrated
with the Windows ecosystem and the .NET framework. SQL Server features the columnstore
index for analytical workloads, Always On availability groups for high availability,
and in-memory OLTP for latency-sensitive transaction processing. Its integration with
SQL Server Analysis Services, Integration Services, and Reporting Services provides
a comprehensive data platform for enterprise environments.")

(defnode *sqlite-db* relational-database
  :name "SQLite"
  :description "A self-contained, serverless, zero-configuration relational database engine that
stores an entire database as a single cross-platform file. SQLite is the most widely
deployed database engine in the world, embedded in mobile operating systems, web
browsers, and countless desktop applications. Its transactional semantics are
serializable by default, and its compact footprint makes it ideal for edge computing,
testing, and scenarios where a client-server architecture is unnecessary.")

;;; ===========================================================================
;;; Document Databases
;;; ===========================================================================

(defnode *mongodb* document-database
  :name "MongoDB"
  :description "A general-purpose document-oriented database that stores data as flexible BSON
(Binary JSON) documents with dynamic schemas. MongoDB supports horizontal scaling
through automatic sharding, replica sets for high availability, and an expressive
aggregation framework for complex data transformations and analytics. Its flexible
document model allows nested objects and arrays, eliminating the need for expensive
join operations common in relational systems.")

(defnode *couchdb* document-database
  :name "Apache CouchDB"
  :description "A document-oriented database that uses JSON for documents, JavaScript for
MapReduce queries, and HTTP for its RESTful API. CouchDB implements multi-version
concurrency control with an append-only storage model, making it crash-resistant
without requiring transaction logs. Its bidirectional replication protocol supports
eventual consistency across distributed nodes, making it particularly well-suited
for offline-first applications and intermittently connected environments.")

(defnode *elasticsearch-db* document-database
  :name "Elasticsearch"
  :description "A distributed search and analytics engine built on Apache Lucene, optimized for
full-text search, structured queries, and near-real-time analytics at scale.
Elasticsearch stores data as JSON documents partitioned across shards with
configurable replication for fault tolerance. Its inverted index architecture
enables sub-second search latency across billions of documents, and its
integration with Kibana, Logstash, and Beats forms the Elastic Stack for
observability and security analytics.")

;;; ===========================================================================
;;; Key-Value Stores
;;; ===========================================================================

(defnode *redis-db* key-value-store
  :name "Redis"
  :description "An in-memory data structure store that functions as a database, cache, message
broker, and streaming engine. Redis supports rich data structures including strings,
hashes, lists, sets, sorted sets, bitmaps, and HyperLogLogs, with atomic operations
on each type. Its single-threaded event loop delivers sub-millisecond latency, while
optional persistence through RDB snapshots and append-only file logging provides
configurable durability guarantees.")

(defnode *memcached-db* key-value-store
  :name "Memcached"
  :description "A high-performance distributed memory object caching system designed to speed up
dynamic web applications by alleviating database load. Memcached implements a simple
key-value store with a slab allocator for efficient memory management and a consistent
hashing algorithm for distributing keys across a cluster. Its protocol simplicity and
multithreaded architecture make it exceptionally fast for read-heavy caching workloads,
though it provides no persistence or data structure complexity beyond opaque byte arrays.")

(defnode *dynamodb* key-value-store
  :name "Amazon DynamoDB"
  :description "A fully managed NoSQL key-value and document database service provided by Amazon
Web Services that delivers single-digit millisecond performance at any scale.
DynamoDB uses consistent hashing for partition management and supports both
eventually consistent and strongly consistent reads across automatically replicated
data. Its capacity can be provisioned explicitly or scaled on-demand, and DynamoDB
Streams enables change data capture for event-driven architectures and cross-region
replication.")

;;; ===========================================================================
;;; Column-Family Stores
;;; ===========================================================================

(defnode *cassandra-db* column-family-store
  :name "Apache Cassandra"
  :description "A distributed wide-column store designed for handling large amounts of data across
many commodity servers with no single point of failure. Cassandra employs a
masterless ring architecture with consistent hashing, tunable consistency levels
per query, and a log-structured merge-tree storage engine for high write throughput.
Its data model organizes data by partition keys and clustering columns, enabling
efficient range queries within partitions while distributing data evenly across nodes.")

(defnode *hbase-db* column-family-store
  :name "Apache HBase"
  :description "A distributed, versioned, column-oriented database modeled after Google's Bigtable
paper, built on top of the Hadoop Distributed File System (HDFS). HBase provides
real-time random read and write access to very large datasets through automatic
region splitting and load balancing across a cluster of RegionServers coordinated
by ZooKeeper. Its strong consistency model and native integration with the Hadoop
ecosystem make it well-suited for sparse data storage and time-series workloads.")

;;; ===========================================================================
;;; Graph Databases
;;; ===========================================================================

(defnode *neo4j-db* graph-database
  :name "Neo4j"
  :description "A native graph database that implements the labeled property graph model with
index-free adjacency for constant-time relationship traversals. Neo4j uses the
Cypher query language, a declarative pattern-matching language optimized for
expressing complex graph traversals and path-finding operations. Its ACID-compliant
transaction model and causal clustering architecture support both transactional and
analytical graph workloads in production environments.")

(defnode *janusgraph-db* graph-database
  :name "JanusGraph"
  :description "An open-source, distributed graph database optimized for storing and querying
graphs containing hundreds of billions of vertices and edges across a multi-machine
cluster. JanusGraph supports Apache TinkerPop and the Gremlin graph traversal
language, with pluggable storage backends including Apache Cassandra, Apache HBase,
and Oracle Berkeley DB. Its integration with Apache Spark enables graph analytics
at scale through the OLAP traversal engine.")

;;; ===========================================================================
;;; Database Concepts
;;; ===========================================================================

(defnode *acid-properties* database-concept
  :name "ACID Properties"
  :description "The four guarantees that define reliable transaction processing in database systems:
Atomicity ensures transactions are all-or-nothing, Consistency maintains database
invariants, Isolation prevents concurrent transactions from interfering with each
other, and Durability guarantees committed data survives system failures. These
properties form the foundation of correctness in relational database systems and
are typically implemented through write-ahead logging and lock-based concurrency control.")

(defnode *base-properties* database-concept
  :name "BASE Properties"
  :description "An alternative consistency model to ACID adopted by many distributed NoSQL systems,
standing for Basically Available, Soft state, and Eventually consistent. BASE trades
strong consistency for availability and partition tolerance, allowing temporary
inconsistencies that converge over time through conflict resolution mechanisms.
This approach enables higher throughput and availability in geographically distributed
systems where network partitions are an expected operational condition.")

(defnode *cap-theorem-db* database-concept
  :name "CAP Theorem"
  :description "A fundamental theorem in distributed computing stating that a distributed data
store can simultaneously provide at most two of three guarantees: Consistency (every
read receives the most recent write), Availability (every request receives a response),
and Partition tolerance (the system operates despite network partitions). Since network
partitions are inevitable in distributed systems, practical designs must choose between
consistency and availability during partition events, leading to CP or AP system
classifications.")

(defnode *sql-language-concept* database-concept
  :name "Structured Query Language (SQL)"
  :description "A domain-specific language designed for managing and manipulating data held in
relational database management systems. SQL encompasses data definition language
(DDL) for schema creation, data manipulation language (DML) for querying and
modifying data, and data control language (DCL) for access permissions. Its
declarative nature allows users to specify what data to retrieve rather than how
to retrieve it, with the query optimizer determining the most efficient execution plan.")

(defnode *transaction-concept* database-concept
  :name "Database Transaction"
  :description "A logical unit of work consisting of one or more database operations that must be
executed atomically to maintain data integrity. Transactions transition the database
from one consistent state to another and are governed by the ACID properties, with
isolation levels ranging from Read Uncommitted to Serializable providing different
trade-offs between correctness and performance. Transaction management protocols
include two-phase commit for distributed transactions and write-ahead logging for
crash recovery.")

(defnode *concurrency-control-db* database-concept
  :name "Concurrency Control"
  :description "The set of mechanisms used by database systems to ensure correct results when
multiple transactions execute simultaneously. Common approaches include pessimistic
locking with two-phase locking (2PL), optimistic concurrency control with validation
at commit time, and multiversion concurrency control (MVCC) that maintains multiple
versions of data items. The choice of concurrency control strategy directly impacts
system throughput, latency, and the types of anomalies that can occur under concurrent
access.")

(defnode *query-optimization* database-concept
  :name "Query Optimization"
  :description "The process by which a database management system determines the most efficient
execution strategy for a given SQL query from among many possible plans. The query
optimizer uses cost-based analysis considering table statistics, index availability,
join ordering, and data distribution to estimate I/O and CPU costs for candidate
plans. Modern optimizers employ dynamic programming for join enumeration, histogram-based
selectivity estimation, and adaptive query processing that can adjust plans during
execution based on runtime statistics.")

(defnode *stored-procedure-concept* database-concept
  :name "Stored Procedure"
  :description "A precompiled collection of SQL statements and procedural logic stored and executed
within the database server itself. Stored procedures reduce network round-trips by
encapsulating complex business logic on the server side and enable code reuse across
multiple applications accessing the same database. They execute with a pre-optimized
query plan and can enforce security policies through controlled data access, though
they increase coupling between application logic and the database tier.")

(defnode *trigger-concept* database-concept
  :name "Database Trigger"
  :description "A procedural callback automatically executed by the database engine in response to
specified data modification events such as INSERT, UPDATE, or DELETE operations on
a table. Triggers enforce complex integrity constraints, maintain audit trails, and
propagate changes to derived data without requiring application-level intervention.
They execute within the context of the triggering transaction and can fire before or
after the event, with row-level or statement-level granularity depending on the
database system.")

(defnode *view-concept* database-concept
  :name "Database View"
  :description "A virtual table defined by a stored SQL query that presents data from one or more
underlying base tables in a tailored format. Views provide a layer of abstraction
that simplifies complex queries, restricts access to sensitive columns or rows, and
presents a stable interface even as the underlying schema evolves. Updatable views
allow data modifications to pass through to the base tables under certain conditions,
while indexed or materialized views physically store query results for improved
read performance.")

(defnode *orm-concept* database-concept
  :name "Object-Relational Mapping (ORM)"
  :description "A programming technique that creates a virtual object database layer allowing
developers to interact with relational data using the idioms of their object-oriented
programming language. ORM frameworks such as Hibernate, SQLAlchemy, and ActiveRecord
automatically translate between object graphs and relational tuples, generating SQL
queries from method calls and mapping result sets back to language objects. While
ORMs increase developer productivity and portability, they can introduce the
object-relational impedance mismatch and generate suboptimal queries for complex
data access patterns.")

(defnode *database-sharding* database-concept
  :name "Database Sharding"
  :description "A horizontal scaling strategy that partitions data across multiple independent
database instances, called shards, each holding a disjoint subset of the total
dataset. Sharding distributes both storage and query load, enabling systems to
scale beyond the capacity of a single server by routing requests to the appropriate
shard based on a partition key. Common sharding strategies include hash-based
partitioning for uniform distribution, range-based partitioning for ordered access
patterns, and directory-based partitioning for flexible shard assignment.")

;;; ===========================================================================
;;; Normalization Forms
;;; ===========================================================================

(defnode *first-normal-form* normalization-form
  :name "First Normal Form (1NF)"
  :description "The foundational level of database normalization requiring that each column in a
relation contain only atomic (indivisible) values and that each row be uniquely
identifiable. First normal form eliminates repeating groups and multi-valued
attributes by ensuring that every field contains a single value from the column's
domain. Achieving 1NF is the prerequisite for all higher normal forms and establishes
the basic tabular structure expected by the relational model.")

(defnode *second-normal-form* normalization-form
  :name "Second Normal Form (2NF)"
  :description "A level of normalization that builds on 1NF by requiring that every non-key
attribute be fully functionally dependent on the entire primary key, not just
a subset of it. Second normal form eliminates partial dependencies that arise in
tables with composite primary keys, where some attributes depend on only one
component of the key. Decomposing such tables removes redundancy and update
anomalies associated with partial key dependencies.")

(defnode *third-normal-form* normalization-form
  :name "Third Normal Form (3NF)"
  :description "A normalization level requiring that a relation be in 2NF and that every non-key
attribute depend directly on the primary key rather than on another non-key attribute.
Third normal form eliminates transitive dependencies, where attribute A determines B
and B determines C, creating an indirect dependency of C on A. Most practical database
designs target 3NF as the standard level of normalization, balancing data integrity
against query complexity.")

(defnode *bcnf-form* normalization-form
  :name "Boyce-Codd Normal Form (BCNF)"
  :description "A stricter version of third normal form requiring that for every non-trivial
functional dependency X -> Y, the determinant X must be a superkey. BCNF addresses
anomalies that can persist in 3NF when a non-key attribute is part of a candidate key
that determines another attribute. While BCNF decomposition always achieves lossless
joins, it may not preserve all functional dependencies, requiring careful analysis
during schema design.")

(defnode *fourth-normal-form* normalization-form
  :name "Fourth Normal Form (4NF)"
  :description "A normalization level beyond BCNF that eliminates non-trivial multivalued dependencies
by requiring that for every multivalued dependency X ->> Y, X is a superkey. Fourth
normal form addresses redundancy arising when a relation contains two or more
independent multivalued facts about an entity, such as an employee's skills and
spoken languages stored in the same table. Decomposition into 4NF separates each
independent multivalued relationship into its own relation.")

(defnode *fifth-normal-form* normalization-form
  :name "Fifth Normal Form (5NF)"
  :description "The highest standard normal form, also known as projection-join normal form (PJ/NF),
which eliminates redundancy caused by join dependencies that are not implied by
candidate keys. A relation is in 5NF if every join dependency is a consequence of
its candidate keys, meaning the relation cannot be losslessly decomposed into smaller
relations. Fifth normal form is primarily of theoretical interest, as the join
dependencies it addresses are rare in practice and difficult to identify without
deep domain knowledge.")

;;; ===========================================================================
;;; Index Types
;;; ===========================================================================

(defnode *b-tree-index* index-type
  :name "B-tree Index"
  :description "A balanced tree data structure that maintains sorted data and allows searches,
insertions, deletions, and sequential access in logarithmic time. B-tree indexes are
the default index type in most relational databases due to their excellent performance
for both equality and range queries on ordered data. Each internal node stores multiple
keys and child pointers, with a high branching factor that minimizes disk I/O by
keeping the tree shallow even for very large datasets.")

(defnode *hash-index* index-type
  :name "Hash Index"
  :description "An index structure that uses a hash function to map search keys directly to bucket
locations containing the corresponding data pointers. Hash indexes provide O(1)
average-case lookup time for exact-match equality queries, making them faster than
B-trees for point lookups. However, they do not support range queries or ordered
traversals, and hash collisions can degrade performance, requiring periodic
reorganization as the data volume grows.")

(defnode *bitmap-index* index-type
  :name "Bitmap Index"
  :description "An index structure that represents the existence of each distinct value in a column
as a bit vector with one bit per row in the table. Bitmap indexes are highly efficient
for low-cardinality columns in data warehousing environments, where complex ad-hoc
queries combine multiple predicates using bitwise AND, OR, and NOT operations. Their
compact representation enables significant space savings and fast multi-column
filtering, though they incur high update costs and are poorly suited for OLTP
workloads with frequent modifications.")

(defnode *full-text-index* index-type
  :name "Full-Text Index"
  :description "An inverted index structure that maps individual terms or tokens to the documents
or rows containing them, enabling efficient natural-language search queries. Full-text
indexes apply text processing pipelines including tokenization, stemming, stop-word
removal, and normalization to build the inverted term-to-document mapping. They
support relevance-ranked retrieval using algorithms such as TF-IDF and BM25, phrase
matching, proximity searches, and Boolean query operators across large text corpora.")

(defnode *spatial-index* index-type
  :name "Spatial Index"
  :description "An index structure optimized for efficiently querying geometric and geographic data
such as points, lines, polygons, and multidimensional ranges. Spatial indexes
typically use R-tree or quadtree data structures that recursively partition space
into hierarchical bounding regions for logarithmic search performance. They enable
fast nearest-neighbor queries, range searches, intersection tests, and containment
checks that are fundamental to geographic information systems, location-based
services, and computational geometry applications.")

(defnode *clustered-index* index-type
  :name "Clustered Index"
  :description "An index that determines the physical storage order of data rows in a table, ensuring
that rows with adjacent key values are stored contiguously on disk. Each table can
have at most one clustered index because the data rows themselves can only be sorted
in one order. Clustered indexes dramatically improve performance for range scans and
queries that access sequential key ranges, as they minimize disk seeks by exploiting
spatial locality, and they serve as the primary access path in systems like SQL Server
and InnoDB that use clustered index organization.")

;;; ===========================================================================
;;; Additional Database Concepts
;;; ===========================================================================

(defnode *data-warehouse-concept* database-concept
  :name "Data Warehouse"
  :description "A centralized repository that integrates data from multiple heterogeneous sources
into a unified schema optimized for analytical querying and reporting. Data warehouses
employ dimensional modeling with star or snowflake schemas, separating fact tables
containing measurable business metrics from dimension tables describing the context
of those measurements. They are optimized for read-heavy OLAP workloads with columnar
storage, materialized aggregations, and query parallelism rather than the transactional
consistency requirements of OLTP systems.")

(defnode *data-lake-concept* database-concept
  :name "Data Lake"
  :description "A large-scale storage repository that holds vast amounts of raw data in its native
format, including structured, semi-structured, and unstructured data, until it is
needed for analysis. Unlike data warehouses that enforce schema-on-write, data lakes
use a schema-on-read approach that preserves data fidelity and enables diverse
analytical use cases. Data lakes typically leverage distributed file systems or object
storage such as HDFS or Amazon S3, with processing frameworks like Apache Spark
providing compute capabilities over the stored data.")

(defnode *etl-concept* database-concept
  :name "Extract, Transform, Load (ETL)"
  :description "A data integration process that extracts data from heterogeneous source systems,
transforms it through cleansing, deduplication, aggregation, and schema mapping,
and loads the resulting data into a target data warehouse or analytical system.
ETL pipelines are typically scheduled as batch jobs that run during off-peak hours
to minimize impact on source systems. Modern variations include ELT, which loads
raw data first and transforms it within the target system, leveraging the processing
power of cloud data platforms.")

(defnode *replication-concept-db* database-concept
  :name "Database Replication"
  :description "The process of maintaining synchronized copies of data across multiple database
instances to improve availability, fault tolerance, and read scalability. Replication
topologies include primary-replica (master-slave) for read scaling, multi-primary
(master-master) for write distribution, and cascading replication for hierarchical
propagation. Synchronous replication guarantees zero data loss at the cost of latency,
while asynchronous replication provides better performance with a window of potential
data loss during failover.")

(defnode *partitioning-concept* database-concept
  :name "Database Partitioning"
  :description "The technique of dividing a large table or index into smaller, more manageable
segments called partitions that can be accessed and maintained independently.
Partitioning strategies include range partitioning by date or key interval, list
partitioning by discrete values, hash partitioning for uniform distribution, and
composite partitioning that combines multiple strategies. Partition pruning allows
the query optimizer to scan only relevant partitions, dramatically reducing I/O for
queries that filter on the partition key.")

(defnode *materialized-view* database-concept
  :name "Materialized View"
  :description "A database object that contains the precomputed results of a query, physically
stored on disk and periodically refreshed to reflect changes in the underlying
base tables. Materialized views trade storage space and refresh overhead for
dramatically faster query response times on expensive aggregations, joins, and
complex calculations. Refresh strategies include complete rebuild, incremental
(fast) refresh using change logs, and on-demand versus scheduled refresh, with
query rewrite capabilities allowing the optimizer to transparently redirect queries
to matching materialized views.")
