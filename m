Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486396;
	b=O4UDShA5AB+1tSx5LQPJ4fP5JEGFl6azxDpI0HvR0C86hGEEI+ZNkccQfcOSlHdfhjbs
	 9EWGpGJxy3kTRdq3xyL1xuQZB1QdfilZRRISrogEJm77NVdjXoNjC3KtGWear6AcF2by5
	 SxcsYBRLxzJkGgFITjZZvnQqsP0u+EYM/U0dhFwzLOF0zgZUNbt4QHoTm3BikPzposSoI
	 vEGEdW9I29BYJiE3B51epbJNYsbRtONYpGBE5STM7Qq/bAtnzZvhqdMoVmH/flQMJl+VZ
	 b+eDRXM10haf4xaLfCo2lZeifpRF9XOba6LJV22GpVkS5NivfBHieg5hN6aoT55CXug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZnuZlZp7B1MCsjrJkIfvT2v2sgIa13SsnLlvrkLTnNg=;
	b=WRUUr0GKfaFuTkTB2o2lpIUYNGwuzOtd/uqlBV73frqFSX4cwEUeNqCOEyPp4n07i6K0
	 frks802egpwP7+1fe4yxLZLiaxvpNN/MAL3HGkkD6XY6mWAmWzxZyGwfTyv/4Wr+k8fkt
	 guIihDEPG11+CpXJO5VF5KBJf5tK62r6+69QqkhoL7nfDRwDYvqgRHZeEcTjrLataWWOS
	 o92d/1VXDH1MYgmEOoId4Sxr5sXEGmcHuXE90+m7WkZeJquEbWCDfYlxVDcc+T3803Cx0
	 FOoAntxRxvaBoJ8UaIctSw7qiJONt3ZvBAQbWL30VHkS2Sg5TP6186I7l2UpoND6yng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzjOTfE8;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E81606A326
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E81606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzjOTfE8
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-58032f0f20fso430830b6e.3
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 21:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486395; x=1798091195; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZnuZlZp7B1MCsjrJkIfvT2v2sgIa13SsnLlvrkLTnNg=;
        b=lzjOTfE8OmAJZtnQOpgjT5XrzQXDR5SRhcfv6y42OQhqAlqWnkH4fx/0jqux3kj7P9
         kV8F90sqVWIuiFv2Aem5pwng3jPqWNNgQ2pZNLgtvcaU/2OrnXF8wsYO0qWPDy/9viFf
         OmX4NbOnVGIqWw4ZPsWSAF9hQC9ZCjl5bzWAyO1dC8uJIOm7wLH4/6RSi17NZjJxKo4k
         yO+C/uvz1pEC7dqjUfu3D5T/E2UhhfXXzn29M5FTujAJeG7pMlrqQq1LqwBXsGxBwDj3
         qQimCI80zQAOCgcK/c21wna9C1pZj76SmnqUIsfMsWMVbh4uEfKayiC12k1PnjolBklI
         KcDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486395; x=1798091195;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnuZlZp7B1MCsjrJkIfvT2v2sgIa13SsnLlvrkLTnNg=;
        b=fHDZhnsqx2L+33VwyMxFhDwW3Jz19n4wZ3M4E1v2X0pUHEQ+UrA829tXns1ZKCGvs1
         fyRTyKdQqLk4sHFpzs2CKm38wYsm/Czcj9pcdRkImTrNtuvLgkydhDegGfWZL5cYBbmG
         UpkAtC5LD8GDbZl/0LnS/UanLDaRP6VrYEwWkLSg+Tz7V8F2w0iByhowrSWg+AqybSog
         UsnDwz0u14YOJ3zPuxCPiJ6wTFalhBzUdxV93HdTNgPTc/21+Vcp8cZIRwVIgrPL3K05
         npmUT/F2I4iyzDTVmyEEXYznHIjkpbPoV+u4wd9wmKSD/u/5/5c2BfabOlLqWFylkiEb
         wkMg==
X-Forwarded-Encrypted: i=1; AL+hErFV5IfDuFLLJdg6NMFqR7Rqgq45mZT23XaktHQKoZdIihlf2J0S4fQAq43hlfmc2Vh7CUlkGFd7csk7@vger.kernel.org
X-Gm-Message-State: AB4q+uE8y2OG05pFJWBhCGIJ3FahKmtKl0ItAsedBw+vpJpwkXr43U8K
	UomSVbYc4nkfdMss3XnOcC5QbBC5DW6OmFIiALuNNOfqORW7K9rKNDQqAyCMQZ7ZoeJW/1U+efz
	aT7lgXghh1A==
