;;;; software-engineering.lisp — Design patterns, SDLC, testing, DevOps, VCS

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Creational Design Patterns
;;; ===========================================================================

(defnode *singleton-pattern* creational-pattern
  :name "Singleton Pattern"
  :description "A creational design pattern that restricts instantiation of a class to a single
object and provides a global access point to it. Singleton is commonly used for managing
shared resources such as database connections, configuration objects, and logging services.
While simple to implement, it introduces global state and tight coupling, making testing
and concurrency more difficult in large systems.")

(defnode *factory-method-pattern* creational-pattern
  :name "Factory Method Pattern"
  :description "A creational design pattern that defines an interface for creating objects but
lets subclasses decide which class to instantiate. The factory method eliminates the need
for client code to know the concrete class being created, enabling extensibility through
polymorphism. It is widely used in frameworks where library code must create objects whose
types are specified by application-level subclasses.")

(defnode *abstract-factory-pattern* creational-pattern
  :name "Abstract Factory Pattern"
  :description "A creational design pattern providing an interface for creating families of
related objects without specifying their concrete classes. Abstract Factory is commonly
used to ensure consistent object creation across platform-specific implementations, such
as UI toolkit widgets for different operating systems. It promotes loose coupling between
client code and the concrete product implementations.")

(defnode *builder-pattern* creational-pattern
  :name "Builder Pattern"
  :description "A creational design pattern that separates the construction of a complex object
from its representation, allowing the same construction process to create different
representations. Builder is particularly useful for objects with many optional parameters,
providing a fluent interface that is more readable than telescoping constructors. It
enforces step-by-step construction and can validate the final object's invariants.")

(defnode *prototype-pattern* creational-pattern
  :name "Prototype Pattern"
  :description "A creational design pattern that creates new objects by cloning an existing
prototype instance rather than constructing from scratch. Prototype is useful when object
creation is expensive or when the system must be independent of how its products are
created and composed. It requires implementing a clone operation that must handle deep
versus shallow copy semantics carefully.")

;;; ===========================================================================
;;; Section 2: Structural Design Patterns
;;; ===========================================================================

(defnode *adapter-pattern* structural-pattern
  :name "Adapter Pattern"
  :description "A structural design pattern that allows objects with incompatible interfaces to
collaborate by wrapping one interface to match another expected by the client. Adapter is
commonly used to integrate legacy components or third-party libraries into new systems
without modifying their source code. It can be implemented through class inheritance or
object composition.")

(defnode *decorator-pattern* structural-pattern
  :name "Decorator Pattern"
  :description "A structural design pattern that attaches additional responsibilities to an
object dynamically by wrapping it in decorator objects sharing the same interface. Decorator
provides a flexible alternative to subclassing for extending functionality, following the
open-closed principle. It is exemplified by Java's I/O stream classes and middleware
pipelines in web frameworks.")

(defnode *facade-pattern* structural-pattern
  :name "Facade Pattern"
  :description "A structural design pattern that provides a simplified, unified interface to a
complex subsystem of classes. Facade reduces coupling between client code and the
subsystem's internal complexity, making the subsystem easier to use without restricting
access to its full capabilities. It is commonly used in library APIs and service layers
that abstract underlying implementation details.")

(defnode *proxy-pattern* structural-pattern
  :name "Proxy Pattern"
  :description "A structural design pattern that provides a surrogate or placeholder for another
object to control access to it. Proxies are used for lazy initialization, access control,
logging, caching, and remote object representation. Virtual proxies defer expensive object
creation until needed, protection proxies enforce access rights, and remote proxies
represent objects in different address spaces or network locations.")

(defnode *composite-pattern* structural-pattern
  :name "Composite Pattern"
  :description "A structural design pattern that composes objects into tree structures to
represent part-whole hierarchies, allowing clients to treat individual objects and
compositions uniformly. Composite is fundamental to implementing recursive structures
such as file systems, UI component trees, and document object models. It simplifies
client code by eliminating the need to distinguish between leaf and container elements.")

;;; ===========================================================================
;;; Section 3: Behavioral Design Patterns
;;; ===========================================================================

(defnode *observer-pattern* behavioral-pattern
  :name "Observer Pattern"
  :description "A behavioral design pattern defining a one-to-many dependency between objects
so that when one object changes state, all its dependents are notified and updated
automatically. Observer is the foundation of event-driven programming, publish-subscribe
systems, and reactive frameworks. It decouples the subject from its observers, enabling
independent evolution and dynamic subscription management.")

(defnode *strategy-pattern* behavioral-pattern
  :name "Strategy Pattern"
  :description "A behavioral design pattern that defines a family of interchangeable algorithms,
encapsulates each one, and makes them substitutable at runtime. Strategy enables selecting
an algorithm's behavior independently of the clients that use it, following the open-closed
principle. Common applications include sorting algorithms, compression strategies, and
payment processing methods in e-commerce systems.")

(defnode *command-pattern* behavioral-pattern
  :name "Command Pattern"
  :description "A behavioral design pattern that encapsulates a request as an object, thereby
allowing parameterization of clients with different requests, queuing, logging, and support
for undoable operations. Command decouples the object that invokes an operation from the
object that performs it. It is fundamental to implementing transaction systems, macro
recording, and undo/redo functionality in editors and applications.")

(defnode *iterator-pattern* behavioral-pattern
  :name "Iterator Pattern"
  :description "A behavioral design pattern that provides a way to access elements of an
aggregate object sequentially without exposing its underlying representation. Iterator
enables uniform traversal of different collection types and supports multiple simultaneous
traversals of the same collection. It is built into most modern programming languages
through for-each loops, generators, and standard library iterator interfaces.")

(defnode *state-pattern* behavioral-pattern
  :name "State Pattern"
  :description "A behavioral design pattern that allows an object to alter its behavior when
its internal state changes, appearing to change its class. State encapsulates state-specific
behavior in separate state objects and delegates state-dependent operations to the current
state object. It eliminates complex conditional logic for state management and is commonly
used in protocol implementations, UI workflows, and game programming.")

;;; ===========================================================================
;;; Section 4: Additional Architectural Patterns
;;; ===========================================================================

(defnode *mvc-pattern* design-pattern
  :name "Model-View-Controller"
  :description "An architectural pattern separating an application into three interconnected
components: the Model managing data and business logic, the View rendering the user
interface, and the Controller handling input and mediating between Model and View. MVC was
introduced at Xerox PARC in 1979 for Smalltalk and has become the dominant architecture
for web applications through frameworks such as Ruby on Rails, Django, and Spring MVC.")

(defnode *repository-pattern* design-pattern
  :name "Repository Pattern"
  :description "A design pattern that mediates between the domain and data mapping layers using
a collection-like interface for accessing domain objects. Repository abstracts the data
store, allowing business logic to remain independent of persistence mechanisms and enabling
substitution of data sources for testing. It is a core pattern in Domain-Driven Design and
is implemented by ORMs and data access layers.")

(defnode *dependency-injection-pattern* design-pattern
  :name "Dependency Injection"
  :description "A design pattern in which an object's dependencies are provided externally
rather than created internally, inverting the control of dependency creation. DI enables
loose coupling, testability through mock injection, and configuration-driven composition.
It is the foundational pattern of IoC containers such as Spring, Guice, and .NET's built-in
DI framework, and is essential to modern application architecture.")

;;; ===========================================================================
;;; Section 5: Methodologies
;;; ===========================================================================

(defnode *agile-methodology* design-pattern
  :name "Agile Methodology"
  :description "An iterative approach to software development emphasizing adaptive planning,
early delivery, continuous improvement, and flexible response to change, codified in the
Agile Manifesto of 2001. Agile encompasses frameworks such as Scrum, Kanban, and Extreme
Programming that prioritize working software over comprehensive documentation and customer
collaboration over contract negotiation. It has become the dominant development methodology
in the software industry.")

(defnode *waterfall-methodology* design-pattern
  :name "Waterfall Methodology"
  :description "A sequential software development methodology in which each phase must be
completed before the next begins, flowing downward through requirements, design,
implementation, testing, deployment, and maintenance. First described by Winston Royce in
1970, the waterfall model provides clear milestones and documentation but struggles to
accommodate changing requirements. It remains used in regulated industries requiring
extensive upfront documentation.")

(defnode *technical-debt-concept* design-pattern
  :name "Technical Debt"
  :description "A software engineering metaphor coined by Ward Cunningham describing the
implied cost of future rework caused by choosing expedient solutions over better approaches
that would take longer. Technical debt accumulates interest through increased maintenance
burden, decreased velocity, and higher defect rates. Managing technical debt requires
deliberate refactoring investment balanced against feature delivery pressure.")

;;; ===========================================================================
;;; Section 6: SDLC Phases
;;; ===========================================================================

(defnode *requirements-phase* sdlc-phase
  :name "Requirements Phase"
  :description "The initial SDLC phase focused on eliciting, analyzing, documenting, and
validating stakeholder needs and system requirements. Requirements engineering produces
functional and non-functional specifications that serve as the foundation for design and
testing. Techniques include interviews, use case analysis, user stories, and formal
specification methods."
  :order 1)

(defnode *design-phase* sdlc-phase
  :name "Design Phase"
  :description "The SDLC phase that transforms requirements into a blueprint for system
construction, defining architecture, components, interfaces, and data structures. Design
encompasses high-level architectural decisions and detailed component design, producing
artifacts such as UML diagrams, API specifications, and database schemas. Design reviews
help identify structural issues before implementation begins."
  :order 2)

(defnode *implementation-phase* sdlc-phase
  :name "Implementation Phase"
  :description "The SDLC phase where the system design is translated into source code through
programming, unit testing, and code review. Implementation follows coding standards,
version control practices, and continuous integration workflows. This phase typically
consumes the largest portion of development effort and produces the primary deliverable
of working software."
  :order 3)

(defnode *testing-phase* sdlc-phase
  :name "Testing Phase"
  :description "The SDLC phase dedicated to verifying that the implemented system meets its
requirements and identifying defects before deployment. Testing encompasses multiple levels
from unit and integration testing through system and acceptance testing, employing both
manual and automated approaches. Test plans trace back to requirements to ensure complete
coverage of specified functionality."
  :order 4)

(defnode *deployment-phase* sdlc-phase
  :name "Deployment Phase"
  :description "The SDLC phase that releases the validated software system into the production
environment and makes it available to end users. Deployment strategies include blue-green
deployments, canary releases, and rolling updates designed to minimize downtime and risk.
Modern DevOps practices automate deployment through continuous delivery pipelines with
automated testing gates."
  :order 5)

(defnode *maintenance-phase* sdlc-phase
  :name "Maintenance Phase"
  :description "The SDLC phase encompassing all modifications to a software system after
initial deployment, including corrective, adaptive, perfective, and preventive maintenance.
Maintenance typically consumes 60-80 percent of total software lifecycle costs and requires
understanding legacy code, regression testing, and change management. It continues until
the system is retired or replaced."
  :order 6)

(defnode *retirement-phase* sdlc-phase
  :name "Retirement Phase"
  :description "The final SDLC phase in which a software system is decommissioned, its data
migrated to replacement systems, and its infrastructure reclaimed. Retirement planning
addresses data archival, regulatory retention requirements, user transition, and dependency
management for systems that relied on the retired software. Proper retirement prevents
orphaned systems from becoming security liabilities."
  :order 7)

;;; ===========================================================================
;;; Section 7: Testing Types
;;; ===========================================================================

(defnode *unit-testing* testing-type
  :name "Unit Testing"
  :description "Testing of individual software components in isolation to verify that each unit
of code performs as designed. Unit tests are typically written by developers using frameworks
such as JUnit, pytest, or Jest, and are executed frequently as part of continuous integration.
Effective unit testing enables confident refactoring and serves as living documentation of
component behavior.")

(defnode *integration-testing* testing-type
  :name "Integration Testing"
  :description "Testing that verifies the interactions between integrated software components
or systems to detect interface defects. Integration testing approaches include big-bang,
top-down, bottom-up, and sandwich strategies, with modern practices favoring contract testing
and consumer-driven contracts. It bridges the gap between unit testing and system testing
by validating that components work correctly together.")

(defnode *system-testing* testing-type
  :name "System Testing"
  :description "Testing of the complete, integrated software system to verify that it meets
specified requirements in an environment that closely mirrors production. System testing
evaluates both functional and non-functional requirements including performance, security,
reliability, and usability. It is typically performed by a dedicated QA team using
test cases derived from requirements specifications.")

(defnode *acceptance-testing* testing-type
  :name "Acceptance Testing"
  :description "Formal testing conducted to determine whether a system satisfies its acceptance
criteria and enables the customer to decide whether to accept the system. User acceptance
testing validates that the software meets business needs from the end user's perspective.
It is the final testing phase before production deployment and often involves business
stakeholders executing real-world scenarios.")

(defnode *regression-testing* testing-type
  :name "Regression Testing"
  :description "Re-execution of previously passing tests after code changes to verify that
modifications have not introduced new defects or broken existing functionality. Regression
testing is essential for maintaining software quality during iterative development and is
heavily automated in continuous integration pipelines. Test suite optimization techniques
such as test prioritization and selection reduce execution time while maintaining
defect detection capability.")

(defnode *performance-testing* testing-type
  :name "Performance Testing"
  :description "Testing that evaluates system responsiveness, throughput, reliability, and
scalability under various workload conditions. Performance testing encompasses load testing
for expected conditions, stress testing beyond normal capacity, endurance testing for
sustained loads, and spike testing for sudden surges. Tools such as JMeter, Gatling, and
k6 simulate concurrent users to identify bottlenecks before production deployment.")

(defnode *security-testing* testing-type
  :name "Security Testing"
  :description "Testing designed to identify vulnerabilities, threats, and risks in software
systems that could lead to unauthorized access, data loss, or service disruption. Security
testing methodologies include static application security testing, dynamic application
security testing, interactive testing, and software composition analysis. It is
increasingly integrated into CI/CD pipelines as part of DevSecOps practices.")

(defnode *fuzz-testing* testing-type
  :name "Fuzz Testing"
  :description "An automated testing technique that provides invalid, unexpected, or random
data as input to a program to discover security vulnerabilities, crashes, and assertion
failures. Modern fuzzers such as AFL++ and libFuzzer use coverage-guided mutation to
efficiently explore program state space. Fuzzing has discovered thousands of
vulnerabilities in critical software including browsers, kernels, and cryptographic
libraries.")

;;; ===========================================================================
;;; Section 8: DevOps Practices
;;; ===========================================================================

(defnode *continuous-integration* devops-practice
  :name "Continuous Integration"
  :description "A software development practice where developers frequently merge code changes
into a shared repository, with each integration verified by automated builds and tests.
CI detects integration errors early, reduces merge conflicts, and provides rapid feedback
on code quality. Tools such as Jenkins, GitHub Actions, and GitLab CI automate the build-
test-report cycle triggered by every commit.")

(defnode *continuous-delivery* devops-practice
  :name "Continuous Delivery"
  :description "An extension of continuous integration that ensures software can be released
to production at any time through automated testing and deployment pipelines. Continuous
delivery maintains a deployable codebase by automating everything from build through
staging environment validation, requiring only a manual approval step for production
release. It reduces release risk and enables rapid, reliable software delivery.")

(defnode *continuous-deployment* devops-practice
  :name "Continuous Deployment"
  :description "The practice of automatically deploying every change that passes all automated
tests directly to production without manual intervention. Continuous deployment extends
continuous delivery by eliminating the manual approval gate, requiring comprehensive
automated testing and monitoring. Organizations practicing continuous deployment may
deploy tens or hundreds of times per day, with automated rollback capabilities.")

(defnode *infrastructure-as-code* devops-practice
  :name "Infrastructure as Code"
  :description "The practice of managing and provisioning computing infrastructure through
machine-readable definition files rather than manual configuration. IaC tools such as
Terraform, Ansible, and CloudFormation enable version-controlled, reproducible, and
testable infrastructure that can be reviewed, diffed, and rolled back like application code.
It eliminates configuration drift and enables consistent environments across development,
staging, and production.")

(defnode *configuration-management* devops-practice
  :name "Configuration Management"
  :description "The practice of systematically maintaining system configurations in a desired,
consistent state across all environments using automated tools. Configuration management
tools such as Ansible, Puppet, and Chef enforce idempotent configuration changes, detect
drift from desired state, and enable rapid provisioning of new systems. It is essential
for managing fleets of servers and ensuring compliance with security baselines.")

(defnode *monitoring-observability* devops-practice
  :name "Monitoring and Observability"
  :description "The practice of collecting and analyzing metrics, logs, and traces to understand
system behavior, detect anomalies, and diagnose problems in production. Observability
extends traditional monitoring by providing the ability to ask arbitrary questions about
system internals through high-cardinality telemetry data. Tools such as Prometheus,
Grafana, and OpenTelemetry form the observability stack for modern distributed systems.")

(defnode *containerization-devops* devops-practice
  :name "Containerization"
  :description "The practice of packaging applications with their dependencies into lightweight,
portable containers that provide consistent execution environments across platforms.
Docker popularized OS-level virtualization using Linux namespaces and cgroups, enabling
rapid deployment and efficient resource utilization. Containers provide process isolation,
reproducible builds, and form the deployment unit for container orchestration platforms.")

(defnode *orchestration-concept* devops-practice
  :name "Container Orchestration"
  :description "The automated management of containerized applications across clusters of
machines, handling deployment, scaling, networking, and health management. Kubernetes has
become the dominant orchestration platform, providing declarative configuration, self-
healing, service discovery, and rolling updates. Orchestration enables running thousands
of containers reliably across distributed infrastructure with automated resource scheduling.")

(defnode *site-reliability-engineering* devops-practice
  :name "Site Reliability Engineering"
  :description "A discipline originated at Google that applies software engineering principles
to infrastructure and operations problems, treating reliability as a feature. SRE defines
service level objectives, error budgets, and toil reduction practices to balance reliability
with development velocity. SRE teams own production systems, incident response, capacity
planning, and the automation that keeps services running at scale.")

;;; ===========================================================================
;;; Section 9: Version Control Concepts
;;; ===========================================================================

(defnode *git-vcs* version-control-concept
  :name "Git"
  :description "A distributed version control system created by Linus Torvalds in 2005 for
Linux kernel development, now the dominant VCS in software development. Git stores complete
repository history locally, enabling offline operation, fast branching and merging, and
cryptographic integrity verification through SHA-1 content addressing. Its distributed
model supports diverse workflows from centralized to fully decentralized collaboration.")

(defnode *branching-strategy* version-control-concept
  :name "Branching Strategy"
  :description "A convention governing how branches are created, named, and merged in a version
control system to organize parallel development streams. Common strategies include Git Flow
with feature, release, and hotfix branches, trunk-based development with short-lived feature
branches, and GitHub Flow with pull request-based review. The choice of branching strategy
significantly impacts team velocity and release predictability.")

(defnode *merge-conflict-resolution* version-control-concept
  :name "Merge Conflict Resolution"
  :description "The process of reconciling conflicting changes when integrating divergent
branches in a version control system. Conflicts arise when the same lines of code are
modified differently in branches being merged, requiring manual resolution by a developer
who understands both changes. Modern tools provide three-way merge visualization and
conflict markers, and strategies such as frequent integration reduce conflict severity.")

(defnode *code-review-practice* version-control-concept
  :name "Code Review"
  :description "A systematic examination of source code by developers other than the author,
typically conducted through pull request review before merging into the main branch. Code
review catches defects, improves code quality, spreads knowledge across the team, and
enforces coding standards and architectural guidelines. Studies consistently show code review
is among the most effective defect detection techniques in software engineering.")

(defnode *semantic-versioning* version-control-concept
  :name "Semantic Versioning"
  :description "A versioning convention using a three-part MAJOR.MINOR.PATCH number that
communicates the nature of changes: major versions for incompatible API changes, minor for
backward-compatible additions, and patch for backward-compatible fixes. Semantic versioning
enables dependency managers to automatically determine compatible version ranges. It is the
dominant versioning scheme for libraries and packages across programming language ecosystems.")
