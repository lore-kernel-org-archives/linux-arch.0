Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291401;
	b=otQOP9wKLgbg8eo5mU3+B2TJOOOZjfrs32NeDyoD5IWds21KD4Fo/9Oxp1uaIyfWVAEn
	 Wh+SVtB0lzb1JwzVktMtJ4Q9AYXW5C3iniR3FRmLGT4mkUcrlcBX2QpVhRrUkwj2TugWr
	 kC4N+tNiMCWyNZY4E2DQUTpxFw3FZvE2vmiAhq1/OcdJ5nETlznxrOA7VBVBgsRsHQTIE
	 jcOcGAHii60eX7S3o3SkveqQ7gSEeN5XKbMJMu1mb1qEbqQkPVxK0MnofTW95X5cjG+PT
	 lU6kDYksRVXAHiU+Aw6hYSK54OhnsT/qXzEbBMr7B2CE85XbCBc4jlg3VNFjQd42khg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jcj1qn0eeJKdhRNNodiPa+g98CLqquFuByQVl5bPNNw=;
	b=Xs9Vd8gibSIGW25khI2KVeFfNhSulX3oTjiiXUZ0AGdLrjPCOJ2XHfh2xU4GSmZKiDhO
	 mYbLWQzyKHXcu6C3YrRAg/kFxjWV3C/P6Y5q+rIiqR9CSin6mVBYnz0UsRayqXSPd4mYu
	 b9gd5rz+UlJEy9eBQzHeMxgJdxyKCyDiSuaIsfP7dTQKdKqQIw8lDpaxJlHoLEq/W889t
	 4D1XkuJG/F95hrckLcJ4NgsJtjCcwrXW2lVL5VpXz/T+0lCwhnI5wguGVWy7skwdo+/fS
	 92kJzITpsMK/AbbVDTZUAaz6PumRToEW5OuYLtFA/y2O4OrC3NFSw/gkrT/+AuOTetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lb1sd1wJ;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA36606A326
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 23:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA36606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lb1sd1wJ
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so107531eec.1
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 15:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291400; x=1797896200; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcj1qn0eeJKdhRNNodiPa+g98CLqquFuByQVl5bPNNw=;
        b=lb1sd1wJA02lpZO5zXN03eEYC9yZmwhBTSM7DYjd8s3AlQ5gRFMD9GO4AtZBJIdj2S
         JG8v9iyOWeiBpw+NsyX9GuRfpLGA/SYYWP4wQCrM5Tj9Un9V40AbRLZIrMaeetJj9WGR
         FZU2jq6f4G6YyBYEJgT1v66eOphjLsDMH0W4hTA63xs7TCSeSlDe9NW5yeiyMwZYKjoi
         VAgUyKAAVnAajLuK2uKTwKZlxkJ+0L1JWdXwKyT+2GW1OwVXADMAaMJfmldi6WkLqZSi
         HuJ2YYZe3guyaLfPvoh2tvQcq2NQNt2HTUgvVtOcn7QMsYw9Iy7uYrDrvaS0uxELxG8t
         jTcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291400; x=1797896200;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcj1qn0eeJKdhRNNodiPa+g98CLqquFuByQVl5bPNNw=;
        b=hbe0NXRc1LMbpU0XNIcF+WeKazOufwV035mDy5tDDr/rIASz/IzotRFX2bwJkSQoiy
         q1X1qIfe1bEfSkvET5GWSwN3l6T7HIxYTDlmSvEQyUxS9g9C9qfD4cawmTanDylWWUTs
         ZGDwFBG02oGCSKci/2Gki+5UyrUE1VaQTl8nNKp83NJt/XkFXFnwHjuHtbI+CdgkMtFu
         G8Zl3sy3O44Qcy9ymnFXVdz2ZMPExJlzTXYPs2Vq3jhZIh001HU4f6IPNK0vexZgbO7S
         pqazm/1yUalixFw3YchUtBeSrAoHQtwUJuurorvrjLYkYCH2SuMEbdPKgIbzmo+1Z/4B
         56LQ==