X-Received: from oicuy12-n2.prod.google.com ([2002:a05:6809:20cc:20b0:580:1469:65da])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a0f:b0:4e5:c2b4:33a4
 with SMTP id 5614622812f47-58272dc0ffemr396286b6e.50.1797486394332; Wed, 16
 Dec 2026 21:46:34 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:15 -0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-1-irogers@google.com>
Subject: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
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

Following review discussion on v5 [5], the FDE-less PLT stub pattern
matching (unwind_user_cfi_plt_frame() and its per-architecture instruction
matchers and selftest subtest) has been split completely out of this core
series into a separate follow-on series. Removing PLT opcode matching
eliminates all user-text pattern reading from x86, ARM64, and RISC-V and
narrows the architecture-specific code to DWARF register mappings (plus
HAVE_UNWIND_USER_FP and vDSO-address sigreturn recovery where not yet
present, and pt_regs / GPR / lazy-FPR register lookups on x86 and s390).
Individual architectures can opt into PLT stub fallback independently as a
follow-on once the core user-space CFI unwinder lands (or rely on
linker-synthesized PLT FDEs in ld.lld).

The companion standalone host verifier (tools/unwind/verify_unwind,
extended with cross-endian decoding and SystemZ/s390x support by Jens
Remus) is maintained separately as [RFC PATCH v3 00/11], stacked directly
on this v6 series.


Patch Breakdown
===============

Core interpreter and generic unwind_user infrastructure (Patches 01-05):
 - 01/15 unwind: Add Minimal DWARF CFI bytecode interpreter
   Strictly bounded, zero-allocation, non-Turing-complete .eh_frame /
   .eh_frame_hdr interpreter (CONFIG_UNWIND_DWARF_CFI) tracking only CFA,
   SP, FP, and RA (with an explicit expression boundary: fixed non-looping
   affine grammar, no expression stack, at most one memory dereference).
 - 02/15 unwind: Add KUnit tests for Minimal DWARF CFI interpreter
   Built-in KUnit suite covering SP/FP frames, DRAP/realigned stacks,
   DW_OP_plus_uconst addends, sigframes, PAC-RET, s390 sp_off=-160,
   DW_CFA_register, .eh_frame_hdr search, and security/overflow rejections.
 - 03/15 unwind_user: Support Minimal DWARF CFI user-space unwinding
   Wires UNWIND_USER_TYPE_CFI into kernel/unwind/user.c and adds
   kernel/unwind/user_cfi.c for lockless speculative VMA lookup, per-task
   16-entry mm_lock_seq-validated .eh_frame_hdr caching, batched ELF phdr
   parsing, hybrid CFI -> FP -> CFI fallback, and signal-frame handling.
 - 04/15 unwind_user: Support register rule for SP, FP and RA (Jens Remus)
   Adds ARCH_UNWIND_USER_REGS, unwind_user_init_regs(), and
   unwind_user_get_reg() so DW_CFA_register rules (e.g. s390 leaf functions
   spilling call-saved GPRs into other GPRs or FPRs) resolve on topmost and
   signal-interrupted frames.
 - 05/15 unwind_user: Support CFA based on any register (Jens Remus)
   Extends unwind_user_next_common() with UNWIND_USER_CFA_REGISTER via
   unwind_user_get_reg(), enabling leaf/prologue CFA definitions based on
   scratch registers (s390 stack-clash r1, x86 DRAP/perlasm scratch regs).

