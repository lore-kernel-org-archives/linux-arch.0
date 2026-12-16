Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399152;
	b=dxWpwVsanq6VW/f5OiebM6UaZ/hzuoYNbwcv5h0Xk97lVnM0dMkH+JdY5kqNyo2TZVa2
	 e09pS73Cjs307UGqOQz7U1tA8KrdKAehN1nXOzmWWIQk5Lha65VD+cPvjqRPyClN42uxh
	 3yymtJF32cd4DCqb85yVFt2UnmceiPrJzexz0rXF5hX1in+o233KyGZ5clEy0E/it4Ioz
	 QsjU7/KDMQLVy5vJFjMpznaCsB1ePksnHsWCtQRKX5g54PMxvf1nLAqfJeENH4SsHU7tw
	 F9u9Taui9VG6RiU611gJHzuN+R0rCwnSwsriXjScw/I6ReIQH3m/94LakXjnedjDruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FqHZpFlF2h6ZVJhAVH+ETb8buTL924ywNTeMJQgE5dM=;
	b=Ur4zpVlCa92A7wFsmx9OPa8wtKbNVfiazebDlROZdwUv9Rf30PBDcRd4OVdS1aJPWnch
	 nnPIQS2/lo9bg8riLrX7QkSdd3/qUSnwuipRsVEPJUjxBzSTs+tNw0qDs+RloIh3Im5qW
	 GYxfpIzeb/Qfv+8raseFXPtFc+qMTkJHKmN6srOLs6tjJ+rTZFAOwaC+bj/TwoULb9oVt
	 wtpdokyrkc1LVOyx3x7x6jvFdTuUdtNP69alRciU7kzgHbtwx7tVDhxWdWywwHP3xsYmX
	 BAnpNLESJSAPJXOa78J/DSFdxnRqRMq/Mt6rdxx4qUdoF5HIXsuKBUuW+gzevmGZm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FRUsp9l+;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10811606A322
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10811606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FRUsp9l+
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so351505eec.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399151; x=1798003951; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqHZpFlF2h6ZVJhAVH+ETb8buTL924ywNTeMJQgE5dM=;
        b=FRUsp9l+1ATvjId1vhk9I4585CkXP5nFKJ6CBrUxLeDtfIXoNTZ5erogVpAHZ2huwT
         Po13iW+a8MUPXSfBctUqd8zioqw3+GPPyERwUn2CNvZpFkBkewnJkaKpxUF27M4x5aV9
         rJL9Z1GE1XGOPWMzxaPSgwAfcJNmy182LlOTru/CbLOT0Ra4cTgku8IHdKYteSM8Ko25
         e4LLnZs2oDsJ4GM5tl/XQ8GDvXPAvJYvn1Ltg/adhXF+EJV0FxKVPQyyzKpzpOoi8Mdu
         WmLB+6LIfhguO8m8/8S8B+FmnOdWzHvmKyzzNosNcAX4LW63XP/x0xv0P69+0EmW976c
         0mdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399151; x=1798003951;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqHZpFlF2h6ZVJhAVH+ETb8buTL924ywNTeMJQgE5dM=;
        b=bIQ45/d86F/eIvqjbnnxxsXkM3Xq9leOQ19jFA26BFDaX6SV7VkwmwEEmqB4SV6F2o
         wRpU1qxHsQpwuHZ716/iQKN8sxU3bxibl282NQB/WceB2QG7nhxfk5K83VSOQNIZmsRr
         4QuGRl+9WgOj2F/WSSqX3myzLzEIszpZhg00++FH5Dwb2KEXdnRVxjLRjLkY/DMIVlrk
         a0jJ8kbcURO+qXA8xHb3X6fJ7YoPblaXOvkQeHzpDgDG7u6Bs2cjkQ7kuND5HJOyEDz0
         abeFPTDvipQM7CCY45UipAPyhCu07lI4tl/WfcJqK0M6Wzc6hD0miviJbw+oqnMtDAeX
         Bziw==
