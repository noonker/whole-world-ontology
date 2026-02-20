;;;; programming.lisp — Programming paradigms, languages, data structures,
;;;;                     algorithms, compiler concepts, and type systems

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; 1. Programming Paradigms
;;; ===========================================================================

(defnode *imperative-paradigm* programming-paradigm
  :name "Imperative Programming"
  :description "A programming paradigm in which programs consist of sequences of statements
that change program state through assignments, loops, and conditionals. Imperative programming
models computation as a series of commands that modify mutable state, closely reflecting the
fetch-decode-execute cycle of von Neumann architectures. Most mainstream languages, including
C, Java, and Python, support imperative constructs as their foundational control flow mechanism.")

(defnode *object-oriented-paradigm* programming-paradigm
  :name "Object-Oriented Programming"
  :description "A paradigm that organizes software design around objects, which encapsulate
both data and the operations that manipulate that data. Object-oriented programming relies on
four core principles: encapsulation, abstraction, inheritance, and polymorphism, enabling the
construction of modular, reusable software components. Pioneered by Simula and Smalltalk, OOP
became the dominant paradigm in industry through languages such as C++, Java, and C#.")

(defnode *functional-paradigm* programming-paradigm
  :name "Functional Programming"
  :description "A paradigm that treats computation as the evaluation of mathematical functions,
emphasizing immutability, referential transparency, and the avoidance of side effects. Functional
programming is rooted in the lambda calculus of Alonzo Church and promotes higher-order functions,
pattern matching, and algebraic data types as primary abstractions. Languages such as Haskell,
ML, and Erlang exemplify this paradigm, though functional features have been adopted widely
across multi-paradigm languages.")

(defnode *procedural-paradigm* programming-paradigm
  :name "Procedural Programming"
  :description "A paradigm derived from imperative programming that structures code into
reusable procedures or subroutines, each performing a specific task. Procedural programming
emphasizes a top-down decomposition of problems into sequences of procedure calls, with data
passed between procedures via parameters and return values. Languages such as C, Pascal, and
Fortran are canonical examples of the procedural approach to software construction.")

(defnode *logic-paradigm* programming-paradigm
  :name "Logic Programming"
  :description "A paradigm in which programs are expressed as sets of logical assertions and
rules, with computation proceeding via automated theorem proving and unification. Logic
programming, exemplified by Prolog and Datalog, declaratively specifies what is to be computed
rather than how, delegating the search strategy to the language runtime's inference engine.
This paradigm is particularly well-suited to symbolic reasoning, constraint satisfaction, and
knowledge representation tasks.")

(defnode *declarative-paradigm* programming-paradigm
  :name "Declarative Programming"
  :description "A paradigm in which programs describe the desired result rather than the
explicit sequence of steps needed to achieve it. Declarative programming encompasses functional,
logic, and constraint-based styles, abstracting away control flow and mutable state in favor of
high-level specifications. SQL, HTML, and configuration management languages like Terraform
are prominent examples of declarative approaches in widespread practical use.")

(defnode *event-driven-paradigm* programming-paradigm
  :name "Event-Driven Programming"
  :description "A paradigm in which the flow of execution is determined by events such as user
interactions, sensor inputs, or messages from other programs. Event-driven systems rely on event
loops, callbacks, and publish-subscribe patterns to decouple event producers from consumers,
enabling responsive and loosely coupled architectures. This paradigm is foundational to graphical
user interfaces, web servers, and real-time embedded systems.")

(defnode *concurrent-paradigm* programming-paradigm
  :name "Concurrent Programming"
  :description "A paradigm concerned with the composition of independently executing processes
or threads that may communicate and synchronize through shared memory, message passing, or
software transactional memory. Concurrent programming addresses the challenges of race conditions,
deadlocks, and starvation, and is essential for exploiting multi-core processors and distributed
systems. Languages such as Erlang, Go, and Rust provide first-class concurrency primitives
that encode safety guarantees at the type or runtime level.")

;;; ===========================================================================
;;; 2. Programming Languages
;;; ===========================================================================

(defnode *c-language* compiled-language
  :name "C"
  :paradigm :imperative
  :year 1972
  :description "A general-purpose systems programming language developed by Dennis Ritchie at
Bell Labs, providing low-level access to memory through pointers and a minimal runtime. C offers
direct mapping to hardware operations while maintaining portability across architectures, making
it the lingua franca of operating systems, embedded systems, and performance-critical software.
Its influence is pervasive, having shaped the syntax and semantics of C++, Java, C#, and
numerous other languages.")

(defnode *cpp-language* compiled-language
  :name "C++"
  :paradigm :multi-paradigm
  :year 1985
  :description "A general-purpose programming language created by Bjarne Stroustrup that extends
C with object-oriented features, generic programming via templates, and deterministic resource
management through RAII. C++ supports multiple paradigms including procedural, object-oriented,
and functional styles, and provides zero-cost abstractions that compile to highly efficient
machine code. It remains the language of choice for game engines, high-frequency trading systems,
compilers, and large-scale infrastructure software.")

(defnode *java-language* jit-compiled-language
  :name "Java"
  :paradigm :object-oriented
  :year 1995
  :description "A class-based, object-oriented language designed by James Gosling at Sun
Microsystems with the principle of write once, run anywhere via the Java Virtual Machine.
Java features automatic garbage collection, strong static typing, and a vast standard library,
making it a dominant choice for enterprise applications, Android development, and distributed
systems. Its platform independence, mature ecosystem, and backward compatibility have sustained
its position as one of the most widely deployed languages in production environments.")

(defnode *python-language* interpreted-language
  :name "Python"
  :paradigm :multi-paradigm
  :year 1991
  :description "A high-level, dynamically typed language created by Guido van Rossum that
emphasizes code readability through significant whitespace and a clean, expressive syntax.
Python supports procedural, object-oriented, and functional programming styles, and benefits
from an extensive ecosystem of third-party libraries for scientific computing, machine learning,
web development, and automation. Its gentle learning curve and interactive REPL have made it
the most popular language for teaching, data science, and rapid prototyping.")

(defnode *javascript-language* jit-compiled-language
  :name "JavaScript"
  :paradigm :multi-paradigm
  :year 1995
  :description "A dynamic, prototype-based scripting language created by Brendan Eich that
became the standard programming language of the World Wide Web, executing natively in all
major browsers. JavaScript supports event-driven, functional, and object-oriented programming
styles, and with the advent of Node.js has expanded to server-side development, creating a
unified language for full-stack web applications. Its asynchronous execution model, based on
an event loop and promises, is well-suited to I/O-intensive network applications.")

(defnode *rust-language* compiled-language
  :name "Rust"
  :paradigm :multi-paradigm
  :year 2015
  :description "A systems programming language developed at Mozilla Research that guarantees
memory safety and thread safety without a garbage collector through its ownership and borrowing
system. Rust's affine type system enforces at compile time that references are either uniquely
owned or immutably shared, eliminating entire classes of bugs including data races, use-after-free,
and null pointer dereferences. Its zero-cost abstractions and performance comparable to C and
C++ have driven adoption in operating systems, web browsers, and safety-critical infrastructure.")

(defnode *go-language* compiled-language
  :name "Go"
  :paradigm :imperative
  :year 2009
  :description "A statically typed, compiled language designed at Google by Robert Griesemer,
Rob Pike, and Ken Thompson that emphasizes simplicity, fast compilation, and built-in support
for concurrent programming via goroutines and channels. Go's minimalist design deliberately
omits generics (added in Go 1.18), inheritance, and exceptions in favor of composition,
interfaces, and explicit error handling. Its efficient garbage collector, static linking, and
straightforward deployment model have made it a leading choice for cloud services, container
orchestration tools, and network infrastructure.")

(defnode *haskell-language* compiled-language
  :name "Haskell"
  :paradigm :functional
  :year 1990
  :description "A purely functional programming language with non-strict evaluation semantics
and a powerful static type system featuring type inference, type classes, and higher-kinded
types. Haskell enforces referential transparency by isolating side effects in monadic contexts,
most notably the IO monad, enabling equational reasoning and aggressive compiler optimizations.
Named after the logician Haskell Curry, the language has served as a research vehicle for
advanced type system features and has influenced the design of functional features in mainstream
languages.")

(defnode *lisp-language* compiled-language
  :name "Lisp"
  :paradigm :multi-paradigm
  :year 1958
  :description "A family of programming languages with a distinctive fully parenthesized prefix
notation, originally designed by John McCarthy as a practical mathematical notation for computer
programs based on the lambda calculus. Lisp pioneered many foundational concepts in computer
science including garbage collection, dynamic typing, higher-order functions, recursion, and the
read-eval-print loop. Its homoiconic syntax, in which code and data share the same representation
as S-expressions, enables unparalleled metaprogramming capabilities through its macro system.")

(defnode *sql-language* interpreted-language
  :name "SQL"
  :paradigm :declarative
  :year 1974
  :description "A domain-specific language designed for managing and querying relational
databases, based on Edgar Codd's relational algebra and tuple relational calculus. SQL provides
a declarative interface for defining schemas, inserting and updating data, and expressing complex
queries involving joins, aggregations, subqueries, and window functions. As the standard query
language adopted by virtually all relational database management systems, SQL remains the most
widely used declarative language in the world.")

(defnode *ruby-language* interpreted-language
  :name "Ruby"
  :paradigm :object-oriented
  :year 1995
  :description "A dynamic, reflective, object-oriented language designed by Yukihiro Matsumoto
with an emphasis on programmer happiness and the principle of least astonishment. Ruby treats
everything as an object, including primitive values, and provides powerful metaprogramming
capabilities through open classes, method_missing, and blocks. The Ruby on Rails web framework
popularized convention-over-configuration and catalyzed the modern web development ecosystem,
establishing Ruby as a leading language for web applications and developer tooling.")

(defnode *swift-language* compiled-language
  :name "Swift"
  :paradigm :multi-paradigm
  :year 2014
  :description "A compiled programming language developed by Apple as a successor to Objective-C
for iOS, macOS, and server-side development, combining performance with modern language features.
Swift features optional types that eliminate null pointer exceptions, value semantics through
structs, protocol-oriented programming, and automatic reference counting for memory management.
Its progressive disclosure of complexity and interactive Playgrounds environment make it
accessible to newcomers while providing the expressive power required for systems-level
programming.")

(defnode *kotlin-language* jit-compiled-language
  :name "Kotlin"
  :paradigm :multi-paradigm
  :year 2011
  :description "A statically typed language developed by JetBrains that runs on the Java Virtual
Machine and is fully interoperable with Java while providing more concise and expressive syntax.
Kotlin addresses longstanding Java pain points with null safety enforced at the type level,
data classes, extension functions, coroutines for structured concurrency, and powerful type
inference. Designated by Google as the preferred language for Android development, Kotlin has
also gained traction in server-side, multiplatform, and scripting contexts.")

(defnode *typescript-language* jit-compiled-language
  :name "TypeScript"
  :paradigm :multi-paradigm
  :year 2012
  :description "A statically typed superset of JavaScript developed by Microsoft that compiles
to plain JavaScript and adds optional type annotations, interfaces, generics, and union types.
TypeScript's structural type system and gradual typing approach allow incremental adoption in
existing JavaScript codebases while providing IDE support for autocompletion, refactoring, and
early error detection. It has become the standard for large-scale web application development,
adopted by frameworks such as Angular, and is used extensively in both frontend and backend
JavaScript ecosystems.")

(defnode *assembly-language* compiled-language
  :name "Assembly Language"
  :paradigm :imperative
  :year 1949
  :description "A low-level programming language that uses mnemonic codes corresponding to a
processor's machine language instructions, providing a human-readable representation of the
binary operations executed by the CPU. Assembly language offers direct control over hardware
resources including registers, memory addresses, and CPU flags, and is specific to a particular
instruction set architecture. It remains essential for writing bootloaders, interrupt handlers,
real-time embedded code, and performance-critical inner loops where compiler-generated code
is insufficient.")

(defnode *php-language* interpreted-language
  :name "PHP"
  :paradigm :multi-paradigm
  :year 1995
  :description "A server-side scripting language created by Rasmus Lerdorf that became the most
widely deployed language for web development, powering content management systems such as
WordPress, Drupal, and Joomla. PHP embeds directly within HTML and provides extensive built-in
support for database connectivity, string manipulation, and session management, lowering the
barrier to dynamic web page creation. Modern PHP has evolved significantly with features such as
type declarations, attributes, fibers, and JIT compilation, while its ecosystem benefits from
the Composer package manager and the PSR interoperability standards.")

;;; ===========================================================================
;;; 3. Data Structures
;;; ===========================================================================

(defnode *array-structure* data-structure
  :name "Array"
  :description "A contiguous block of memory storing a fixed-size sequential collection of
elements of the same type, providing constant-time O(1) random access by index through
pointer arithmetic. Arrays are the most fundamental data structure in computer science,
serving as the building block for higher-level abstractions such as dynamic arrays, matrices,
and hash tables. Their cache-friendly memory layout and predictable access patterns make them
the most efficient structure for sequential and indexed operations on modern hardware.")

(defnode *linked-list-structure* data-structure
  :name "Linked List"
  :description "A linear data structure in which each element, called a node, contains a data
field and a pointer to the next node in the sequence, enabling efficient O(1) insertion and
deletion at known positions without shifting elements. Linked lists come in singly linked,
doubly linked, and circular variants, each offering different trade-offs between memory overhead
and traversal flexibility. Unlike arrays, linked lists do not support constant-time random access
and exhibit poor cache locality, but they excel when the collection size is unpredictable or
frequent structural modifications are required.")

(defnode *stack-structure* data-structure
  :name "Stack"
  :description "A last-in, first-out (LIFO) abstract data type that supports two principal
operations: push, which adds an element to the top, and pop, which removes the most recently
added element. Stacks are fundamental to program execution, underpinning function call frames,
expression evaluation, backtracking algorithms, and undo mechanisms. They can be implemented
efficiently using either arrays or linked lists, providing O(1) time complexity for both push
and pop operations.")

(defnode *queue-structure* data-structure
  :name "Queue"
  :description "A first-in, first-out (FIFO) abstract data type that supports enqueue to add
elements at the rear and dequeue to remove elements from the front, modeling sequential
processing order. Queues are essential for task scheduling, breadth-first search, buffering in
producer-consumer scenarios, and message-passing systems. Variants include priority queues,
double-ended queues (deques), and circular buffers, each providing different ordering guarantees
and performance characteristics.")

(defnode *hash-table-structure* data-structure
  :name "Hash Table"
  :description "A data structure that maps keys to values using a hash function to compute an
index into an array of buckets, providing expected O(1) time complexity for insertion, deletion,
and lookup operations. Hash tables must handle collisions through strategies such as chaining,
open addressing with linear or quadratic probing, or Robin Hood hashing. They are among the most
widely used data structures in practice, underlying dictionaries, sets, caches, and database
indexes, though their worst-case performance degrades to O(n) with pathological hash distributions.")

(defnode *binary-tree-structure* data-structure
  :name "Binary Tree"
  :description "A hierarchical data structure in which each node has at most two children,
referred to as the left child and right child, forming the basis for many specialized tree
structures. Binary trees support recursive algorithms for traversal (preorder, inorder,
postorder), and their structure naturally models hierarchical relationships, expression parsing,
and decision processes. The shape of a binary tree determines its performance characteristics,
with balanced trees guaranteeing O(log n) operations while degenerate trees degrade to O(n).")

(defnode *binary-search-tree* data-structure
  :name "Binary Search Tree"
  :description "A binary tree in which every node satisfies the invariant that all keys in its
left subtree are less than its own key and all keys in its right subtree are greater, enabling
efficient searching, insertion, and deletion in O(log n) average time. Binary search trees
support ordered operations such as finding minimum and maximum elements, successor and
predecessor queries, and in-order traversal yielding sorted output. Without self-balancing
mechanisms, BSTs can degenerate to linear chains, motivating variants such as AVL trees and
red-black trees.")

(defnode *heap-structure* data-structure
  :name "Heap"
  :description "A specialized tree-based data structure that satisfies the heap property:
in a max-heap, every parent node is greater than or equal to its children, while in a min-heap,
every parent is less than or equal to its children. Heaps are typically implemented as complete
binary trees stored in arrays, providing O(1) access to the extremal element and O(log n)
insertion and extraction. They are the underlying data structure for priority queues and form
the basis of heapsort, Dijkstra's shortest path algorithm, and Huffman coding.")

(defnode *graph-structure* data-structure
  :name "Graph"
  :description "A non-linear data structure consisting of vertices (nodes) connected by edges,
capable of representing arbitrary pairwise relationships between entities. Graphs may be
directed or undirected, weighted or unweighted, and are represented in memory using adjacency
matrices, adjacency lists, or edge lists, each offering different space-time trade-offs.
Graphs are the most general relational data structure in computer science, modeling networks,
social relationships, dependency structures, state machines, and knowledge bases.")

(defnode *trie-structure* data-structure
  :name "Trie"
  :description "A tree-like data structure, also known as a prefix tree, in which each node
represents a character of a key, and paths from root to leaf encode complete keys, enabling
O(m) lookup time where m is the key length independent of the number of stored keys. Tries
excel at prefix-based operations such as autocomplete, spell checking, and IP routing table
lookups, and support efficient longest-prefix matching and lexicographic ordering. Compressed
variants such as Patricia tries and radix trees reduce space overhead by merging chains of
single-child nodes.")

(defnode *bloom-filter* data-structure
  :name "Bloom Filter"
  :description "A space-efficient probabilistic data structure that tests whether an element
is a member of a set, allowing false positives but guaranteeing no false negatives. A Bloom
filter uses multiple independent hash functions to set bits in a bit array, and membership
queries check whether all corresponding bits are set. Bloom filters are widely deployed in
database query optimization, network routing, web caching, and distributed systems where the
cost of a false positive is acceptable but the space savings over exact sets are substantial.")

(defnode *skip-list-structure* data-structure
  :name "Skip List"
  :description "A probabilistic data structure that extends the sorted linked list with
multiple layers of forward pointers, enabling O(log n) expected-time search, insertion, and
deletion without the complexity of balanced tree rotations. Each element is promoted to higher
levels with a fixed probability, creating a hierarchy of increasingly sparse sublists that
allow binary-search-like behavior over a linked structure. Skip lists are used in production
systems such as Redis, LevelDB, and concurrent data structures where their simplicity and
lock-free properties offer advantages over balanced trees.")

(defnode *red-black-tree* data-structure
  :name "Red-Black Tree"
  :description "A self-balancing binary search tree in which each node carries an additional
color bit (red or black) and five invariants constrain the tree's shape, guaranteeing that
the longest path from root to any leaf is at most twice the length of the shortest. Red-black
trees provide O(log n) worst-case time for search, insertion, and deletion, with insertions
requiring at most two rotations and deletions at most three. They are the backing structure
for ordered maps and sets in many standard libraries, including the C++ STL std::map and
Java's TreeMap.")

(defnode *b-tree-structure* data-structure
  :name "B-Tree"
  :description "A self-balancing tree data structure that generalizes the binary search tree
by allowing nodes to have multiple keys and children, maintaining all leaves at the same
depth to guarantee O(log n) operations. B-trees minimize disk I/O by maximizing the branching
factor to match the block size of the storage medium, making them the dominant data structure
for database indexes and file systems. Variants include B+ trees, which store all data in
leaf nodes and link leaves for efficient range scans, and B* trees, which delay splits for
higher space utilization.")

(defnode *disjoint-set-structure* data-structure
  :name "Disjoint Set"
  :description "A data structure, also known as a union-find, that maintains a collection of
non-overlapping sets and supports two operations: find, which determines which set an element
belongs to, and union, which merges two sets into one. With the optimizations of path compression
and union by rank, the amortized time per operation approaches the inverse Ackermann function,
which is effectively constant for all practical input sizes. Disjoint sets are essential for
Kruskal's minimum spanning tree algorithm, connected component detection, and equivalence class
computation in compilers and image processing.")

;;; ===========================================================================
;;; 4. Algorithm Classes
;;; ===========================================================================

(defnode *sorting-algorithm* algorithm-class
  :name "Sorting Algorithm"
  :description "A class of algorithms that arrange elements of a collection in a specified
order, typically ascending or descending, with comparison-based sorts proven to require at
least O(n log n) comparisons in the worst case. Sorting algorithms are categorized by their
time complexity, space complexity, stability, and adaptivity, with practical choices including
quicksort for average-case performance, mergesort for guaranteed O(n log n) and stability, and
radix sort for integer keys. Sorting is one of the most studied problems in computer science
and serves as a prerequisite for many other algorithms including binary search and merge-based
operations.")

(defnode *searching-algorithm* algorithm-class
  :name "Searching Algorithm"
  :description "A class of algorithms that locate specific elements within data structures,
ranging from linear scan over unsorted collections to logarithmic binary search over sorted
arrays and constant-time hash-based lookups. Searching algorithms are fundamental to information
retrieval, database query processing, and virtually all interactive software. Advanced variants
include interpolation search for uniformly distributed data, exponential search for unbounded
collections, and search trees that combine ordering with dynamic insertion and deletion.")

(defnode *graph-algorithm* algorithm-class
  :name "Graph Algorithm"
  :description "A class of algorithms that operate on graph structures to solve problems such
as shortest path computation, minimum spanning tree construction, topological sorting, connected
component detection, and network flow optimization. Classic graph algorithms include Dijkstra's
and Bellman-Ford for shortest paths, Kruskal's and Prim's for minimum spanning trees, and
depth-first and breadth-first traversal for exploration. Graph algorithms are foundational to
network analysis, route planning, social network analysis, and compiler optimization.")

(defnode *dynamic-programming* algorithm-class
  :name "Dynamic Programming"
  :description "An algorithmic technique that solves complex problems by decomposing them into
overlapping subproblems and storing the results of each subproblem to avoid redundant
computation, trading space for time. Dynamic programming applies when a problem exhibits
optimal substructure and overlapping subproblems, and can be implemented via top-down
memoization or bottom-up tabulation. It is essential for solving problems in sequence alignment,
shortest paths, resource allocation, and combinatorial optimization that would otherwise require
exponential time.")

(defnode *greedy-algorithm* algorithm-class
  :name "Greedy Algorithm"
  :description "An algorithmic paradigm that builds a solution incrementally by making the
locally optimal choice at each step, without reconsidering previous decisions or exploring
the full solution space. Greedy algorithms are correct when the problem satisfies the greedy
choice property and optimal substructure, as in Huffman coding, Dijkstra's algorithm on
non-negative graphs, and activity selection. Their simplicity and efficiency make them
attractive, but they do not guarantee global optimality for all problems and must be proven
correct on a case-by-case basis.")

(defnode *divide-and-conquer* algorithm-class
  :name "Divide and Conquer"
  :description "An algorithmic strategy that recursively breaks a problem into two or more
subproblems of the same or related type until they become simple enough to solve directly,
then combines the subproblem solutions to produce the overall answer. The time complexity of
divide-and-conquer algorithms is characterized by recurrence relations and analyzed using the
Master Theorem or the Akra-Bazzi method. Classic examples include mergesort, quicksort, binary
search, Strassen's matrix multiplication, and the fast Fourier transform.")

(defnode *backtracking-algorithm* algorithm-class
  :name "Backtracking Algorithm"
  :description "A systematic algorithmic technique that explores all possible solution
candidates by incrementally building partial solutions and abandoning them as soon as it
determines they cannot lead to a valid complete solution, thereby pruning the search space.
Backtracking effectively performs a depth-first traversal of the implicit solution tree,
reverting state when a constraint is violated. It is the foundation for solving constraint
satisfaction problems including the N-queens puzzle, Sudoku, graph coloring, and the Boolean
satisfiability problem.")

(defnode *string-matching-algorithm* algorithm-class
  :name "String Matching Algorithm"
  :description "A class of algorithms that find occurrences of a pattern string within a larger
text string, with applications in text editors, search engines, bioinformatics, and intrusion
detection systems. Naive approaches require O(nm) time, while advanced algorithms such as
Knuth-Morris-Pratt, Boyer-Moore, and Rabin-Karp achieve O(n) or O(n+m) time through
preprocessing the pattern to skip unnecessary comparisons. The Aho-Corasick algorithm extends
single-pattern matching to simultaneous multi-pattern search using a trie-based finite automaton.")

(defnode *numerical-algorithm* algorithm-class
  :name "Numerical Algorithm"
  :description "A class of algorithms that solve problems in continuous mathematics using
finite-precision arithmetic, including root finding, numerical integration, linear algebra,
differential equation solving, and optimization. Numerical algorithms must carefully manage
floating-point error accumulation, numerical stability, and convergence rates, distinguishing
them from exact symbolic computation. Core methods include Newton-Raphson iteration, Gaussian
elimination, LU and QR decomposition, Runge-Kutta integration, and conjugate gradient methods
for sparse linear systems.")

(defnode *machine-learning-algorithm* algorithm-class
  :name "Machine Learning Algorithm"
  :description "A class of algorithms that enable computer systems to learn patterns from data
and make predictions or decisions without being explicitly programmed for each specific task.
Machine learning algorithms are broadly categorized into supervised learning, which trains on
labeled examples, unsupervised learning, which discovers hidden structure in unlabeled data,
and reinforcement learning, which optimizes behavior through trial-and-error interaction with
an environment. The field encompasses methods ranging from linear regression and decision trees
to deep neural networks and transformer architectures.")

(defnode *compression-algorithm* algorithm-class
  :name "Compression Algorithm"
  :description "A class of algorithms that reduce the size of data by encoding information
using fewer bits than the original representation, exploiting redundancy, statistical patterns,
or perceptual limitations. Lossless algorithms such as Huffman coding, Lempel-Ziv, and
arithmetic coding guarantee exact reconstruction of the original data, while lossy algorithms
such as JPEG, MP3, and video codecs sacrifice fidelity for dramatically higher compression
ratios. Compression is foundational to data storage, network communication, and multimedia
encoding, with theoretical limits established by Shannon's information theory.")

(defnode *hashing-algorithm* algorithm-class
  :name "Hashing Algorithm"
  :description "A class of algorithms that map data of arbitrary size to fixed-size values,
called hash codes or digests, serving as the computational basis for hash tables, data
integrity verification, and cryptographic protocols. Good hash functions distribute inputs
uniformly across the output space, minimize collisions, and exhibit the avalanche effect in
which small input changes produce large output changes. Applications range from hash tables and
Bloom filters in data structures to SHA-256 and BLAKE3 in cryptography, each domain imposing
different requirements on speed, collision resistance, and determinism.")

;;; ===========================================================================
;;; 5. Compiler Concepts
;;; ===========================================================================

(defnode *lexical-analysis* compiler-concept
  :name "Lexical Analysis"
  :description "The first phase of compilation in which the source code character stream is
scanned and converted into a sequence of tokens, each representing a meaningful syntactic unit
such as a keyword, identifier, literal, or operator. The lexical analyzer, or lexer, is
typically implemented as a finite automaton generated from regular expression specifications
using tools such as Lex or Flex. Lexical analysis also handles whitespace elimination, comment
stripping, and the assembly of multi-character tokens, producing the input stream consumed by
the parser.")

(defnode *parsing-concept* compiler-concept
  :name "Parsing"
  :description "The compiler phase that analyzes the token sequence produced by the lexer
according to the language's formal grammar, constructing a parse tree or abstract syntax tree
that represents the hierarchical syntactic structure of the program. Parsing algorithms are
categorized as top-down, such as recursive descent and LL parsers, or bottom-up, such as
LR, SLR, and LALR parsers, each differing in the class of grammars they can handle and their
error recovery capabilities. Parser generators such as Yacc, Bison, and ANTLR automate the
construction of parsers from grammar specifications.")

(defnode *abstract-syntax-tree* compiler-concept
  :name "Abstract Syntax Tree"
  :description "A tree representation of the syntactic structure of source code in which each
internal node represents an operator or language construct and each leaf represents an operand,
stripped of syntactic sugar such as parentheses, semicolons, and formatting. The AST serves as
the primary intermediate data structure connecting the front end and back end of a compiler,
supporting semantic analysis, type checking, optimization, and code generation through tree
traversal algorithms. ASTs are also central to refactoring tools, linters, and language servers
that need to understand and transform source code structure.")

(defnode *semantic-analysis* compiler-concept
  :name "Semantic Analysis"
  :description "The compiler phase that validates the meaning of a syntactically correct program
by performing type checking, scope resolution, name binding, and control flow analysis to
detect errors that cannot be captured by the grammar alone. Semantic analysis populates and
queries the symbol table, enforces type compatibility rules, resolves overloaded operators and
functions, and verifies that all variables are declared before use. Errors detected at this
stage, such as type mismatches and undeclared identifiers, are reported as semantic or
compile-time errors.")

(defnode *code-generation* compiler-concept
  :name "Code Generation"
  :description "The compiler phase that translates the intermediate representation of a program
into target machine code or bytecode, performing instruction selection, register allocation,
and instruction scheduling. Code generation must map abstract operations to the specific
instruction set of the target architecture while respecting calling conventions, memory
alignment constraints, and hardware pipeline characteristics. The quality of code generation
directly determines the runtime performance of compiled programs and involves solving several
NP-hard optimization problems through heuristic algorithms.")

(defnode *optimization-pass* compiler-concept
  :name "Optimization Pass"
  :description "A transformation applied to the intermediate representation or generated code
that improves program performance, reduces code size, or lowers energy consumption without
altering the program's observable behavior. Compiler optimizations operate at multiple levels,
including local optimizations within basic blocks, global optimizations across control flow
graphs, and interprocedural optimizations across function boundaries. Common techniques include
constant folding, dead code elimination, loop unrolling, inlining, strength reduction, and
vectorization, with sophisticated frameworks such as LLVM enabling modular composition of
optimization passes.")

(defnode *intermediate-representation* compiler-concept
  :name "Intermediate Representation"
  :description "An internal data structure or language used by a compiler to represent the
source program between the front end and back end phases, enabling language-independent and
target-independent optimizations. Common IR forms include three-address code, static single
assignment form, control flow graphs, and sea-of-nodes representations, each providing
different trade-offs between analysis precision and transformation convenience. The choice of
IR profoundly affects compiler architecture, with frameworks like LLVM IR and GCC's GIMPLE
demonstrating how a well-designed IR enables reuse across multiple source languages and target
architectures.")

(defnode *garbage-collection-concept* compiler-concept
  :name "Garbage Collection"
  :description "An automatic memory management technique in which the runtime system identifies
and reclaims memory occupied by objects that are no longer reachable from the program's root
set, relieving programmers from manual deallocation and eliminating entire classes of memory
errors. Garbage collection algorithms include reference counting, mark-and-sweep, copying
collectors, and generational collectors, each offering different trade-offs between throughput,
pause times, and memory overhead. Modern garbage collectors such as those in the JVM and Go
runtime employ concurrent and incremental strategies to minimize pause times in latency-sensitive
applications.")

;;; ===========================================================================
;;; 6. Type System Concepts
;;; ===========================================================================

(defnode *static-typing* type-system-concept
  :name "Static Typing"
  :description "A type discipline in which type checking is performed at compile time, requiring
that every variable, parameter, and expression has a type that is known and verified before the
program executes. Static typing catches type errors early in the development process, enables
compiler optimizations based on known data representations, and provides documentation that
aids in understanding large codebases. Languages such as Java, C, Haskell, and Rust employ
static type systems of varying expressiveness, from simple nominal typing to sophisticated
dependent and linear type systems.")

(defnode *dynamic-typing* type-system-concept
  :name "Dynamic Typing"
  :description "A type discipline in which type checking is deferred to runtime, with values
rather than variables carrying type information and type errors detected only when operations
are actually performed on incompatible types. Dynamic typing provides greater flexibility and
conciseness, enabling rapid prototyping, metaprogramming, and duck typing at the cost of
forgoing compile-time type error detection. Languages such as Python, Ruby, JavaScript, and
Lisp use dynamic typing, often complemented by optional type annotation systems for gradual
typing.")

(defnode *strong-typing* type-system-concept
  :name "Strong Typing"
  :description "A type system characteristic in which the language enforces strict rules about
how values of different types may interact, preventing implicit type conversions that could
lead to data corruption or undefined behavior. Strongly typed languages such as Python, Haskell,
and Rust raise errors rather than silently coercing incompatible types, making programs more
predictable and reducing subtle bugs. The distinction between strong and weak typing is a
continuum rather than a binary classification, with languages falling at different points based
on how aggressively they enforce type boundaries.")

(defnode *weak-typing* type-system-concept
  :name "Weak Typing"
  :description "A type system characteristic in which the language performs implicit type
conversions or coercions between different types, allowing operations on mixed types to proceed
without explicit programmer intervention. Weak typing can improve convenience for scripting
tasks but introduces risks of subtle bugs when implicit conversions produce unexpected results,
as famously demonstrated by JavaScript's type coercion rules. Languages such as C, JavaScript,
and PHP exhibit varying degrees of weak typing, with C permitting implicit pointer and integer
conversions and JavaScript coercing between strings, numbers, and booleans.")

(defnode *type-inference* type-system-concept
  :name "Type Inference"
  :description "A feature of type systems that enables the compiler to deduce the types of
expressions automatically without requiring explicit type annotations from the programmer,
using algorithms such as Hindley-Milner unification-based inference or local bidirectional type
checking. Type inference combines the safety benefits of static typing with the conciseness of
dynamic typing, reducing annotation burden while maintaining full compile-time type checking.
Languages such as Haskell, ML, Rust, and Kotlin employ type inference extensively, with the
scope of inference varying from local variable declarations to fully global principal type
inference.")

(defnode *generics-concept* type-system-concept
  :name "Generics"
  :description "A type system feature that allows types and functions to be parameterized over
other types, enabling the creation of reusable, type-safe abstractions that work with any data
type without sacrificing static type checking or requiring code duplication. Generics are
implemented through various mechanisms including type erasure in Java, monomorphization in Rust
and C++, and dictionary passing in Haskell's type class system, each presenting different
trade-offs between code size, runtime performance, and expressiveness. Also known as parametric
polymorphism in type theory, generics are essential for implementing type-safe collections,
algorithms, and higher-order abstractions.")