Architecture enablement (Patches 06-12):
 - 06/15 x86: unwind_user: Support Minimal DWARF CFI user unwinding
   Selects HAVE_UNWIND_USER_CFI on X86_64, provides x86-64 and IA-32 DWARF
   register mappings, and implements pt_regs-backed unwind_user_get_reg()
   so scratch-register CFA rules (such as OpenSSL/BoringSSL perlasm leaf
   routines and DRAP prologues) resolve on the topmost frame.
 - 07/15 arm64: unwind_user: Support Minimal DWARF CFI and FP user
   unwinding
   Selects HAVE_UNWIND_USER_CFI and HAVE_UNWIND_USER_FP on arm64 (which
   does not yet have upstream unwind_user FP support), providing AArch64
   and AArch32 compat DWARF register mappings, PAC stripping, FP frame
   definitions, and vDSO-address unwind_user_sigreturn() recovery.
 - 08/15 riscv: unwind_user: Support Minimal DWARF CFI and FP user
   unwinding
   Selects HAVE_UNWIND_USER_CFI and HAVE_UNWIND_USER_FP on MMU-enabled
   RISC-V (RV64 and RV32 compat), providing DWARF register mappings,
   psABI FP frame definitions, and vDSO-address unwind_user_sigreturn().
 - 09/15 scripts/sbom: Treat objcopy -g and --strip-debug as flags
   Prerequisite for Patch 10: Patch 10 switches the s390 vDSO strip rule
   from `objcopy -S` to `objcopy -g`, which the kernel SBOM savedcmd parser
   otherwise mis-parses as an option taking `vdso.so.dbg` as its argument,
   silently dropping the vDSO sources from the generated SBOM (the same bug
   already affects arch/arc's `--strip-debug` rule). Adds unit tests.
 - 10/15 s390/vdso: Keep function symbols in vDSO (Jens Remus)
   Changes the s390 vDSO strip flag from -S to -g so dynamic function
   symbols (including __kernel_{,rt_}sigreturn) remain visible for
   profiling symbolization and verification.
 - 11/15 s390: unwind_user: Support Minimal DWARF CFI user unwinding
   (Jens Remus)
   Selects HAVE_UNWIND_USER_CFI on s390x, defining DWARF register mappings
   (with sp_off = -160), GPR/FPR register-rule resolution, and
   unwind_user_sigreturn() for vDSO and SA_RESTORER signal frames.
 - 12/15 s390: unwind_user: Add lazy FPU save and Spectre v1 guard
   Follow-up to Patch 11 avoiding eager save_user_fpu_regs() on every
   unwound callchain (flushing FPU state lazily only if an FPR rule is
   evaluated) and clamping untrusted user .eh_frame register numbers with
   array_index_nospec() before indexing state->gprs[].

Selftests and MAINTAINERS (Patches 13-15):
 - 13/15 selftests/perf_events: Add Minimal DWARF CFI deferred user unwind
   test
   Multi-arch kselftest exercising -fomit-frame-pointer deferred unwinding
   across SP/FP-clobbered, VLA, DRAP, shrink-wrapped, hybrid anonymous RX
   JIT (CFI -> FP -> CFI), and self-contained x86-64/i386 perlasm leaf
   (DW_OP_plus_uconst and scratch-register CFA) frames.
 - 14/15 selftests/perf_events: Support s390 in unwind_user_cfi test
   (Jens Remus)
   Enables unwind_user_cfi on s390x (clobbering preferred FP r11).
 - 15/15 MAINTAINERS: Add Minimal DWARF CFI stack unwinding entry
   Registers the Minimal DWARF CFI interpreter, user unwinder, KUnit test,
   and kselftest under MAINTAINERS.


Changes since RFC v5 [5]
========================

Addresses design feedback to decouple PLT stub pattern matching from core
user-space CFI unwinding, as well as the sashiko-bot review of v5 [6]:

1. Split FDE-less PLT stub recovery out into a separate follow-on series:
   - Removed unwind_user_cfi_plt_frame() from include/linux/unwind_user.h
     and kernel/unwind/user_cfi.c (and dropped the unused out_vma_start /
     out_vma_end parameters from find_user_eh_frame_hdr()).
   - Removed arch/arm64/kernel/stacktrace.c, arch/riscv/kernel/stacktrace.c
     and arch/s390/kernel/stacktrace.c, plus the PLT matcher in
     arch/x86/kernel/stacktrace.c (~590 lines of opcode pattern matching)
     from Patches 6-8 and 12.
   - Removed the PLT stub subtest from Patch 13 (and moved v5 Patch 15
     into the separate PLT follow-on series), reducing this series from 16
     to 15 patches.

2. unwind: Add Minimal DWARF CFI bytecode interpreter (Patches 1-2):
   - In dwarf_cfi_eval_fde_streams(), reject 32-bit FDE ranges whose
     init_loc + pc_range wraps past U32_MAX on 64-bit kernels
     (arch->ws == 4), matching 32-bit kernel validation (sashiko-bot).
   - Added a KUnit regression test (case 14 in
     test_cfi_security_rejections()).

3. unwind_user: Support Minimal DWARF CFI user-space unwinding (Patch 3):
   - In get_user_word(), reject 4-byte reads starting in
     0xfffffffd..0xffffffff on 64-bit kernels so a 32-bit user read cannot
     straddle 4 GiB (sashiko-bot).
   - In DEFINE_PARSE_USER_ELF_EH_HDR(bits), bound elf_base, phoff_uaddr,
     and the end of the program header table to u##bits so malformed
     32-bit ELFs crossing 4 GiB return -EINVAL (and are negatively cached)
     rather than faulting with -EFAULT (sashiko-bot).

4. s390: unwind_user: Add lazy FPU save and Spectre v1 guard (Patch 12):
   - In unwind_user_sigreturn(), copy validated gprs and fprs directly
     into state and set state->fprs_valid = true instead of
     zero-initializing a 264-byte struct unwind_user_regs at function
     entry on every non-signal frame (sashiko-bot).

Left for discussion with Jens Remus (in Jens's untouched Patches 4 and 11):
 - Patch 4: sashiko-bot noted that unwind_user_next_common() currently
   allows sp == state->sp only when state->ra_valid is set, rather than
   state->ra_valid || state->regs_valid.
 - Patch 11: sashiko-bot noted that s390 unwind_user_sigreturn() probes
   user text with get_user() on every frame rather than checking
   VDSO_SYMBOL(current, {rt_,}sigreturn) first, and that the vDSO
   sigreturn FDEs lack .cfi_signal_frame / .cfi_undefined %r14 if
   UNWIND_USER_MAX_SIGNALS is exceeded.


Changes since RFC v4 [3]
========================

1. unwind: Add Minimal DWARF CFI bytecode interpreter (Patches 1-2):
   - Try an FDE starting exactly at the return address first (accepting it
     only if its CIE carries 'S') before falling back to return
     address - 1.
   - Reject out-of-range 4-byte encoded values (including DW_EH_PE_udata8
     > U32_MAX) with -EOVERFLOW and require absolute fde_count encoding.
   - Support an optional trailing DW_OP_plus_uconst post-dereference CFA
     addend (cfa_deref_off) on indirect CFA expressions
     (*(SP/FP + cfa_off) + cfa_deref_off) for OpenSSL/BoringSSL x86-64
     perlasm routines (raising Debian libcrypto.so.3 Minimal DWARF FDE
     coverage from 99.72% to 99.97% with 0 LLVM vs. kernel mismatches
     across 157,026 PCs).
   - Explicitly documented the Minimal DWARF CFI expression security
     boundary (fixed non-looping affine grammar, no expression stack, at
     most one memory dereference).
   - Emit the interpreter loop out of line once per stream mode (noinstr
     kmem and faultable user) and skip user bytes without copying them.

2. unwind_user: Support Minimal DWARF CFI user-space unwinding (Patch 3):
   - Propagate cfa_deref_off, skip anonymous PROT_NONE reservation gaps in
     lookup_vma_elf_base(), use second-chance (clock) replacement in the
     16-entry per-task VMA cache, check CONFIG_64BIT (not CONFIG_COMPAT)
     for 4-byte tasks, and handle cross-VMA page-boundary signal frames.

3. x86 / scripts/sbom / s390 / selftests (Patches 6, 9, 12, 13):
   - Added x86 ARCH_UNWIND_USER_REGS, unwind_user_init_regs() (masking
     sp/fp to u32 when ws == 4), and unwind_user_get_reg() (x86-64 0..15,
     IA-32 0..7 with swapped ecx/edx) plus self-contained x86-64 and i386
     perlasm leaf subtests (DW_OP_plus_uconst and %r9/%edx scratch-reg
     CFA) in unwind_user_cfi.c.
   - Added scripts/sbom fix for objcopy -g / --strip-debug (Patch 9).
   - Hardened s390 unwind_user_get_reg() GPR indexing with
     array_index_nospec() against Spectre v1 (Patch 12).
   - Made top-level asm() test symbols global, hidden, typed functions so
     unwind_user_cfi links cleanly with GCC and Clang -flto.


Verification & Testing (v6, Linux 7.4-rc7)
==========================================

1. Live QEMU kernel boots running unwind_user_cfi on all 4 architectures:
   - x86-64 (vng): 2/2 PASSED for GCC, GCC -flto, Clang -flto + ld.lld,
     and -m32 (IA-32 compat), exercising SP/VLA/DRAP/shrink-wrap/JIT
     fallback and both DW_OP_plus_uconst indirect CFA and scratch-register
     (%r9 / %edx) leaf subtests.
   - ARM64 (qemu-system-aarch64 -cpu max, PAC/BTI): static GCC and
     GCC -flto builds 1/1 PASSED (1 skip for x86-only leaf subtest).
   - RISC-V 64 (qemu-system-riscv64): static GCC and GCC -flto builds
     1/1 PASSED (1 skip for x86-only leaf subtest).
   - s390x (qemu-system-s390x, big-endian): 4/4 non-PLT live subtests
     PASSED (SP/r11-clobber/VLA/64B-align/shrink-wrap chain, topmost leaf
     DW_CFA_register RA in FPR via lazy FPU save, CFA = %r6 + 160, and
     signal-interrupted leaf DW_CFA_register RA in _sigregs FPR).

2. KUnit *dwarf_cfi* 9/9 PASSED (ARCH=um, including new 32-bit FDE range
   wrap regression test); scripts/sbom unit tests 75/75 PASSED.

3. Builds and static checks:
   - x86-64 (GCC), arm64, riscv, and s390 (LLVM=1) build with 0 warnings.
   - scripts/kernel-doc -none -Werror clean on all touched files;
     scripts/checkpatch.pl clean on all kernel patches.
   - verify_unwind (companion series, rebased on v6) clean on x86-64
     libcrypto.so.3 (13,360/13,364 FDEs, 99.97%, 0 Oracle 1 mismatches
     across 157,026 PCs) and v6 x86-64/arm64/riscv64 selftest binaries.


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
[5] [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261216053228.145757-1-irogers@google.com/
[6] sashiko-bot review of v5,
    https://lore.kernel.org/all/sashiko-outbox-272214@kernel.org/

Ian Rogers (10):
  unwind: Add Minimal DWARF CFI bytecode interpreter
  unwind: Add KUnit tests for Minimal DWARF CFI interpreter
  unwind_user: Support Minimal DWARF CFI user-space unwinding
  x86: unwind_user: Support Minimal DWARF CFI user unwinding
  arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  scripts/sbom: Treat objcopy -g and --strip-debug as flags
  s390: unwind_user: Add lazy FPU save and Spectre v1 guard
  selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test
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
 arch/arm64/include/asm/unwind_user.h          |  148 ++
 arch/arm64/kernel/signal.c                    |   62 +
 arch/arm64/kernel/vdso.c                      |    2 +-
 arch/riscv/Kconfig                            |    2 +
 arch/riscv/include/asm/signal32.h             |    9 +
 arch/riscv/include/asm/unwind_user.h          |   85 +
 arch/riscv/kernel/compat_signal.c             |   59 +
 arch/riscv/kernel/signal.c                    |   71 +
 arch/riscv/kernel/vdso.c                      |    2 +-
 arch/s390/Kconfig                             |    1 +
 arch/s390/include/asm/unwind_user.h           |  142 +
 arch/s390/include/asm/unwind_user_types.h     |   32 +
 arch/s390/kernel/signal.c                     |   90 +
 arch/s390/kernel/vdso/Makefile                |    2 +-
 arch/x86/Kconfig                              |    1 +
 arch/x86/include/asm/unwind_user.h            |   79 +-
 arch/x86/include/asm/unwind_user_types.h      |   19 +
 arch/x86/kernel/stacktrace.c                  |  114 +
 include/asm-generic/Kbuild                    |    1 +
 include/asm-generic/unwind_user_types.h       |    5 +
 include/linux/unwind_deferred_types.h         |    4 +
 include/linux/unwind_dwarf_cfi.h              |  231 ++
 include/linux/unwind_user.h                   |  155 ++
 include/linux/unwind_user_types.h             |  204 +-
 kernel/unwind/Makefile                        |   14 +-
 kernel/unwind/dwarf_cfi.c                     | 2325 +++++++++++++++++
 kernel/unwind/dwarf_cfi_kunit.c               | 1031 ++++++++
 kernel/unwind/user.c                          |  327 ++-
 kernel/unwind/user_cfi.c                      |  631 +++++
 .../command_parser_registry.py                |    5 +-
 .../tests/cmd_graph/test_savedcmd_parser.py   |   10 +
 .../testing/selftests/perf_events/.gitignore  |    1 +
 tools/testing/selftests/perf_events/Makefile  |    4 +-
 .../selftests/perf_events/unwind_user_cfi.c   |  794 ++++++
 37 files changed, 6645 insertions(+), 51 deletions(-)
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
2.98.0.rc1.299.g237ac43ce3-goog
