;;;; operating-systems.lisp — Kernels, processes, threads, scheduling,
;;;;   memory management, file systems, IPC, and general OS concepts

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; 1. Kernel Instances
;;; ===========================================================================

(defnode *linux-kernel* monolithic-kernel
  :name "Linux Kernel"
  :description "The monolithic kernel at the heart of the Linux operating system, first released
by Linus Torvalds in 1991. Despite its monolithic architecture, the Linux kernel
supports loadable kernel modules that allow drivers and subsystems to be inserted
or removed at runtime without rebooting. Its scheduler, memory manager, and
network stack all execute in a single address space for maximum performance.")

(defnode *windows-nt-kernel* hybrid-kernel
  :name "Windows NT Kernel"
  :description "The hybrid kernel underlying all modern Windows operating systems, originating from
the Windows NT line designed by Dave Cutler at Microsoft. It combines a microkernel-like
executive layer with monolithic-style device drivers running in kernel mode, achieving
a balance between modularity and performance. The NT kernel provides the Hardware
Abstraction Layer (HAL) that isolates the OS from platform-specific hardware details.")

(defnode *xnu-kernel* hybrid-kernel
  :name "XNU Kernel"
  :description "The hybrid kernel used by macOS, iOS, and other Apple operating systems, whose name
is a recursive acronym for X is Not Unix. XNU merges the Mach microkernel for
inter-process communication and virtual memory with a BSD subsystem that provides
the POSIX API, file systems, and networking. The I/O Kit driver framework provides
an object-oriented approach to device driver development in a restricted C++ subset.")

(defnode *mach-microkernel* microkernel
  :name "Mach Microkernel"
  :description "A microkernel developed at Carnegie Mellon University in the 1980s that became one of
the most influential operating system research projects. Mach introduced the concept of
ports as first-class IPC endpoints, memory-mapped message passing via copy-on-write,
and external pagers that allow user-space servers to manage virtual memory. Its design
heavily influenced subsequent microkernels as well as the hybrid XNU kernel in macOS.")

(defnode *l4-microkernel* microkernel
  :name "L4 Microkernel"
  :description "A family of second-generation microkernels originated by Jochen Liedtke that emphasizes
minimality and high-performance IPC. L4 demonstrated that the poor IPC performance
attributed to first-generation microkernels like Mach was an implementation problem
rather than an inherent architectural limitation. Modern L4 variants such as Fiasco.OC
and seL4 are deployed in production systems ranging from mobile baseband processors to
automotive and aerospace platforms.")

(defnode *seL4-kernel* microkernel
  :name "seL4 Kernel"
  :description "A formally verified microkernel in the L4 family, developed by NICTA and later
Data61 at CSIRO. seL4 is the world's first operating system kernel with a complete
machine-checked proof of functional correctness, guaranteeing that the implementation
conforms exactly to its specification. It additionally provides verified enforcement of
integrity and confidentiality properties, making it suitable for high-assurance systems.")

;;; ===========================================================================
;;; 2. Process Concepts
;;; ===========================================================================

(defnode *process-state-model* process-concept
  :name "Process State Model"
  :description "The finite state machine that describes the lifecycle of an operating system process
through states such as new, ready, running, waiting, and terminated. Transitions
between states are triggered by events including scheduler dispatch, I/O requests,
interrupts, and process termination signals. Understanding the state model is
fundamental to reasoning about process behavior and scheduling correctness.")

(defnode *context-switch* process-concept
  :name "Context Switch"
  :description "The mechanism by which the operating system saves the state of a currently running
process or thread and restores the state of another so that execution can resume.
A context switch involves saving and loading register contents, the program counter,
stack pointer, and memory management information such as page table pointers. Context
switches introduce overhead that CPU schedulers must minimize to maintain throughput.")

(defnode *process-control-block* process-concept
  :name "Process Control Block"
  :description "A kernel data structure, also known as a task struct or process descriptor, that
stores all information the operating system needs to manage a process. The PCB
typically contains the process identifier, CPU register state, scheduling priority,
memory management information, I/O status, and accounting data. It is the primary
data structure consulted and updated during context switches and scheduling decisions.")

(defnode *fork-exec-model* process-concept
  :name "Fork-Exec Model"
  :description "The Unix process creation paradigm in which a parent process calls fork() to create
a child that is a near-exact copy of itself, and the child then calls exec() to
replace its memory image with a new program. The fork-exec separation allows the
parent to set up file descriptors, environment variables, and other resources between
the two calls. Copy-on-write optimization makes fork() efficient by deferring actual
memory duplication until a page is written.")

(defnode *zombie-process* process-concept
  :name "Zombie Process"
  :description "A process that has completed execution but still has an entry in the process table
because its parent has not yet called wait() to read its exit status. Zombie processes
consume no CPU or memory resources beyond the process table entry itself, but
accumulating zombies can exhaust the system's process ID space. Proper signal handling
and wait() calls in parent processes prevent zombie accumulation.")

(defnode *orphan-process* process-concept
  :name "Orphan Process"
  :description "A process whose parent has terminated before the child has finished executing, leaving
it without a direct parent to collect its exit status. In Unix-like systems, orphan
processes are adopted by the init process (PID 1), which periodically calls wait() to
reap their exit status and prevent them from becoming zombies. This reparenting mechanism
ensures orderly process lifecycle management even when parent processes exit prematurely.")

(defnode *daemon-process* process-concept
  :name "Daemon Process"
  :description "A background process that runs continuously without direct user interaction, typically
providing system services such as logging, networking, or job scheduling. Daemons
conventionally detach from the controlling terminal by double-forking, creating a new
session with setsid(), and closing standard file descriptors. In modern systems using
systemd or launchd, daemon management is handled by the init system through explicit
service unit files rather than the traditional self-daemonizing approach.")

(defnode *process-scheduling-concept* process-concept
  :name "Process Scheduling"
  :description "The operating system subsystem responsible for determining which ready process receives
CPU time and for how long, balancing objectives such as throughput, latency, fairness,
and deadline compliance. Process scheduling involves both long-term admission control
that governs the degree of multiprogramming and short-term dispatching that selects
the next process to run on each CPU cycle. The scheduler's policy profoundly affects
system responsiveness and overall performance characteristics.")

;;; ===========================================================================
;;; 3. Thread Concepts
;;; ===========================================================================

(defnode *kernel-thread* thread-concept
  :name "Kernel Thread"
  :description "A thread of execution that is scheduled and managed directly by the operating system
kernel, allowing independent scheduling of threads within the same process. Kernel
threads can take advantage of multiple processors because the kernel is aware of each
thread and can dispatch them to different CPUs. The trade-off is that thread creation,
destruction, and context switching require system calls, making these operations more
expensive than their user-space counterparts.")

(defnode *user-thread* thread-concept
  :name "User Thread"
  :description "A thread managed entirely in user space by a threading library without kernel
involvement, mapped onto one or more kernel threads by the threading runtime. User
threads offer extremely fast creation and context switching since no system calls
are required, but a blocking system call by one user thread can stall all threads
sharing the same kernel thread. Many-to-one and many-to-many threading models
address these trade-offs differently.")

(defnode *thread-pool* thread-concept
  :name "Thread Pool"
  :description "A concurrency pattern that maintains a collection of pre-created worker threads
waiting to execute tasks submitted to a shared work queue. Thread pools amortize
the overhead of thread creation and destruction across many short-lived tasks and
provide natural backpressure by limiting the maximum number of concurrent threads.
They are a fundamental building block in server applications, GUI frameworks, and
parallel computing libraries.")

(defnode *green-thread* thread-concept
  :name "Green Thread"
  :description "A lightweight thread scheduled by a virtual machine or language runtime rather than
the operating system kernel, named after the original Java Green Threads implementation.
Green threads enable massive concurrency with thousands or millions of threads because
their stack sizes and context switch costs are much smaller than kernel threads. Modern
incarnations include goroutines in Go, virtual threads in Java's Project Loom, and
fibers in various language runtimes.")

(defnode *mutex-concept* thread-concept
  :name "Mutex"
  :description "A mutual exclusion synchronization primitive that ensures only one thread at a time
can access a critical section of code or shared resource. When a thread acquires a
mutex, other threads attempting to acquire it will block until the owning thread
releases it. Mutexes may support features such as priority inheritance to prevent
priority inversion, recursive locking for reentrant code, and robust recovery when
the owning thread terminates unexpectedly.")

(defnode *semaphore-concept* thread-concept
  :name "Semaphore"
  :description "A synchronization primitive based on an integer counter and two atomic operations,
wait (P) and signal (V), introduced by Edsger Dijkstra. A binary semaphore functions
similarly to a mutex, while a counting semaphore can permit a configurable number of
concurrent accesses, useful for managing a pool of equivalent resources. Semaphores
are a foundational concurrency mechanism from which many higher-level synchronization
constructs such as monitors and condition variables can be built.")

;;; ===========================================================================
;;; 4. Scheduling Algorithms
;;; ===========================================================================

(defnode *round-robin-scheduling* scheduling-algorithm
  :name "Round-Robin Scheduling"
  :description "A preemptive scheduling algorithm that assigns each process a fixed time quantum and
cycles through the ready queue in circular order. When a process's quantum expires,
it is moved to the back of the queue and the next process is dispatched, ensuring
that no process can monopolize the CPU indefinitely. The choice of quantum length
is critical: too short increases context switch overhead, while too long degrades
interactive responsiveness toward first-come-first-served behavior.")

(defnode *priority-scheduling* scheduling-algorithm
  :name "Priority Scheduling"
  :description "A scheduling algorithm that assigns each process a priority value and always dispatches
the highest-priority ready process, which may be preemptive or non-preemptive depending
on the implementation. A major concern is starvation, where low-priority processes may
wait indefinitely if higher-priority processes continually arrive. Aging mechanisms that
gradually increase the priority of waiting processes are commonly employed to ensure
all processes eventually receive CPU time.")

(defnode *multilevel-queue-scheduling* scheduling-algorithm
  :name "Multilevel Queue Scheduling"
  :description "A scheduling strategy that partitions the ready queue into multiple separate queues,
each with its own scheduling algorithm and priority level. Processes are permanently
or dynamically assigned to queues based on attributes such as process type, memory
requirements, or interactive versus batch classification. The multilevel feedback queue
variant allows processes to migrate between queues based on their observed CPU burst
behavior, adapting to workload characteristics at runtime.")

(defnode *completely-fair-scheduler* scheduling-algorithm
  :name "Completely Fair Scheduler"
  :description "The default CPU scheduler in the Linux kernel since version 2.6.23, designed by
Ingo Molnar based on Con Kolivas's fair scheduling concepts. CFS models an ideal
multitasking processor by maintaining a red-black tree of runnable tasks keyed by
virtual runtime, always selecting the task with the smallest accumulated virtual
runtime to run next. This approach provides proportional fair sharing without fixed
time slices and scales efficiently to large numbers of processes.")

(defnode *earliest-deadline-first* scheduling-algorithm
  :name "Earliest Deadline First"
  :description "An optimal dynamic-priority scheduling algorithm for uniprocessor systems that always
selects the ready task whose absolute deadline is nearest. EDF can achieve 100 percent
CPU utilization when the task set is feasible, making it theoretically optimal among
preemptive uniprocessor schedulers. It is widely used in soft real-time systems, though
its behavior under overload conditions can be unpredictable compared to fixed-priority
alternatives because all tasks miss deadlines simultaneously.")

(defnode *rate-monotonic-scheduling* scheduling-algorithm
  :name "Rate-Monotonic Scheduling"
  :description "A fixed-priority preemptive scheduling algorithm for periodic real-time tasks that
assigns priorities inversely proportional to task periods, so the shortest-period
task receives the highest priority. Rate-monotonic analysis provides a sufficient
schedulability bound: a task set is guaranteed schedulable if total CPU utilization
does not exceed n(2^(1/n) - 1), which converges to approximately 69.3 percent as the
number of tasks grows. RMS is foundational in hard real-time system design.")

;;; ===========================================================================
;;; 5. Memory Management
;;; ===========================================================================

(defnode *paging-concept* memory-management-concept
  :name "Paging"
  :description "A memory management scheme that divides physical memory into fixed-size frames and
virtual memory into same-sized pages, mapping pages to frames through a page table.
Paging eliminates external fragmentation because any free frame can satisfy any page
request, and it enables non-contiguous physical allocation transparent to the process.
Multi-level and inverted page tables, along with the Translation Lookaside Buffer,
address the space and time costs of page table management.")

(defnode *segmentation-concept* memory-management-concept
  :name "Segmentation"
  :description "A memory management technique that divides a process's address space into variable-length
segments corresponding to logical program units such as code, data, stack, and heap.
Each segment has a base address, limit, and protection attributes stored in a segment
descriptor table. Segmentation provides natural support for sharing and protection at
the logical level but is susceptible to external fragmentation and is often combined
with paging in modern architectures like x86.")

(defnode *page-replacement-algorithm* memory-management-concept
  :name "Page Replacement Algorithm"
  :description "An algorithm that selects which memory page to evict from physical memory when a page
fault occurs and no free frames are available. The theoretical optimum, Belady's OPT
algorithm, evicts the page that will not be used for the longest time in the future
but requires perfect knowledge of future references. Practical algorithms such as LRU,
Clock, and FIFO approximate optimal behavior using reference bits, access timestamps,
or circular buffer discipline.")

(defnode *lru-replacement* memory-management-concept
  :name "LRU Page Replacement"
  :description "A page replacement policy that evicts the page that has not been accessed for the
longest time, based on the principle of temporal locality. True LRU requires tracking
the access order of every page, which is computationally expensive, so hardware and
operating systems employ approximations such as the Clock algorithm, which uses a
reference bit and a circular pointer. LRU performs well for most workloads but can
degenerate to worst-case behavior on sequential access patterns.")

(defnode *memory-mapped-io* memory-management-concept
  :name "Memory-Mapped I/O"
  :description "A technique that maps device registers or file contents into the virtual address space
of a process, allowing I/O operations through standard load and store instructions
rather than specialized I/O instructions. Memory-mapped files enable efficient file
access by leveraging the page cache and demand paging, avoiding explicit read and write
system calls. This approach is used extensively for shared libraries, database buffer
pools, and inter-process shared memory.")

(defnode *demand-paging* memory-management-concept
  :name "Demand Paging"
  :description "A virtual memory strategy in which pages are loaded into physical memory only when they
are actually referenced, rather than loading the entire process image at startup. When
a process accesses a page not yet in memory, a page fault occurs and the kernel fetches
the page from secondary storage. Demand paging reduces memory consumption and startup
time but introduces page fault latency that must be managed through effective prefetching
and page replacement policies.")

(defnode *thrashing-concept* memory-management-concept
  :name "Thrashing"
  :description "A pathological condition in which the operating system spends the majority of its time
handling page faults rather than executing useful process instructions because the
working set of active pages exceeds available physical memory. Thrashing causes dramatic
performance degradation as the system continuously swaps pages in and out of secondary
storage. Working set models and page fault frequency algorithms detect and mitigate
thrashing by adjusting the degree of multiprogramming.")

(defnode *memory-protection* memory-management-concept
  :name "Memory Protection"
  :description "Operating system and hardware mechanisms that prevent processes from accessing memory
outside their authorized address space, enforcing isolation between processes and
between user space and kernel space. Protection is implemented through page table
permission bits (read, write, execute), privilege rings on x86 architectures, and
features such as NX (no-execute) bits that prevent code execution from data pages.
Memory protection is a cornerstone of system stability and security.")

;;; ===========================================================================
;;; 6. File Systems
;;; ===========================================================================

(defnode *ext4-filesystem* file-system-type
  :name "ext4 File System"
  :description "The fourth extended file system, the default file system for most Linux distributions,
evolved from ext2 and ext3 with backward compatibility. ext4 introduced extents for
more efficient large file storage, delayed allocation to reduce fragmentation, and
journal checksumming for improved reliability. It supports volumes up to one exbibyte
and individual files up to sixteen tebibytes, providing a mature and well-tested
storage foundation for Linux systems.")

(defnode *ntfs-filesystem* file-system-type
  :name "NTFS File System"
  :description "The New Technology File System, the primary file system of Windows NT and all
subsequent Windows operating systems, designed for reliability, security, and large
volume support. NTFS features a journaling mechanism based on a transaction log,
fine-grained access control lists for file permissions, transparent file compression
and encryption (EFS), and support for hard links and symbolic links. Its Master File
Table stores metadata for every file and directory as database-like records.")

(defnode *zfs-filesystem* file-system-type
  :name "ZFS File System"
  :description "A combined file system and logical volume manager originally developed by Sun
Microsystems, now maintained as OpenZFS across FreeBSD, Linux, and other platforms.
ZFS provides end-to-end data integrity through checksumming of all data and metadata,
copy-on-write transactional semantics, built-in RAID-Z redundancy, transparent
compression, and efficient snapshots and clones. Its storage pool model eliminates
the traditional distinction between volume management and file system layers.")

(defnode *btrfs-filesystem* file-system-type
  :name "Btrfs File System"
  :description "A copy-on-write file system for Linux that provides advanced features including
snapshots, subvolumes, built-in RAID, transparent compression, and online defragmentation.
Btrfs uses B-tree structures extensively, as reflected in its name (B-tree File System),
to manage both data and metadata with efficient copy-on-write semantics. It supports
data and metadata checksumming for integrity verification, self-healing with redundant
copies, and incremental send/receive for efficient backup and replication.")

(defnode *fat32-filesystem* file-system-type
  :name "FAT32 File System"
  :description "A legacy file system using 32-bit entries in the File Allocation Table, widely
supported across virtually all operating systems and embedded devices. FAT32's
simplicity and universal compatibility make it the standard format for removable
media such as USB flash drives and SD cards. Its limitations include a maximum file
size of four gibibytes, no journaling, no access control permissions, and
susceptibility to fragmentation under heavy write workloads.")

(defnode *xfs-filesystem* file-system-type
  :name "XFS File System"
  :description "A high-performance 64-bit journaling file system created by Silicon Graphics for
IRIX and later ported to Linux, optimized for large files and parallel I/O. XFS
uses allocation groups to enable concurrent operations across independent regions
of the file system, achieving excellent scalability on multi-core systems. It supports
delayed allocation, extent-based allocation, online growth and defragmentation, and
guaranteed-rate I/O reservations for real-time data streaming applications.")

(defnode *tmpfs-filesystem* file-system-type
  :name "tmpfs File System"
  :description "A temporary file system that stores files entirely in volatile memory and swap space
rather than on persistent storage, providing extremely fast file operations. tmpfs
dynamically grows and shrinks as files are created and deleted, consuming only as
much memory as its contents actually require. It is commonly mounted at /tmp, /run,
and /dev/shm on Linux systems for scratch data, runtime state, and POSIX shared
memory objects that do not need to survive a reboot.")

(defnode *nfs-protocol-fs* file-system-type
  :name "NFS (Network File System)"
  :description "A distributed file system protocol originally developed by Sun Microsystems that
allows clients to access files over a network as if they were on local storage.
NFS uses a stateless server design in its earlier versions (v2, v3) and introduced
stateful operation with NFSv4, which adds strong security via Kerberos, compound
operations to reduce round trips, and delegations that enable aggressive client-side
caching. NFS remains the dominant network file system in Unix and Linux environments.")

;;; ===========================================================================
;;; 7. IPC Mechanisms
;;; ===========================================================================

(defnode *pipe-ipc* ipc-mechanism
  :name "Pipe"
  :description "A unidirectional byte-stream inter-process communication channel that connects the
standard output of one process to the standard input of another. Pipes are anonymous
kernel-managed buffers created by the pipe() system call and are only accessible by
the creating process and its descendants through inherited file descriptors. They
provide a fundamental building block for composing Unix commands into pipelines and
are subject to flow control that blocks writers when the buffer is full.")

(defnode *named-pipe-ipc* ipc-mechanism
  :name "Named Pipe (FIFO)"
  :description "A named inter-process communication channel that exists as a special file in the
file system, allowing unrelated processes to communicate by opening the FIFO by
name. Unlike anonymous pipes, named pipes persist in the file system until explicitly
removed and can be accessed by any process with appropriate file permissions. They
maintain the same unidirectional byte-stream semantics as anonymous pipes but decouple
communicating processes from requiring a common ancestor.")

(defnode *message-queue-ipc* ipc-mechanism
  :name "Message Queue"
  :description "An IPC mechanism that allows processes to exchange discrete typed messages through
a kernel-managed queue identified by a key or name. POSIX message queues support
priority-ordered delivery, asynchronous notification, and message selection by type,
providing more structured communication than byte-stream pipes. System V message
queues offer similar functionality with a different API, and both variants persist
independently of the creating process until explicitly removed.")

(defnode *shared-memory-ipc* ipc-mechanism
  :name "Shared Memory"
  :description "The fastest form of inter-process communication, in which two or more processes map
the same region of physical memory into their respective virtual address spaces. Shared
memory avoids the overhead of copying data between user space and kernel space that
other IPC mechanisms incur, but requires explicit synchronization using semaphores,
mutexes, or other coordination primitives to prevent race conditions. Both POSIX
(shm_open) and System V (shmget) APIs provide shared memory facilities.")

(defnode *socket-ipc* ipc-mechanism
  :name "Socket IPC"
  :description "A versatile IPC mechanism that provides bidirectional communication endpoints, usable
both for inter-process communication on the same host via Unix domain sockets and
for network communication between different hosts via TCP/IP or UDP sockets. Unix
domain sockets offer higher throughput and lower latency than network sockets for
local communication because they bypass the network stack. The socket API's uniform
interface makes it the most widely used IPC abstraction across operating systems.")

(defnode *signal-ipc* ipc-mechanism
  :name "Signal"
  :description "An asynchronous notification mechanism that delivers a software interrupt to a process,
identified by a small integer signal number such as SIGTERM, SIGKILL, or SIGUSR1.
Signals can be sent by the kernel in response to hardware events, by other processes
using the kill() system call, or by the process itself. Signal handlers execute
asynchronously and must be written carefully to avoid reentrancy and race condition
issues, as they can interrupt almost any point in normal program execution.")

(defnode *dbus-ipc* ipc-mechanism
  :name "D-Bus"
  :description "A message bus system for inter-process communication on Linux and other Unix-like
systems, providing both a system bus for OS-level service communication and a session
bus for per-user desktop application interaction. D-Bus uses a typed binary message
protocol with method calls, signals, and property access, facilitating language-agnostic
communication between services. It serves as the primary IPC backbone for desktop
environments like GNOME and KDE as well as systemd service management.")

;;; ===========================================================================
;;; 8. General OS Concepts
;;; ===========================================================================

(defnode *system-call-interface* process-concept
  :name "System Call Interface"
  :description "The programmatic boundary between user-space applications and the operating system
kernel, through which processes request privileged services such as file I/O, process
management, and network access. System calls transition execution from user mode to
kernel mode via a software interrupt or dedicated instruction such as x86 SYSCALL,
incurring a mode switch overhead. The system call interface defines the fundamental
API contract between the OS and all applications running on it.")

(defnode *device-driver-concept* process-concept
  :name "Device Driver"
  :description "A specialized software component that provides an abstract interface between the
operating system kernel and a specific hardware device or device class. Device drivers
translate generic I/O requests from the kernel into device-specific commands, handle
hardware interrupts, and manage direct memory access transfers. In monolithic kernels,
drivers run in kernel space with full hardware access, while microkernel architectures
move drivers to user space for improved fault isolation at the cost of additional IPC.")

(defnode *bootloader-concept* process-concept
  :name "Bootloader"
  :description "The firmware or software that executes immediately after power-on or reset to
initialize hardware and load the operating system kernel into memory. The boot process
typically involves a chain of increasingly capable stages: BIOS or UEFI firmware
performs hardware initialization, then loads a second-stage bootloader like GRUB or
Windows Boot Manager, which presents boot options, loads the kernel and initial
ramdisk, and transfers control. Secure Boot uses cryptographic signatures to verify
each stage's integrity against tampering.")

(defnode *interrupt-handling* process-concept
  :name "Interrupt Handling"
  :description "The mechanism by which the CPU responds to asynchronous hardware signals or synchronous
software exceptions by suspending the current execution context and transferring control
to a registered interrupt service routine. The interrupt controller prioritizes and
delivers interrupts, and the kernel's interrupt handler performs time-critical operations
in a top-half handler before deferring extended processing to bottom-half mechanisms
such as tasklets, workqueues, or softirqs. Efficient interrupt handling is essential
for I/O responsiveness and real-time system performance.")

(defnode *real-time-os-concept* process-concept
  :name "Real-Time Operating System"
  :description "An operating system designed to guarantee that critical tasks meet strict timing
deadlines, classified as hard real-time when deadline misses cause system failure or
soft real-time when occasional misses are tolerable. RTOS kernels provide deterministic
scheduling with bounded interrupt latency, priority-based preemption, and minimal
non-preemptible critical sections. Examples include VxWorks, QNX, FreeRTOS, and the
PREEMPT_RT patch set that transforms the Linux kernel into a real-time platform.")

(defnode *containerization-concept* process-concept
  :name "Containerization"
  :description "An operating system-level virtualization technique that uses kernel features such as
namespaces and cgroups to isolate processes into lightweight containers sharing the
host kernel. Containers provide resource limits, filesystem isolation via layered
images, and network namespace separation without the overhead of full hardware
virtualization or a separate guest kernel. Docker, Podman, and container orchestration
platforms like Kubernetes have made containerization the dominant deployment model
for microservices and cloud-native applications.")