X-Forwarded-Encrypted: i=1; AL+hErFtnS94qQdtmKZfSwXX4ADpEZD16b+J2c0QwFnGzci+dH/BXwFU8Uk++a9+97J8tqhYMSfNxtSDcp7X@vger.kernel.org
X-Gm-Message-State: AB4q+uE2GYHq2HLxlCKnniO1O3C+9PQfQa9BlocKeGCodDIaxwlJAJN/
	Oek+cSPR3X5+QRtDiWrbC85jlYteBPoJYDH/dvKP+iOVnVr4hOLZA5E7UKMozM+5JWvU5Kvda3N
	rkdCpE08lpA==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b5:9ce:e6d5])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c95:b0:386:a3fe:44de
 with SMTP id 5a478bee46e88-389fc963a0bmr8026021eec.28.1797291399432; Mon, 14
 Dec 2026 15:36:39 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:13 -0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-1-irogers@google.com>
Subject: [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This RFC v4 series introduces Minimal DWARF Call Frame Information (CFI)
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

This v4 integrates Jens Remus's s390 RFC v1 series [1] directly with our
RFC v3 series [2] (keeping Jens's commits cleanly attributed and placing
our follow-up s390 lazy FPU save and PLT stub support in separate patches),
adds an architecture-overridable PLT stub recovery hook
(unwind_user_cfi_plt_frame()) requested on v3 for linkers such as ld.lld
that omit .eh_frame FDEs for .plt/.plt.got/.plt.sec stubs, fixes load_bias
calculation for ld.lld / 64 KiB MAXPAGESIZE ELFs where RO and RX PT_LOAD
segments share vm_pgoff == 0, simplifies the core implementation for
review, and addresses all review and static-analysis findings.

The companion standalone host verifier (tools/unwind/verify_unwind,
extended with cross-endian decoding and SystemZ/s390x support by Jens
Remus) is posted separately as [RFC PATCH v2 00/11].


Changes since RFC v3
====================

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
     x86 (64-bit & IA-32 .plt0, lazy .plt, CET/IBT .plt/.plt.sec, .plt.got),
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
   - Replaced duplicated parse_user_elf64_eh_hdr()/parse_user_elf32_eh_hdr()
     with DEFINE_PARSE_USER_ELF_EH_HDR(bits), factored shared register
     memory reads in user.c, and moved dwarf_cfi_unwind_user_eh_frame_hdr()
     inline into include/linux/unwind_dwarf_cfi.h.
   - Added kmsan_unpoison_memory() to dwarf_cfi_parse_user_eh_frame_hdr(),
     validated arm64/riscv/s390 sigframe pointers before offset arithmetic,
     and guarded all four arch unwind_user_cfi_plt_frame() definitions with
     #if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
     so CONFIG_UNWIND_USER=n builds cleanly on every architecture.


Verification & Testing
======================

1. Real-hardware Fedora 45 s390x profiling (Jens Remus [1]):
   - System-wide `perf record -F 99 -a --call-graph fp,defer` while
     building Binutils with GCC and Clang: 99.4% of user/mixed callchains
     complete (31,279 / 31,456), 0% missing FDE; of the 111 incomplete
     callchains, 38 were in ld.lld FDE-less PLT stubs (now handled by
     s390's unwind_user_cfi_plt_frame() in Patch 11).

2. Live QEMU kernel boot testing across ALL 5 targets (Linux 7.4-rc6+):
   - x86-64 (qemu-system-x86_64 via vng): unwind_user_cfi 2/2 PASSED with
     GCC 64-bit, Clang + ld.lld 64-bit; live ld.lld topmost PLT probe
     unwound through tiny_ext@plt -> FP-clobbered caller -> main -> _start.
   - IA-32 compat (qemu-system-x86_64 via vng): unwind_user_cfi compiled
     with -m32 2/2 PASSED (including 32-bit JIT FP stub + FDE-less PLT).
   - ARM64 (qemu-system-aarch64 -cpu max with PAC/BTI/MTE/SVE2): static
     unwind_user_cfi 2/2 PASSED (SP/x29-clobber/VLA/DRAP/shrink-wrap/
     hybrid >16B JIT FP stub + signal-interrupted FDE-less PLT stub).
   - RISC-V 64 (qemu-system-riscv64 -cpu rv64): static unwind_user_cfi
     2/2 PASSED (SP/s0-clobber/VLA/DRAP/shrink-wrap/hybrid JIT FP stub +
     signal-interrupted FDE-less PLT stub).
   - s390x (qemu-system-s390x big-endian): standalone nolibc live test
     5/5 PASSED:
       1. SP + r11-clobber + VLA + 64B-align + shrink-wrap chain
       2. Signal-interrupted FDE-less canonical s390x PLT stub
       3. Topmost leaf DW_CFA_register RA in FPR f4 (lazy save_user_fpu_regs)
       4. Topmost leaf UNWIND_USER_CFA_REGISTER (CFA = %r6 + 160)
       5. Signal-interrupted leaf DW_CFA_register RA in FPR f9 (_sigregs FPR)

3. KUnit (*dwarf_cfi*, 8/8 subtests PASSED on all 5 environments):
   - qemu-system-x86_64, qemu-system-aarch64, qemu-system-riscv64,
     qemu-system-s390x (big-endian native), and ARCH=um (UML).

4. Build matrix, sanitizers, and docs:
   - CONFIG_UNWIND_USER=n (allnoconfig) builds clean across x86_64, arm64,
     riscv, and s390.
   - x86-64 LLVM=1 with CONFIG_KMSAN=y + CONFIG_PROFILE_ALL_BRANCHES=y +
     objtool (--hacks=jump_label --hacks=noinstr --uaccess --orc): 0 warnings.
   - scripts/kernel-doc -none -Werror: 0 warnings across all touched files.
   - verify_unwind (companion Series 2): 0 Oracle 1 mismatches and 0 kmem
     vs. user-stream mismatches across x86-64/aarch64/riscv64 glibc and
     big-endian s390x vdso.so / test ELFs.


References
==========

[1] [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/
[2] [RFC PATCH v3 0/8] unwind_user: Minimal DWARF CFI user-space unwinding,
    https://lore.kernel.org/all/20261207212625.1532012-1-irogers@google.com/

Ian Rogers (10):
  unwind: Add Minimal DWARF CFI bytecode interpreter
  unwind: Add KUnit tests for Minimal DWARF CFI interpreter
  unwind_user: Support Minimal DWARF CFI user-space unwinding
  x86: unwind_user: Support Minimal DWARF CFI user unwinding
  arm64: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  riscv: unwind_user: Support Minimal DWARF CFI and FP user unwinding
  s390: unwind_user: Add lazy FPU save and PLT stub fallback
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
 arch/s390/include/asm/unwind_user.h           |  139 ++
 arch/s390/include/asm/unwind_user_types.h     |   32 +
 arch/s390/kernel/signal.c                     |   89 +
 arch/s390/kernel/stacktrace.c                 |   98 +
 arch/s390/kernel/vdso/Makefile                |    2 +-
 arch/x86/Kconfig                              |    1 +
 arch/x86/include/asm/unwind_user.h            |   53 +-
 arch/x86/kernel/stacktrace.c                  |  125 ++
 include/asm-generic/Kbuild                    |    1 +
 include/asm-generic/unwind_user_types.h       |    5 +
 include/linux/unwind_deferred_types.h         |    4 +
 include/linux/unwind_dwarf_cfi.h              |  218 ++
 include/linux/unwind_user.h                   |  183 ++
 include/linux/unwind_user_types.h             |  195 +-
 kernel/unwind/Makefile                        |   14 +-
 kernel/unwind/dwarf_cfi.c                     | 2193 +++++++++++++++++
 kernel/unwind/dwarf_cfi_kunit.c               |  863 +++++++
 kernel/unwind/user.c                          |  307 ++-
 kernel/unwind/user_cfi.c                      |  592 +++++
 .../testing/selftests/perf_events/.gitignore  |    1 +
 tools/testing/selftests/perf_events/Makefile  |    4 +-
 .../selftests/perf_events/unwind_user_cfi.c   |  763 ++++++
 37 files changed, 6606 insertions(+), 46 deletions(-)
 create mode 100644 arch/arm64/include/asm/unwind_user.h
 create mode 100644 arch/riscv/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h
 create mode 100644 include/asm-generic/unwind_user_types.h
 create mode 100644 include/linux/unwind_dwarf_cfi.h
 create mode 100644 kernel/unwind/dwarf_cfi.c
 create mode 100644 kernel/unwind/dwarf_cfi_kunit.c
 create mode 100644 kernel/unwind/user_cfi.c
 create mode 100644 tools/testing/selftests/perf_events/unwind_user_cfi.c

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1.987.g2ec0ab4260-goog
