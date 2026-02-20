;;;; architecture.lisp — CPU architectures, ISAs, memory types, storage, buses, GPUs

(in-package #:whole-world.computation)

;;; ===========================================================================
;;; Section 1: Foundational Architecture Concepts
;;; ===========================================================================

(defnode *von-neumann-architecture* cpu-architecture
  :name "Von Neumann Architecture"
  :description "The predominant computer architecture model proposed by John von Neumann in
1945, in which a single shared memory stores both program instructions and data. The
von Neumann bottleneck arises from the limited bandwidth between the CPU and memory, as
instructions and data must travel over the same bus. Nearly all modern general-purpose
processors are fundamentally von Neumann machines augmented with caches and pipelines to
mitigate this bottleneck."
  :bit-width nil
  :vendor nil)

(defnode *harvard-architecture* cpu-architecture
  :name "Harvard Architecture"
  :description "A computer architecture with physically separate storage and signal pathways
for instructions and data, allowing simultaneous access to both. Originally implemented in
the Harvard Mark I relay computer, this design eliminates the von Neumann bottleneck at the
cost of increased hardware complexity. Modern processors frequently employ a modified Harvard
architecture with separate L1 instruction and data caches backed by a unified main memory."
  :bit-width nil
  :vendor nil)

;;; ===========================================================================
;;; Section 2: CISC Architectures
;;; ===========================================================================

(defnode *x86-architecture* cisc-architecture
  :name "x86"
  :description "The dominant desktop and server processor architecture, originating with the
Intel 8086 in 1978 and extended to 64-bit by AMD's x86-64 specification in 2003. The x86
ISA features variable-length instructions, complex addressing modes, and a large legacy
instruction set spanning hundreds of opcodes. Modern x86 implementations decode CISC
instructions into internal RISC-like micro-operations for out-of-order superscalar
execution."
  :bit-width 64
  :vendor "Intel/AMD")

(defnode *z-architecture* cisc-architecture
  :name "z/Architecture"
  :description "IBM's mainframe processor architecture descending from the System/360 lineage
introduced in 1964, with the z/Architecture specification formalized in 2000. It features
64-bit addressing, extensive hardware-assisted virtualization through PR/SM logical
partitioning, and specialized instructions for decimal arithmetic, cryptography, and
transaction processing. z/Architecture powers IBM Z mainframes that process the majority
of the world's enterprise transaction workloads."
  :bit-width 64
  :vendor "IBM")

;;; ===========================================================================
;;; Section 3: RISC Architectures
;;; ===========================================================================

(defnode *arm-architecture* risc-architecture
  :name "ARM"
  :description "A RISC processor architecture designed by ARM Holdings, dominating the mobile,
embedded, and increasingly the server and laptop markets with over 250 billion chips shipped
as of 2023. ARM employs a fixed-length instruction encoding, a large general-purpose register
file, and conditional execution fields to reduce branch overhead. Its power-efficient design
philosophy and licensing model have made it the most widely deployed processor architecture
in history."
  :bit-width 64
  :vendor "ARM Holdings")

(defnode *mips-architecture* risc-architecture
  :name "MIPS"
  :description "A RISC architecture developed at Stanford University by John Hennessy in 1985,
historically influential in workstations, embedded systems, and networking equipment. MIPS
features a clean load-store design with fixed 32-bit instructions, delayed branch slots, and
a simple five-stage pipeline that became a canonical teaching example in computer architecture
education. The architecture has been released under open-source licensing and influenced
numerous subsequent RISC designs."
  :bit-width 64
  :vendor "MIPS Technologies")

(defnode *risc-v-architecture* risc-architecture
  :name "RISC-V"
  :description "An open-standard RISC instruction set architecture originating from UC Berkeley
in 2010, designed with a modular base-plus-extensions approach that separates a minimal integer
ISA from optional floating-point, atomic, vector, and custom extensions. RISC-V's royalty-free
licensing and frozen base specifications have driven rapid adoption in embedded systems,
academia, and increasingly in application processors. The architecture emphasizes simplicity,
extensibility, and freedom from proprietary encumbrances."
  :bit-width 64
  :vendor "RISC-V Foundation")

(defnode *power-architecture* risc-architecture
  :name "POWER"
  :description "IBM's high-performance RISC architecture originally introduced as the
Performance Optimization With Enhanced RISC design in 1990 for the RS/6000 workstation line.
POWER features simultaneous multithreading with up to eight threads per core, large caches,
high memory bandwidth, and hardware-accelerated virtualization. The architecture powers IBM's
enterprise servers and has found use in high-performance computing, including the Summit and
Sierra supercomputers."
  :bit-width 64
  :vendor "IBM")

(defnode *sparc-architecture* risc-architecture
  :name "SPARC"
  :description "The Scalable Processor Architecture, a RISC ISA originally developed by Sun
Microsystems in 1987 and notable for its register windows mechanism that accelerates procedure
calls by providing overlapping sets of registers. SPARC processors powered Sun and Fujitsu
server lines and the architecture was one of the first to be openly published as an IEEE
standard. The final major implementation, the SPARC64 XII by Fujitsu, delivered enterprise-class
reliability-availability-serviceability features."
  :bit-width 64
  :vendor "Sun/Oracle")

;;; ===========================================================================
;;; Section 4: VLIW Architectures
;;; ===========================================================================

(defnode *itanium-architecture* vliw-architecture
  :name "Itanium"
  :description "Intel's 64-bit Explicitly Parallel Instruction Computing architecture,
developed jointly with Hewlett-Packard and launched in 2001 as the IA-64 specification.
Itanium relies on the compiler to schedule independent operations into 128-bit instruction
bundles containing three operations each, shifting the burden of instruction-level parallelism
extraction from hardware to software. Despite its theoretical advantages, limited compiler
effectiveness and x86 backward-compatibility challenges curtailed its market adoption, and
Intel discontinued the product line in 2021."
  :bit-width 64
  :vendor "Intel")

;;; ===========================================================================
;;; Section 5: Instruction Set Architectures
;;; ===========================================================================

(defnode *x86-64-isa* instruction-set
  :name "x86-64"
  :description "The 64-bit extension of the x86 instruction set architecture, originally
specified by AMD as AMD64 in 2000 and subsequently adopted by Intel as Intel 64. x86-64
extends the general-purpose register file from eight to sixteen 64-bit registers, introduces
a flat 64-bit virtual address space supporting up to 256 terabytes, and adds SSE2 as a
baseline SIMD capability. It maintains full backward compatibility with 32-bit and 16-bit
x86 code through hardware legacy modes.")

(defnode *armv8-isa* instruction-set
  :name "ARMv8"
  :description "The eighth major version of the ARM instruction set architecture, introducing
the AArch64 execution state with a clean 64-bit instruction encoding alongside AArch32
backward compatibility. ARMv8 provides thirty-one 64-bit general-purpose registers, advanced
SIMD and floating-point extensions as mandatory features, and a refined exception model with
four privilege levels. Subsequent revisions including ARMv8.1 through ARMv8.9 have added
cryptographic instructions, scalable vector extensions, memory tagging, and confidential
computing capabilities.")

(defnode *mips64-isa* instruction-set
  :name "MIPS64"
  :description "The 64-bit extension of the MIPS instruction set architecture, providing
64-bit integer registers and addressing while retaining the clean three-operand load-store
design of the original MIPS ISA. MIPS64 includes hardware support for up to 256 TLB entries,
paired single and MIPS-3D SIMD extensions for multimedia workloads, and optional DSP and
virtualization modules. The ISA was widely deployed in networking equipment from Cisco,
Broadcom, and Cavium before the shift toward ARM and RISC-V in embedded markets.")

(defnode *risc-v-rv64-isa* instruction-set
  :name "RISC-V RV64"
  :description "The 64-bit base integer instruction set of the RISC-V architecture, designated
RV64I, comprising approximately fifty instructions for integer arithmetic, load-store memory
access, control flow, and system operations. RV64I serves as the mandatory foundation upon
which standard extensions are composed, including M for integer multiplication, A for atomic
operations, F and D for single and double-precision floating-point, and V for scalable vector
processing. The modular design allows implementations ranging from minimal microcontrollers
to high-performance application processors.")

(defnode *ia-64-isa* instruction-set
  :name "IA-64"
  :description "The Itanium instruction set architecture jointly developed by Intel and
Hewlett-Packard, employing the Explicitly Parallel Instruction Computing paradigm in which
128-bit bundles encode three operations with explicit dependency information via template
bits. IA-64 features 128 general-purpose registers, 128 floating-point registers, a rotating
register file for software pipelining, and a hardware branch prediction mechanism called
branch registers. The architecture also includes predicated execution on nearly all
instructions, enabling the compiler to eliminate branches and exploit parallelism statically.")

;;; ===========================================================================
;;; Section 6: Memory Types
;;; ===========================================================================

(defnode *sram* memory-type
  :name "Static RAM"
  :description "A volatile semiconductor memory technology that stores each bit in a bistable
flip-flop circuit composed of four to six transistors, providing access times as low as one
nanosecond without requiring periodic refresh cycles. SRAM's speed and deterministic timing
make it the universal choice for CPU cache hierarchies, register files, and on-chip buffers.
Its significantly higher per-bit cost and lower density compared to DRAM limit its use to
small, performance-critical memory structures.")

(defnode *dram* memory-type
  :name "Dynamic RAM"
  :description "A volatile semiconductor memory technology that stores each bit as a charge
on a tiny capacitor paired with a single access transistor, achieving high density at low
cost per bit. DRAM requires periodic refresh operations every 64 milliseconds to compensate
for capacitor charge leakage, introducing access latency and power overhead. It serves as the
dominant main memory technology in virtually all computing systems, from smartphones to
supercomputers.")

(defnode *sdram* memory-type
  :name "Synchronous DRAM"
  :description "An evolution of conventional DRAM that synchronizes all operations to a
system clock signal, enabling pipelined burst transfers and predictable command timing. SDRAM
introduced the concept of memory banks that can be interleaved to hide row-activation latency,
and its single-data-rate interface transfers one word per clock cycle. First standardized by
JEDEC in 1993, SDRAM replaced asynchronous FPM and EDO DRAM and established the foundation
for all subsequent DDR memory generations.")

(defnode *ddr-sdram* memory-type
  :name "DDR SDRAM"
  :description "Double Data Rate Synchronous DRAM, which transfers data on both the rising and
falling edges of the clock signal to double the effective bandwidth over single-data-rate
SDRAM. The DDR lineage spans five generations from DDR through DDR5, with each generation
approximately doubling bandwidth while reducing operating voltage for improved power
efficiency. DDR5, the current generation standardized in 2020, delivers per-module bandwidths
exceeding 50 gigabytes per second with on-die ECC and dual 32-bit sub-channels.")

(defnode *gddr* memory-type
  :name "GDDR"
  :description "Graphics Double Data Rate memory, a family of high-bandwidth SDRAM variants
optimized for the wide, parallel memory interfaces of graphics processing units and
high-performance accelerators. GDDR memory trades per-chip capacity and latency for
extremely high per-pin data rates and wide bus widths, with GDDR6X achieving 21 Gbps per
pin using PAM4 signaling. The technology provides the primary frame buffer and compute
memory for discrete GPUs from NVIDIA and AMD.")

(defnode *hbm* memory-type
  :name "High Bandwidth Memory"
  :description "A high-performance DRAM architecture that vertically stacks multiple memory
dies atop a base logic die using through-silicon vias, achieving bandwidths exceeding one
terabyte per second per stack in HBM3E specifications. HBM employs a very wide 1024-bit
memory interface per stack with short interconnect distances, dramatically reducing per-bit
energy consumption compared to conventional GDDR. It is the memory of choice for AI
accelerators, high-performance computing GPUs, and advanced networking ASICs where bandwidth
density is paramount.")

(defnode *rom* memory-type
  :name "Read-Only Memory"
  :description "A class of non-volatile memory in which data is permanently or semi-permanently
encoded, historically used for firmware, bootstrap loaders, and lookup tables. Mask ROM
content is defined during semiconductor fabrication, while programmable variants including
PROM, EPROM, and EEPROM offer increasing flexibility for field updates at the cost of
additional circuit complexity. ROM remains fundamental as the initial boot vector in all
processor systems and as a conceptual foundation for firmware storage architectures.")

(defnode *flash-memory* memory-type
  :name "Flash Memory"
  :description "A non-volatile semiconductor memory technology based on floating-gate or
charge-trap transistors that store data by trapping electrons in an insulated gate structure.
Flash memory is manufactured in two primary architectures: NOR flash for execute-in-place
firmware with random byte-level reads, and NAND flash for high-density block-oriented storage
in SSDs, USB drives, and memory cards. Modern 3D NAND stacks over 200 layers vertically,
achieving terabit-scale die capacities with triple-level and quad-level cell configurations.")

(defnode *cache-memory* memory-type
  :name "Cache Memory"
  :description "A high-speed memory hierarchy interposed between the processor and main memory,
exploiting temporal and spatial locality to reduce average memory access time. Modern
processors implement multiple cache levels: L1 caches of 32-64 kilobytes per core with
one-to-four cycle latency, L2 caches of 256 kilobytes to 2 megabytes, and shared L3 caches
reaching hundreds of megabytes in server processors. Cache coherency protocols such as MESI
and MOESI ensure consistency across multicore and multi-socket configurations.")

(defnode *virtual-memory-concept* memory-type
  :name "Virtual Memory"
  :description "An abstraction layer that provides each process with an isolated, contiguous
address space mapped to physical memory and secondary storage through hardware page tables
and a Translation Lookaside Buffer. Virtual memory enables memory protection between
processes, demand paging that allows programs to exceed physical memory capacity, and
memory-mapped file I/O that unifies file and memory access semantics. The mechanism is
fundamental to modern operating systems and is supported by dedicated MMU hardware in all
general-purpose processor architectures.")

(defnode *ecc-memory* memory-type
  :name "ECC Memory"
  :description "Error-Correcting Code memory that augments each data word with additional
parity bits computed through Hamming codes or more advanced algorithms, enabling automatic
detection and correction of single-bit errors and detection of multi-bit errors. ECC memory
is essential in servers, scientific computing, and safety-critical systems where silent data
corruption from cosmic ray-induced soft errors or electrical noise is unacceptable. The error
correction overhead typically adds eight bits per 64-bit word, consuming approximately 12
percent additional capacity and introducing a marginal latency penalty of one to two
nanoseconds.")

;;; ===========================================================================
;;; Section 7: Storage Types
;;; ===========================================================================

(defnode *hard-disk-drive* storage-type
  :name "Hard Disk Drive"
  :description "An electromechanical data storage device that records digital information on
rotating magnetic platters using read-write heads flying nanometers above the surface on an
air bearing. HDDs offer the lowest cost per terabyte of any storage technology, with modern
drives achieving 20+ terabyte capacities using shingled magnetic recording and energy-assisted
techniques including heat-assisted and microwave-assisted recording. Their mechanical nature
limits random access performance to approximately 100 IOPS, making them primarily suited for
sequential and archival workloads.")

(defnode *solid-state-drive* storage-type
  :name "Solid-State Drive"
  :description "A storage device that uses NAND flash memory arrays managed by a sophisticated
controller implementing wear leveling, garbage collection, and error correction to present a
block-addressable storage interface. SSDs deliver random read performance of hundreds of
thousands of IOPS with sub-100 microsecond latencies, dramatically outperforming mechanical
hard drives for random access patterns. Modern consumer and enterprise SSDs connect via SATA
or NVMe interfaces, with the latter providing substantially higher throughput by leveraging
the PCIe bus directly.")

(defnode *nvme-storage* storage-type
  :name "NVMe Storage"
  :description "Non-Volatile Memory Express, a host controller interface specification designed
from the ground up for flash and next-generation non-volatile memory accessed over PCI Express.
NVMe eliminates the legacy overhead of the AHCI/SATA command stack by supporting 65,535
command queues each with 65,536 entries, enabling massive parallelism matched to the internal
architecture of modern flash controllers. NVMe over Fabrics extends the protocol across RDMA,
TCP, and Fibre Channel networks, enabling disaggregated storage architectures with near-local
latencies.")

(defnode *magnetic-tape* storage-type
  :name "Magnetic Tape"
  :description "A sequential-access storage medium that records data on a thin magnetizable
coating on a plastic film strip, offering the lowest cost per terabyte and highest energy
efficiency of any storage technology for archival and backup use cases. Modern LTO-9 tape
cartridges store 18 terabytes native with transfer rates of 400 megabytes per second, and
the LTO roadmap projects capacities exceeding 400 terabytes per cartridge. Tape libraries
with robotic media handling provide exabyte-scale cold storage for hyperscale cloud providers,
scientific institutions, and regulatory compliance archives.")

(defnode *optical-disc* storage-type
  :name "Optical Disc"
  :description "A flat, circular storage medium on which data is encoded as microscopic pits or
marks read by a focused laser beam, encompassing CD, DVD, and Blu-ray formats with capacities
ranging from 700 megabytes to 128 gigabytes per disc. Optical media offers excellent long-term
archival stability with projected lifespans of 50 to 100 years for gold-layer archival discs
and immunity to electromagnetic interference. While largely displaced by flash and cloud
storage for consumer use, optical disc libraries remain in use for regulatory archival and
write-once compliance storage.")

(defnode *network-attached-storage* storage-type
  :name "Network-Attached Storage"
  :description "A dedicated file-level storage appliance connected to a network that provides
centralized data access to heterogeneous clients using protocols such as NFS, SMB/CIFS, and
iSCSI. NAS devices typically run a specialized operating system optimized for file serving,
data protection through RAID and snapshots, and storage efficiency through deduplication and
compression. They range from single-bay consumer units to enterprise-scale clustered NAS
systems delivering petabytes of capacity with high availability and horizontal scale-out
capabilities.")

;;; ===========================================================================
;;; Section 8: Bus Types
;;; ===========================================================================

(defnode *pci-express* bus-type
  :name "PCI Express"
  :description "The dominant high-speed serial expansion bus standard for connecting peripheral
devices to a processor, superseding the parallel PCI and AGP buses with a point-to-point
lane-based topology. PCIe 5.0 delivers 32 gigatransfers per second per lane using 128b/130b
encoding, yielding approximately 63 gigabytes per second aggregate bandwidth in a sixteen-lane
slot. PCIe serves as the interconnect for GPUs, NVMe SSDs, network adapters, and virtually
all high-performance I/O devices in modern computing systems.")

(defnode *usb-bus* bus-type
  :name "Universal Serial Bus"
  :description "A ubiquitous serial bus standard for connecting peripherals, providing data
transfer, power delivery, and device enumeration through a tiered star topology with a single
host controller. USB has evolved from 1.5 Mbps in USB 1.0 to 80 Gbps in USB4, with USB Power
Delivery enabling up to 240 watts of power negotiation over a single cable. The USB Type-C
connector unifies data, display, and power interfaces into a compact reversible form factor
adopted across smartphones, laptops, and peripherals.")

(defnode *sata-bus* bus-type
  :name "Serial ATA"
  :description "A serial bus interface designed for connecting mass storage devices such as hard
drives, SSDs, and optical drives to host systems, replacing the parallel ATA interface with a
thin, point-to-point cable and more reliable signaling. SATA III operates at 6 Gbps with a
practical throughput of approximately 550 megabytes per second, which represents the effective
ceiling for SATA-attached solid-state drives. While increasingly superseded by NVMe for
high-performance storage, SATA remains prevalent in consumer systems and capacity-oriented
enterprise storage.")

(defnode *thunderbolt-bus* bus-type
  :name "Thunderbolt"
  :description "A high-bandwidth external peripheral interconnect developed by Intel in
collaboration with Apple, combining PCI Express data transport and DisplayPort video output
over a single cable. Thunderbolt 4 provides a guaranteed minimum of 32 Gbps data throughput
with mandatory 40 Gbps link speed, support for dual 4K or single 8K displays, and up to 100
watts of USB Power Delivery charging. Thunderbolt 5 doubles the base bandwidth to 80 Gbps
bidirectional with an asymmetric mode delivering 120 Gbps in one direction for demanding
display and storage workloads.")

(defnode *isa-bus* bus-type
  :name "ISA Bus"
  :description "The Industry Standard Architecture bus, originally introduced as the 8-bit PC
bus in the IBM PC in 1981 and extended to 16 bits in the IBM PC/AT in 1984. ISA provided a
simple, synchronous parallel interface running at 8 MHz with a maximum throughput of 8
megabytes per second for the 16-bit variant, using memory-mapped and port-mapped I/O
addressing. Though long obsolete in personal computers, ISA's simplicity and deterministic
timing preserved its use in industrial control and embedded systems well into the 2000s.")

(defnode *agp-bus* bus-type
  :name "Accelerated Graphics Port"
  :description "A dedicated point-to-point channel based on the PCI 2.1 specification,
designed specifically to accelerate 3D graphics by providing a direct high-bandwidth path
between the graphics card and system memory for texture data. AGP supported modes from 1x to
8x, achieving a peak bandwidth of 2.1 gigabytes per second at AGP 8x with its 32-bit bus
running at 66 MHz with eight data transfers per cycle. AGP was superseded by PCI Express
beginning in 2004, which offered superior bandwidth, scalability, and support for general-
purpose peripherals beyond graphics.")

(defnode *nvlink-bus* bus-type
  :name "NVLink"
  :description "A proprietary high-bandwidth, energy-efficient interconnect developed by NVIDIA
for direct GPU-to-GPU and GPU-to-CPU communication, bypassing the bandwidth limitations of PCI
Express for multi-GPU and heterogeneous computing workloads. NVLink 4.0 in the Hopper
architecture delivers 900 gigabytes per second of bidirectional bandwidth per GPU, enabling
coherent memory access across up to eight GPUs through the NVSwitch fabric. The interconnect
is critical for scaling large language model training and high-performance computing
applications that require tight inter-GPU communication.")

(defnode *infinity-fabric* bus-type
  :name "Infinity Fabric"
  :description "AMD's scalable coherent interconnect technology derived from the HyperTransport
protocol, serving as the on-die, inter-die, and inter-socket communication fabric across AMD's
CPU, GPU, and accelerator product lines. Infinity Fabric connects chiplets within a single
processor package in AMD's disaggregated chiplet design, enabling the composition of multi-die
processors with unified cache coherency and memory access. The fabric's bandwidth and latency
characteristics are directly tied to the memory clock, making memory frequency a critical
performance determinant in AMD Ryzen and EPYC processors.")

;;; ===========================================================================
;;; Section 9: GPU Architectures
;;; ===========================================================================

(defnode *cuda-architecture* gpu-architecture
  :name "CUDA Architecture"
  :description "NVIDIA's parallel computing architecture and programming model, first
introduced with the Tesla GPU in 2006, which exposes the GPU's massively parallel array of
streaming multiprocessors to general-purpose computing through C/C++ language extensions. CUDA
organizes computation into grids of thread blocks mapped onto streaming multiprocessors, each
containing warp schedulers that execute groups of 32 threads in lockstep SIMT fashion. The
ecosystem includes cuDNN, cuBLAS, TensorRT, and NCCL libraries that have made CUDA the
dominant platform for deep learning training and inference.")

(defnode *rdna-architecture* gpu-architecture
  :name "RDNA Architecture"
  :description "AMD's Radeon DNA graphics architecture introduced in 2019 as a successor to the
GCN architecture, redesigned around a new compute unit structure with dual SIMD32 units
executing wave32 wavefronts for improved single-thread performance and reduced scheduling
overhead. RDNA features a redesigned graphics pipeline with a hardware-accelerated visibility
processor, Infinity Cache for on-die bandwidth amplification, and raytracing acceleration units
in RDNA 2 and later. The architecture targets both discrete gaming GPUs and the integrated
graphics in AMD's APU processors powering current-generation gaming consoles.")

(defnode *intel-xe-architecture* gpu-architecture
  :name "Intel Xe Architecture"
  :description "Intel's scalable GPU architecture spanning from integrated graphics to discrete
gaming and data center accelerators, organized into micro-architectures designated Xe-LPG for
low power, Xe-HPG for high-performance gaming, and Xe-HPC for high-performance computing. The
Xe architecture employs execution units grouped into subslices and slices with hardware thread
arbitration, and the Xe-HPC variant in the Ponte Vecchio accelerator features a multi-tile
design with EMIB and Foveros packaging technologies. Intel's oneAPI programming model provides
a SYCL-based alternative to CUDA for cross-architecture parallel computing portability.")

(defnode *mali-architecture* gpu-architecture
  :name "ARM Mali Architecture"
  :description "ARM's family of GPU intellectual property cores licensed to SoC manufacturers
for integration in mobile phones, tablets, smart TVs, and embedded devices, making it the
most widely deployed GPU architecture by unit volume. Mali GPUs employ a tile-based deferred
rendering architecture that divides the screen into small tiles processed entirely in on-chip
memory, dramatically reducing external memory bandwidth and power consumption. The Valhall
architecture generation introduced superscalar execution engines, variable rate shading, and
machine learning inference acceleration for edge AI workloads.")

(defnode *gpgpu-concept* gpu-architecture
  :name "General-Purpose GPU Computing"
  :description "The paradigm of using graphics processing units for computation beyond
traditional graphics rendering, exploiting the GPU's massively parallel architecture of
thousands of cores to accelerate data-parallel workloads. GPGPU emerged from academic
research in the early 2000s that repurposed shader programs for scientific computation,
and was formalized by NVIDIA's CUDA in 2006 and the cross-vendor OpenCL standard in 2009.
GPGPU has become indispensable for deep learning, molecular dynamics, computational fluid
dynamics, financial modeling, and cryptographic processing where data parallelism can be
exploited.")