X-Forwarded-Encrypted: i=1; AL+hErGhSRfY6CTDDHBEkh72MkqlwTfNbtYnQ8EVgfIhBoBAOI6L4sJZ8g0vAQF/bNpriwZzDuFVSaOQNZ5U@vger.kernel.org
X-Gm-Message-State: AB4q+uEV4QwNLQhFfZ/I0DLFv7L1rnU1vw6ginme57h2I+1AtRayHU5S
	C8Apl1BQj33uwpNMwxjbwJ4fiKdwy4HVvUSfz1SjjGakXtReWzQIOM+9rKm7BFZn0d9h8QZYTPY
	wkL/j6WlSNg==
X-Received: from dyev9.prod.google.com ([2002:a05:7300:4309:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8ca9:b0:387:7d6:a91e
 with SMTP id 5a478bee46e88-38a575fa8c1mr1292930eec.6.1797399150643; Tue, 15
 Dec 2026 21:32:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:12 -0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-1-irogers@google.com>
Subject: [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This RFC v5 series introduces Minimal DWARF Call Frame Information (CFI)
user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).

It enables reliable user-space stack unwinding across unmodified binaries
and shared libraries compiled with or without frame pointers
(-fomit-frame-pointer), using existing PT_GNU_EH_FRAME (.eh_frame_hdr /
.eh_frame) tables without introducing duplicate .sframe sections or
requiring new compiler, assembler, or dynamic-loader support. On s390,
where neither frame-pointer nor back-chain user unwinding is reliable or
widely shipped by distributions, Minimal DWARF CFI is the only reliable
way to unwind user space from the kernel.

v4 [3] integrated Jens Remus's s390 RFC v1 series [1] directly with our
RFC v3 series [2] (keeping Jens's commits cleanly attributed and placing
our follow-up s390 lazy FPU save and PLT stub support in separate patches),
added an architecture-overridable PLT stub recovery hook
(unwind_user_cfi_plt_frame()) requested on v3 for linkers such as ld.lld
that omit .eh_frame FDEs for .plt/.plt.got/.plt.sec stubs, and fixed
load_bias calculation for ld.lld / 64 KiB MAXPAGESIZE ELFs where RO and RX
PT_LOAD segments share vm_pgoff == 0. v5 addresses the review of v4.

The companion standalone host verifier (tools/unwind/verify_unwind,
extended with cross-endian decoding and SystemZ/s390x support by Jens
Remus) is posted separately as [RFC PATCH v3 00/11].


Changes since RFC v4
====================

Addresses the sashiko-bot review of v4 [4] and Jens Remus's review.
Patch numbers below are v5 numbers (a new Patch 9 shifts later v4 patches
up by one).

1. unwind: Add Minimal DWARF CFI bytecode interpreter (Patch 1):
   - dwarf_cfi_unwind_user_table() now evaluates an FDE starting exactly
     at the return address first and accepts it only if its CIE carries
     the 'S' signal-frame augmentation, falling back to the FDE covering
     the return address minus one. Previously a function contiguous with
     a signal trampoline lacking a leading NOP (or a preceding FDE that
     failed validation) could shadow the trampoline.
   - For 4-byte targets, cfi_read_encoded_ptr() rejects encoded values
     outside the 32-bit range (including high DW_EH_PE_udata8 values above
     U32_MAX) with -EOVERFLOW instead of truncating them, and the
     .eh_frame_hdr fde_count must use an absolute encoding.
   - Added bounded support for an optional trailing DW_OP_plus_uconst
     post-dereference addend (cfa_deref_off) on indirect CFA expressions
     (*(SP/FP + cfa_off) + cfa_deref_off), as emitted by OpenSSL/BoringSSL
     x86-64 perlasm stack-realigned crypto routines. On Debian's
     libcrypto.so.3 this raises Minimal DWARF FDE coverage from
     13,327/13,364 (99.72%) to 13,360/13,364 (99.97%) with 0 LLVM vs.
     kernel mismatches across 157,026 transition PCs.
   - Explicitly documented the Minimal DWARF CFI expression security
     boundary in the header, interpreter comments, and commit log: a fixed,
     non-looping affine grammar with no DWARF expression stack and at most
     one memory dereference (*(FP|SP + off1) [+ off2] for CFA, FP|SP + off1
     for register save locations).
   - The interpreter loop is emitted once per stream mode (noinstr kernel
     memory and faultable user memory) instead of being force-inlined into
     both the CIE and FDE callers, roughly halving its code size.
   - cfi_skip_bytes() no longer copies skipped bytes from user memory; it
     moves the stream window past them.
   - Added KUnit tests (Patch 2) covering DW_OP_plus_uconst addends,
     remember/restore_state preservation, reset on DW_CFA_def_cfa,
     malformed/overflow rejections, and DW_EH_PE_udata8 overflow on ws==4.

2. unwind_user: Support Minimal DWARF CFI user-space unwinding (Patch 3):
   - Propagated and applied cfa_deref_off in unwind_user_next_cfi() and
     unwind_user_next_common() (via add_user_off()) for indirect CFA rules.
   - lookup_vma_elf_base() skips anonymous PROT_NONE reservation gaps
     between the ELF header mapping and the executable VMA (as left by
     Android's Bionic on 64 KiB MAXPAGESIZE binaries).
   - The per-task VMA -> .eh_frame_hdr cache uses second-chance (clock)
     replacement, so frequently hit mappings (main binary, libc, [vdso])
     survive tasks unwinding through more than 16 executable VMAs.
   - Documented why the cache is validated against mm->mm_lock_seq as a
     whole (no extra mm_struct state, no stale same-address remaps) and
     the cost of that choice.
   - add_user_off() / get_user_word() handle 4-byte tasks whenever
     CONFIG_64BIT instead of only with CONFIG_COMPAT: an x86-64 task can
     switch to the 32-bit user code segment with CONFIG_COMPAT=n.
   - When a return address starts a page, return address - 1 can lie in a
     different VMA whose table cannot contain the signal trampoline, so
     unwind_user_next_cfi() first tries a signal-frame FDE at the return
     address in its own VMA.

3. x86: unwind_user (Patch 6):
   - Implemented ARCH_UNWIND_USER_REGS (retaining a pointer to pt_regs
     without copying all GPRs into unwind_user_state),
     unwind_user_init_regs() (masking sp/fp to u32 when ws == 4), and
     unwind_user_get_reg() for x86-64 (DWARF regs 0..15) and IA-32 compat
     (DWARF regs 0..7, handling swapped ecx/edx numbering) so scratch-
     register CFA definitions and DW_CFA_register rules (such as OpenSSL/
     BoringSSL perlasm leaf prologues/epilogues and DRAP setup) resolve on
     the topmost frame.
   - unwind_user_cfi_plt_frame() recognizes the 0xf2 (BND) prefixed jumps
     GNU ld emits in x86-64 IBT .plt0/.plt/.plt.sec/.plt.got and
     -z bndplt PLTs.
   - The 8-byte .plt.got matcher validates both padding bytes, so the
     start of an arbitrary instruction (e.g. a 0x66 prefix) after an
     aligned indirect jump is no longer mistaken for padding.
   - Removed the trailing blank line at the end of stacktrace.c (Jens).

4. scripts/sbom: Treat objcopy -g and --strip-debug as flags (new Patch 9):
   - Patch 10 switches the s390 vDSO strip rule from objcopy -S to -g,
     which the SBOM savedcmd parser mis-tokenized (taking vdso.so.dbg as
     the value of -g and dropping the vDSO sources from the SBOM). The
     same already affects arch/arc's libgcc.a --strip-debug rule.

5. s390: unwind_user (Patch 12):
   - Hardened unwind_user_get_reg() GPR indexing with
     array_index_nospec(regnum, ARRAY_SIZE(state->gprs)) against Spectre v1
     speculative out-of-bounds reads on untrusted u8 DWARF register numbers
     from user .eh_frame bytecode (FPR indices are already bitmask-bounded
     to 0..15).

6. selftests/perf_events (Patches 13 and 15):
   - Added a self-contained x86-64 and i386 third subtest (no libcrypto
     dependency) exercising leaf assembly routines modeled on OpenSSL/
     BoringSSL perlasm: dynamically realigned stack frames using
     DW_CFA_def_cfa_expression with trailing DW_OP_plus_uconst
     (*(SP + 24) + ws) and scratch-register CFA frames
     (DW_CFA_def_cfa_register %r9 / %edx) resolved via
     unwind_user_get_reg().
   - The top-level asm() PLT and leaf test symbols are now global, hidden,
     typed functions and plt_test_got is marked used / externally_visible,
     so the test links with gcc and clang -flto.
   - The RISC-V stub disables linker relaxation so auipc + ld + jalr is
     not rewritten into a gp-relative load in non-PIE / static builds.
   - Setup failures are no longer misreported: failing perf ioctls fail
     the test, PLT setup errors are reported as errors rather than skips,
     a missing JIT stub is noted, and kselftest.h is included without a
     relative path.

Not changed: sashiko-bot also suggested matching the s390 vDSO sigreturn
symbols before reading the instruction at the IP in
unwind_user_sigreturn() (Patch 11). Detecting "svc __NR_(rt_)sigreturn"
deliberately also covers SA_RESTORER trampolines outside the vDSO, so this
is left for discussion with Jens.


Changes since RFC v3 (v4 patch numbering)
=========================================

1. Integrated Jens Remus's generic unwind_user extensions and s390 port:
   - Folded Jens's unwind_user_next_common() cleanups (drop old_sp,
     rename new_sp to sp, check state->ra_valid inside RA's REG_SAME
     case, allow unchanged SP whenever state->ra_valid is set without
     unsigned underflow) into Patch 3.
   - Added Jens's generic register-rule support (UNWIND_USER_REG_REGISTER,
     ARCH_UNWIND_USER_REGS, unwind_user_init_regs(), unwind_user_get_reg())
     and arbitrary CFA base register support (UNWIND_USER_CFA_REGISTER,
     checked with add_user_off()) in Patches 4-5, guarding
     unwind_user_init_regs() with CONFIG_UNWIND_USER so architectures
     without user_stack_pointer() (such as m68k) continue to build, and
     degrading unresolvable FP register rules to fp = 0 so walks on
     architectures without unwind_user_get_reg() are not truncated.
   - Added Jens's s390 vDSO symbol retention (Patch 9), s390 unwind_user
     support (Patch 10, hardened with explicit SP overflow checking before
     sigframe offset arithmetic since s390's
     CONFIG_ALTERNATE_USER_ADDRESS_SPACE makes access_ok() a no-op,
     state->done termination on corrupted sigframes to avoid falling
     through to the empty vDSO sigreturn FDE, and dropping the
     on_sig_stack() monotonic SP check so SS_AUTODISARM altstacks unwind),
     and s390 selftest enablement (Patch 13).
   - Added separate follow-up patches on top of Jens's s390 port to save
     user FPU registers lazily via fprs_valid and add s390x PLT stub
     recovery (Patch 11), plus enabling the FDE-less PLT stub selftest on
     s390x (Patch 14).
   - Guarded cfi_get_u16/u32/u64 with #ifndef in kernel/unwind/dwarf_cfi.c
     and routed .eh_frame_hdr table s32 offsets through cfi_get_u32() so
     cross-endian host verification works transparently (zero overhead in
     kernel builds).

2. Added unwind_user_cfi_plt_frame() hook for FDE-less PLT stubs (ld.lld):
   - Per Jens's feedback on v3, when .eh_frame_hdr lookup returns -ENOENT
     inside a mapped ELF VMA at a topmost or signal-interrupted frame,
     user_cfi.c invokes unwind_user_cfi_plt_frame().
   - Implemented canonical PLT stub matchers across all four architectures:
     x86 (64-bit & IA-32 .plt0, lazy .plt, CET/IBT .plt/.plt.sec,
     .plt.got),
     arm64 (AArch64 .plt0/.plt including BTI/PAC-PLT, AArch32 ARM PLT),
     riscv (RV64 & RV32 .plt/.plt0), and s390 (s390x .plt/.plt0).
   - Fixed ELF load_bias calculation in kernel/unwind/user_cfi.c for
     ld.lld and 64 KiB MAXPAGESIZE ELFs where both the RO and RX PT_LOAD
     segments map with vm_pgoff == 0 by matching the executable (PF_X)
     PT_LOAD with non-zero p_filesz covering vma_off.
   - Extended tools/testing/selftests/perf_events/unwind_user_cfi.c with a
     deterministic second subtest (signal-interrupted FDE-less PLT stub
     with CET-IBT/BTI landing pads, unwinding signal handler -> sigreturn
     -> PLT stub -> FP-clobbered caller -> main).

3. Code simplification and hardening:
   - Replaced duplicated parse_user_elf64_eh_hdr() /
     parse_user_elf32_eh_hdr()
     with DEFINE_PARSE_USER_ELF_EH_HDR(bits), factored shared register
     memory reads in user.c, and moved dwarf_cfi_unwind_user_eh_frame_hdr()
     inline into include/linux/unwind_dwarf_cfi.h.
   - Added kmsan_unpoison_memory() to dwarf_cfi_parse_user_eh_frame_hdr(),
     validated arm64/riscv/s390 sigframe pointers before offset arithmetic,
     and guarded all four arch unwind_user_cfi_plt_frame() definitions with
     #if defined(CONFIG_UNWIND_USER) &&
         defined(CONFIG_HAVE_UNWIND_USER_CFI)
     so CONFIG_UNWIND_USER=n builds cleanly on every architecture.


Verification & Testing (v5, Linux 7.4-rc7)
==========================================

1. Real-hardware Fedora 45 s390x profiling (Jens Remus [1], on v1):
   - System-wide `perf record -F 99 -a --call-graph fp,defer` while
     building Binutils with GCC and Clang: 99.4% of user/mixed callchains
     complete (31,279 / 31,456), 0% missing FDE; of the 111 incomplete
     callchains, 38 were in ld.lld FDE-less PLT stubs (now handled by
     s390's unwind_user_cfi_plt_frame() in Patch 12).

2. Live QEMU kernel boots running unwind_user_cfi:
   - x86-64 (vng): 3/3 PASSED for GCC, GCC -flto, Clang -flto + ld.lld,
     -m32 (IA-32 compat), and two variants whose PLT stub uses the BND
     prefix (IBT .plt.sec "endbr64; bnd jmp *got" and 8-byte .plt.got
     "bnd jmp *got; nop"), including both the DW_OP_plus_uconst indirect
     CFA and scratch-register (%r9 / %edx) leaf subtests. Both BND
     variants fail subtest 2 on a kernel with the v4 x86 PLT matcher.
   - ARM64 (qemu-system-aarch64 -cpu max, PAC/BTI): static GCC and
     GCC -flto builds 2/2 PASSED (1 skip for x86-only leaf subtest).
   - RISC-V 64 (qemu-system-riscv64): static GCC and GCC -flto builds
     2/2 PASSED (1 skip for x86-only leaf subtest).
   - s390x (qemu-system-s390x, big-endian): standalone nolibc live test
     5/5 PASSED (SP/r11-clobber/VLA/64B-align/shrink-wrap chain,
     signal-interrupted FDE-less PLT stub, topmost and signal-interrupted
     leaf DW_CFA_register RA in FPRs, CFA = %r6 + 160).

3. KUnit *dwarf_cfi* 9/9 PASSED (ARCH=um); scripts/sbom unit tests 75/75.

4. Builds and static checks:
   - x86-64 (GCC), arm64, riscv and s390 (LLVM=1) build with no warnings;
     CONFIG_UNWIND_USER=n (i386) builds arch/x86/kernel/stacktrace.o clean.
   - checkpatch: no new warnings in kernel code; scripts/kernel-doc
     -none -Werror clean on all touched files.
   - verify_unwind (Series 2, rebuilt against the v5 interpreter) clean
     on x86-64 libcrypto.so.3 (13,360/13,364 FDEs, 99.97%, 0 Oracle 1
     mismatches across 157,026 PCs), x86-64 glibc, the x86-64/arm64/
     riscv64 test binaries (26/26 x86-64 selftest functions 100%
     instruction-clean under --strict), and the s390x vDSO.


References
==========

[1] [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/
[2] [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space unwinding,
    https://lore.kernel.org/all/20261207212625.1532012-1-irogers@google.com/
[3] [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261214233628.2800829-1-irogers@google.com/
[4] sashiko-bot review of v4,
    https://lore.kernel.org/all/sashiko-outbox-269655@kernel.org/

Ian Rogers (11):
  unwind: Add Minimal DWARF CFI bytecode interpreter
  unwind: Add KUnit tests for Minimal DWARF CFI interpreter
  unwind_user: Support Minimal DWARF CFI user-space unwinding
  x86: unwind_user: Support Minimal DWARF CFI user unwinding
  arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  scripts/sbom: Treat objcopy -g and --strip-debug as flags
  s390: unwind_user: Add lazy FPU save, Spectre v1 guard, and PLT
    fallback
  selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
  selftests/perf_events: Enable FDE-less PLT stub test on s390
  MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry

Jens Remus (5):
  unwind_user: Support register rule for SP, FP and RA
  unwind_user: Support CFA based on any register
  s390/vdso: Keep function symbols in vDSO
  s390: unwind_user: Support Minimal DWARF CFI user unwinding
  selftests/perf_events: Support s390 in unwind_user_cfi test

 MAINTAINERS                                   |   12 +
 arch/Kconfig                                  |   20 +
 arch/arm64/Kconfig                            |    2 +
 arch/arm64/include/asm/unwind_user.h          |  155 ++
 arch/arm64/kernel/signal.c                    |   62 +
 arch/arm64/kernel/stacktrace.c                |  193 ++
 arch/arm64/kernel/vdso.c                      |    2 +-
 arch/riscv/Kconfig                            |    2 +
 arch/riscv/include/asm/signal32.h             |    9 +
 arch/riscv/include/asm/unwind_user.h          |   92 +
 arch/riscv/kernel/compat_signal.c             |   59 +
 arch/riscv/kernel/signal.c                    |   71 +
 arch/riscv/kernel/stacktrace.c                |   88 +
 arch/riscv/kernel/vdso.c                      |    2 +-
 arch/s390/Kconfig                             |    1 +
 arch/s390/include/asm/unwind_user.h           |  149 ++
 arch/s390/include/asm/unwind_user_types.h     |   32 +
 arch/s390/kernel/signal.c                     |   89 +
 arch/s390/kernel/stacktrace.c                 |   98 +
 arch/s390/kernel/vdso/Makefile                |    2 +-
 arch/x86/Kconfig                              |    1 +
 arch/x86/include/asm/unwind_user.h            |   86 +-
 arch/x86/include/asm/unwind_user_types.h      |   19 +
 arch/x86/kernel/stacktrace.c                  |  305 +++
 include/asm-generic/Kbuild                    |    1 +
 include/asm-generic/unwind_user_types.h       |    5 +
 include/linux/unwind_deferred_types.h         |    4 +
 include/linux/unwind_dwarf_cfi.h              |  231 ++
 include/linux/unwind_user.h                   |  183 ++
 include/linux/unwind_user_types.h             |  204 +-
 kernel/unwind/Makefile                        |   14 +-
 kernel/unwind/dwarf_cfi.c                     | 2323 +++++++++++++++++
 kernel/unwind/dwarf_cfi_kunit.c               | 1016 +++++++
 kernel/unwind/user.c                          |  323 ++-
 kernel/unwind/user_cfi.c                      |  647 +++++
 .../command_parser_registry.py                |    5 +-
 .../tests/cmd_graph/test_savedcmd_parser.py   |   10 +
 .../testing/selftests/perf_events/.gitignore  |    1 +
 tools/testing/selftests/perf_events/Makefile  |    4 +-
 .../selftests/perf_events/unwind_user_cfi.c   | 1045 ++++++++
 40 files changed, 7516 insertions(+), 51 deletions(-)
 create mode 100644 arch/arm64/include/asm/unwind_user.h
 create mode 100644 arch/riscv/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h
 create mode 100644 arch/x86/include/asm/unwind_user_types.h
 create mode 100644 include/asm-generic/unwind_user_types.h
 create mode 100644 include/linux/unwind_dwarf_cfi.h
 create mode 100644 kernel/unwind/dwarf_cfi.c
 create mode 100644 kernel/unwind/dwarf_cfi_kunit.c
 create mode 100644 kernel/unwind/user_cfi.c
 create mode 100644 tools/testing/selftests/perf_events/unwind_user_cfi.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog
