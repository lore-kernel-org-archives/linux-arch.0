Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399160;
	b=baTxAQxjhMu4w1pXhGtUPSccADPuao5n+wNr2F4ONTO4QBDyq7uaLLzQQ9u48da6+R7J
	 xyNt29IZRJCy6KX1xRDY33ALvDrFUiEE3kltHk7Sead+f1aFIEVRY1wJvz7fAr/qTxccI
	 H4WjtMFV03A07/dMD1ZTSNB1Y3PCUUETi75HAdfWZfi99z2UA5URj+1nPyguzQ9akONOz
	 zkMG4Lv42unLasVKhw1EhpfmFo+yGJFgLord8dPPuEpAuuOiLRQq2VQyth/2ZLs1/JR0A
	 XBzNrZ1RhJLH5g/9E0+lP+wBw+C+O74T7kF4oaAvYsaaKeNQT01lDFP/vsxpR6v/A5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rXYaaSw+oOnPcZigCaISUHtRvkF+S5/dU4b9VsPguwI=;
	b=Ie6c0jYyej4nhyBGa0q/JYseJCBgFUX3ImG9iQ90mkyrU6I7ShaI13r0dIV2Rx5d4jCu
	 V7QwzYMThpiHcsVJBpU7/1tPvllTaKxlrz9DfSsprYaOWcPdB+U8LH+gDFRqsKaIgDWZn
	 8XpLW2LfhFuMdU5SFaLvbCzTQFDHeWzTKZpngK2XLcBivTsuA0g1a0WsAT9GbcD0CXXDF
	 X+dJyCDjuuvscmhJICMvpz4rAQkRUn4V9T9B/jvvgP9kceAYQ0vuXL8SpR0NhFt+rNUTf
	 1SwZy6aJByqwnAq09w9nW1W5pzEc4X2wh7mTbiA+eCvgUGlupCUp4aOTy+tx8mCXaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2Vu6g1;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC1F606A337
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC1F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vg2Vu6g1
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f7dso149271c88.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399159; x=1798003959; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXYaaSw+oOnPcZigCaISUHtRvkF+S5/dU4b9VsPguwI=;
        b=Vg2Vu6g1ly4g0MbFekWZ6j7bWmA2wQDG0LPFiT8swtYjY9DAur/LdYJVqcGZpwWtUe
         SFeBQNKJ3vRbCgkgqIRM77m3i4I3R4LegW2bEXz+kmTPlOkcH9QB9p/OaKwHU3refmz7
         McQRh4XavSeexm2eKNiicZH1LiCf3vrcnZTXXyxa7ci2M8f6yftRl3Vay9ajmDE9OGQn
         6zmedpUtsaRT3eYj/zTNCNwY5hmuPaw8WhknXmCRg+36/nHA7voDAx3wR+XpUxoObKWe
         xUjba+/jRggexOU3nwAnoV1/GcTu4NTrsrqYywXA46SBls6JYmDbyaP2ffM6YS0vOrVR
         EhRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399159; x=1798003959;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXYaaSw+oOnPcZigCaISUHtRvkF+S5/dU4b9VsPguwI=;
        b=2tuEnQbrI2ZGa7/EOXbAi/0Falliqk1S7jqOVJWqDM+2OUUQ6afxKakiQOft8wqaU4
         yjX5GGpscnks5ykGUIALSvFj2tEHbWXFxGcfeUZradsOTD+f8nMa7qe5cPC74hwhqQRF
         j6Jf6mvDkNsUMZk7NnQpKxrRDeO10hUmRQ1X3dZlrGwgvnlCHSgyx9llUjyXWhpJdHgr
         qZ7mJRmceb9cG5ozl8XgjIefqxAflX6JrKA9aSlEUjp6QNZN/9t/cSGRodUPSzhuWunD
         Y5VoHLDaoDz7zjNFlNGp8Z4RzBnguew6uN6La0AGI5/G+UDgnalWY2Lfi/8qtybGKzxS
         VUeg==
X-Forwarded-Encrypted: i=1; AL+hErHlRY5sY+JXdeHEWpLwnfU6gBBDm4uuiqWetU9rhCBCn6tjX133vhpArhH+0L6b2wKXxNlX7/ALKAMy@vger.kernel.org
X-Gm-Message-State: AB4q+uHbSbUGB8FcK/wRn9UnMysWpvk3VqzrOm9GfTGiVWjG3Cnxgb/z
	1U+Zkf/jTJ5dCcjq+y2J0rv9dY13S9fiLKUgTxl5wD9Fcg77u9pk6y3IoG4WITuJpjchWaZqk9p
	oL4/SDvmZYA==
X-Received: from dlai27.prod.google.com ([2002:a05:701b:271b:b0:1b2:a4b:5bf2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbde:10b0:1b2:459d:331f
 with SMTP id a92af1059eb24-1b8f01e5cd4mr1155974c88.16.1797399158290; Tue, 15
 Dec 2026 21:32:38 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:15 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-4-irogers@google.com>
Subject: [RFC PATCH v5 03/16] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

Frame-pointer user-space unwinding fails whenever executables or shared
libraries are built with -fomit-frame-pointer, which remains the default
across most Linux distributions and prebuilt user-space binaries.
Meanwhile, virtually all ELF binaries already ship .eh_frame and
PT_GNU_EH_FRAME tables required by the platform ABI and C++ exception
handling.

Extend the generic user-space unwinder (kernel/unwind/user.c) with
UNWIND_USER_TYPE_CFI (CONFIG_HAVE_UNWIND_USER_CFI), resolving ELF
PT_GNU_EH_FRAME headers across executable VMAs in kernel/unwind/user_cfi.c.

Key design details:
 - Replace the boolean flags in struct unwind_user_frame with explicit
   enum unwind_user_cfa_rule and enum unwind_user_reg_rule fields
   ({cfa|sp|fp|ra}_rule, _off, and cfa_deref_off for post-dereference
   indirect CFA addends) aligned with struct dwarf_cfi_row, update the
   existing x86 ARCH_INIT_USER_FP_* initializers, degrade FP
   DW_CFA_register rules to fp = 0 instead of truncating the walk, guard
   CFA alignment with !signal for interrupted signal frames, allow an
   unchanged SP whenever the link register is valid (topmost or signal
   frames, e.g. prologues/epilogues on link-register architectures), and
   check signed offset wraparound against the task address width.
   Read 4-byte words for 4-byte tasks whenever CONFIG_64BIT rather than
   only with CONFIG_COMPAT, as a 64-bit x86 task can switch to the
   32-bit user code segment even with CONFIG_COMPAT=n.
 - Resolve the executable VMA and its file-offset-0 ELF base mapping
   locklessly under RCU speculation (mmap_lock_speculate_try_begin()/
   retry()) using a single VMA_ITERATOR maple-tree walk (mas_walk() +
   vma_prev(), skipping anonymous PROT_NONE reservation gaps such as
   those Android's Bionic leaves between PT_LOAD segments), falling
   back to mmap_read_lock_killable() only when a concurrent mmap
   writer is active, and perform all faultable user copies outside any
   MM lock.
 - Cache up to 16 executable VMA -> pre-parsed struct dwarf_cfi_user_hdr
   entries (including negative entries for non-ELF/JIT VMAs, never
   caching -EFAULT) in the existing per-task 4 KiB struct unwind_cache,
   validated across samples by mm, current->self_exec_id, mm->mm_lock_seq,
   and word size to eliminate cross-sample mmap_lock contention and
   redundant ELF / .eh_frame_hdr re-parsing. Replacement uses a
   second-chance (clock) policy so frequently hit mappings (the main
   binary, libc, [vdso]) survive tasks unwinding through more than 16
   executable VMAs. Any VMA change bumps mm_lock_seq and empties the
   cache, trading re-parsing after mmap activity for needing no extra
   state in struct mm_struct.
 - Batch ELF program header reads (8 phdrs per copy_from_user()) with an
   early exit once both the executable (PF_X) PT_LOAD segment with
   non-zero p_filesz covering vma_off and PT_GNU_EH_FRAME are found (so
   load_bias stays accurate even when ld.lld or 64 KiB MAXPAGESIZE ELFs
   map both the RO and RX segments with vm_pgoff == 0), and check
   exact-start signal trampolines lacking a leading NOP within the single
   .eh_frame_hdr binary search. When the return address starts a page,
   return address - 1 may lie in a different VMA, so a signal-frame FDE
   starting exactly at the return address in its own VMA is tried
   first.
 - Provide an overridable unwind_user_cfi_plt_frame() hook invoked when
   .eh_frame_hdr lookup returns -ENOENT inside a mapped ELF VMA at a
   topmost or signal-interrupted frame, allowing architectures to recover
   frames inside linker-generated .plt / .plt.got / .plt.sec stubs that
   lack synthesized FDEs (e.g. binaries linked with ld.lld or GNU ld
   --no-ld-generated-unwind-info).
 - Track stack-pointer validity (state->sp_valid and
   unwind_user_fp_sets_sp()) across mixed CFI -> FP -> CFI walks, support
   VAL_OFFSET and *(CFA + sp_off) / *(SP + sp_off) SP recovery, provide
   overridable unwind_user_frame_pointer(), unwind_user_fp_sets_sp(),
   unwind_user_sigreturn(), unwind_user_link_register(), and
   unwind_user_strip_pac() hooks, allow up to UNWIND_USER_MAX_SIGNALS
   signal frames per walk (SA_ONSTACK), and honor state->done from
   unwind_user_sigreturn().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/Kconfig                          |   5 +
 arch/x86/include/asm/unwind_user.h    |  13 +-
 include/linux/unwind_deferred_types.h |   4 +
 include/linux/unwind_user.h           | 133 ++++++
 include/linux/unwind_user_types.h     | 158 ++++++-
 kernel/unwind/Makefile                |   1 +
 kernel/unwind/user.c                  | 299 ++++++++++--
 kernel/unwind/user_cfi.c              | 641 ++++++++++++++++++++++++++
 8 files changed, 1212 insertions(+), 42 deletions(-)
 create mode 100644 kernel/unwind/user_cfi.c

diff --git a/arch/Kconfig b/arch/Kconfig
index f0e74e3e954a..1e800f81b065 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -522,6 +522,11 @@ config HAVE_UNWIND_USER_FP
 	bool
 	select UNWIND_USER
 
+config HAVE_UNWIND_USER_CFI
+	bool
+	select UNWIND_USER
+	select UNWIND_DWARF_CFI
+
 config HAVE_PERF_REGS
 	bool
 	help
diff --git a/arch/x86/include/asm/unwind_user.h b/arch/x86/include/asm/unwind_user.h
index 6e469044e4de..165f5e250168 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -20,16 +20,21 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
 
 #define ARCH_INIT_USER_FP_FRAME(ws)			\
+	.cfa_rule	= UNWIND_USER_CFA_FP,		\
 	.cfa_off	=  2*(ws),			\
+	.sp_rule	= UNWIND_USER_REG_SAME,		\
+	.ra_rule	= UNWIND_USER_REG_OFFSET,	\
 	.ra_off		= -1*(ws),			\
-	.fp_off		= -2*(ws),			\
-	.use_fp		= true,
+	.fp_rule	= UNWIND_USER_REG_OFFSET,	\
+	.fp_off		= -2*(ws),
 
 #define ARCH_INIT_USER_FP_ENTRY_FRAME(ws)		\
+	.cfa_rule	= UNWIND_USER_CFA_SP,		\
 	.cfa_off	=  1*(ws),			\
+	.sp_rule	= UNWIND_USER_REG_SAME,		\
+	.ra_rule	= UNWIND_USER_REG_OFFSET,	\
 	.ra_off		= -1*(ws),			\
-	.fp_off		= 0,				\
-	.use_fp		= false,
+	.fp_rule	= UNWIND_USER_REG_SAME,
 
 static inline bool unwind_user_at_function_start(struct pt_regs *regs)
 {
diff --git a/include/linux/unwind_deferred_types.h b/include/linux/unwind_deferred_types.h
index 18fa3932f61c..741856d91029 100644
--- a/include/linux/unwind_deferred_types.h
+++ b/include/linux/unwind_deferred_types.h
@@ -4,10 +4,14 @@
 
 #include <linux/types.h>
 #include <linux/atomic.h>
+#include <linux/unwind_user_types.h>
 
 struct unwind_cache {
 	unsigned long		unwind_completed;
 	unsigned int		nr_entries;
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+	struct unwind_user_cfi_table cfi_cache;
+#endif
 	unsigned long		entries[];
 };
 
diff --git a/include/linux/unwind_user.h b/include/linux/unwind_user.h
index 64618618febd..677c6048f891 100644
--- a/include/linux/unwind_user.h
+++ b/include/linux/unwind_user.h
@@ -2,6 +2,8 @@
 #ifndef _LINUX_UNWIND_USER_H
 #define _LINUX_UNWIND_USER_H
 
+#include <linux/errno.h>
+#include <linux/ptrace.h>
 #include <linux/unwind_user_types.h>
 #include <asm/unwind_user.h>
 
@@ -16,6 +18,12 @@
 #endif
 
 #ifndef unwind_user_at_function_start
+/**
+ * unwind_user_at_function_start() - Default stub for function-entry detection
+ * @regs: User-mode register state.
+ *
+ * Return: false when the architecture does not override entry detection.
+ */
 static inline bool unwind_user_at_function_start(struct pt_regs *regs)
 {
 	return false;
@@ -23,6 +31,131 @@ static inline bool unwind_user_at_function_start(struct pt_regs *regs)
 #define unwind_user_at_function_start unwind_user_at_function_start
 #endif
 
+#ifndef unwind_user_frame_pointer
+/**
+ * unwind_user_frame_pointer() - Default helper returning @regs's frame pointer
+ * @regs: User-mode register state.
+ *
+ * Return: Architectural user frame pointer from frame_pointer(@regs) when
+ * CONFIG_HAVE_UNWIND_USER_FP is enabled, or 0 otherwise.
+ */
+static inline unsigned long unwind_user_frame_pointer(struct pt_regs *regs)
+{
+#ifdef CONFIG_HAVE_UNWIND_USER_FP
+	return frame_pointer(regs);
+#else
+	return 0;
+#endif
+}
+
+#define unwind_user_frame_pointer unwind_user_frame_pointer
+#endif
+
+#ifndef unwind_user_fp_sets_sp
+/**
+ * unwind_user_fp_sets_sp() - Whether FP unwinding recovers exact caller SP
+ *
+ * Return: true on architectures where the frame record resides at a fixed
+ * offset from the caller's stack pointer (e.g. x86 and RISC-V), or false when
+ * it resides at the bottom of the callee's frame (e.g. ARM64).
+ */
+static inline bool unwind_user_fp_sets_sp(void)
+{
+	return true;
+}
+
+#define unwind_user_fp_sets_sp unwind_user_fp_sets_sp
+#endif
+
+#ifndef unwind_user_link_register
+/**
+ * unwind_user_link_register() - Default stub for architectures without an LR
+ * @regs: User-mode register state.
+ * @ra: Unused output link register pointer.
+ *
+ * Return: false on architectures where calls push the return address on stack.
+ */
+static inline bool unwind_user_link_register(struct pt_regs *regs,
+					     unsigned long *ra)
+{
+	return false;
+}
+
+#define unwind_user_link_register unwind_user_link_register
+#endif
+
+#ifndef unwind_user_strip_pac
+/**
+ * unwind_user_strip_pac() - Default no-op PAC stripping helper
+ * @ip: Recovered user instruction pointer.
+ * @ra_signed: Whether CFI marked the return address as PAC-signed.
+ *
+ * Return: @ip unchanged on architectures without pointer authentication.
+ */
+static inline unsigned long unwind_user_strip_pac(unsigned long ip,
+						  bool ra_signed)
+{
+	return ip;
+}
+
+#define unwind_user_strip_pac unwind_user_strip_pac
+#endif
+
+#ifndef unwind_user_sigreturn
+/**
+ * unwind_user_sigreturn() - Default stub for arch signal-trampoline unwinding
+ * @state: Current user unwind state.
+ *
+ * Return: false on architectures whose signal trampolines unwind via CFI/FP.
+ */
+static inline bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	return false;
+}
+
+#define unwind_user_sigreturn unwind_user_sigreturn
+#endif
+
+#ifndef unwind_user_cfi_plt_frame
+/**
+ * unwind_user_cfi_plt_frame() - Recover frame rules for a PLT stub lacking CFI
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Linkers such as ld.lld (or GNU ld with --no-ld-generated-unwind-info) do
+ * not emit .eh_frame FDEs for .plt / .plt.got / .plt.sec stubs. When CFI
+ * table lookup returns -ENOENT inside a mapped ELF binary at a topmost or
+ * signal-interrupted frame, architectures may override this hook to match
+ * canonical PLT instruction sequences at @state->ip and populate @out_frame.
+ *
+ * Return: 0 if @state->ip matched a PLT stub and @out_frame was populated,
+ * or a negative errno (such as -ENOENT) otherwise.
+ */
+static inline int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+					    unsigned long vma_start,
+					    unsigned long vma_end,
+					    struct unwind_user_frame *out_frame)
+{
+	return -ENOENT;
+}
+
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_next_cfi(struct unwind_user_state *state,
+			 struct unwind_user_frame *out_frame, bool *out_signal);
+#else
+static inline int unwind_user_next_cfi(struct unwind_user_state *state,
+				       struct unwind_user_frame *out_frame,
+				       bool *out_signal)
+{
+	return -EINVAL;
+}
+#endif
+
 int unwind_user(struct unwind_stacktrace *trace, unsigned int max_entries);
 
 #endif /* _LINUX_UNWIND_USER_H */
diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 412729a269bc..1e14c3739ecd 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -2,43 +2,187 @@
 #ifndef _LINUX_UNWIND_USER_TYPES_H
 #define _LINUX_UNWIND_USER_TYPES_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
+#include <linux/unwind_dwarf_cfi.h>
 
-/*
- * Unwind types, listed in priority order: lower numbers are attempted first if
- * available.
+struct mm_struct;
+
+/**
+ * enum unwind_user_type_bits - Priority bit indices for user-space unwinders
+ * @UNWIND_USER_TYPE_CFI_BIT: Bit index for Minimal DWARF CFI (.eh_frame_hdr).
+ * @UNWIND_USER_TYPE_FP_BIT: Bit index for architectural frame-pointer chains.
+ * @NR_UNWIND_USER_TYPE_BITS: Total number of user-space unwind method bits.
+ *
+ * Listed in priority order: lower bit indices are attempted first on each
+ * frame when enabled in &unwind_user_state.available_types.
  */
 enum unwind_user_type_bits {
-	UNWIND_USER_TYPE_FP_BIT =		0,
+	UNWIND_USER_TYPE_CFI_BIT =		0,
+	UNWIND_USER_TYPE_FP_BIT =		1,
 
 	NR_UNWIND_USER_TYPE_BITS,
 };
 
+/**
+ * enum unwind_user_type - Bitmask values identifying a user-space unwind method
+ * @UNWIND_USER_TYPE_NONE: No active unwind method (initial or terminal state).
+ * @UNWIND_USER_TYPE_CFI: Unwind using Minimal DWARF CFI via PT_GNU_EH_FRAME.
+ * @UNWIND_USER_TYPE_FP: Unwind using architectural frame-pointer records.
+ */
 enum unwind_user_type {
-	/* Type "none" for the start of stack walk iteration. */
 	UNWIND_USER_TYPE_NONE =			0,
+	UNWIND_USER_TYPE_CFI =			BIT(UNWIND_USER_TYPE_CFI_BIT),
 	UNWIND_USER_TYPE_FP =			BIT(UNWIND_USER_TYPE_FP_BIT),
 };
 
+/**
+ * struct unwind_stacktrace - Captured user-space callchain buffer
+ * @nr: Number of instruction pointers stored in @entries.
+ * @entries: Caller-allocated array of user instruction pointers.
+ */
 struct unwind_stacktrace {
 	unsigned int	nr;
 	unsigned long	*entries;
 };
 
+/**
+ * enum unwind_user_cfa_rule - Addressing mode for computing the user CFA
+ * @UNWIND_USER_CFA_UNDEFINED: CFA rule has not been established.
+ * @UNWIND_USER_CFA_SP: CFA = SP + @cfa_off.
+ * @UNWIND_USER_CFA_FP: CFA = FP + @cfa_off.
+ * @UNWIND_USER_CFA_FP_INDIRECT: CFA = *(FP + @cfa_off) + @cfa_deref_off
+ *                              (DRAP or stack-realigned frame).
+ * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) + @cfa_deref_off
+ *                              (sigframe or stack-realigned frame).
+ */
+enum unwind_user_cfa_rule {
+	UNWIND_USER_CFA_UNDEFINED = 0,
+	UNWIND_USER_CFA_SP,
+	UNWIND_USER_CFA_FP,
+	UNWIND_USER_CFA_FP_INDIRECT,
+	UNWIND_USER_CFA_SP_INDIRECT,
+};
+
+/**
+ * enum unwind_user_reg_rule - Recovery rule for caller's user SP, FP, or RA
+ * @UNWIND_USER_REG_SAME: Register retains its value from the current frame
+ *                        (or defaults to CFA for SP).
+ * @UNWIND_USER_REG_OFFSET: Saved on the stack at *(CFA + off).
+ * @UNWIND_USER_REG_FP_OFFSET: Saved relative to FP at *(FP + off).
+ * @UNWIND_USER_REG_SP_OFFSET: Saved relative to SP at *(SP + off).
+ * @UNWIND_USER_REG_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @UNWIND_USER_REG_UNDEFINED: Explicitly undefined (marks bottom of stack for
+ *                             RA, or untracked/zeroed for FP).
+ */
+enum unwind_user_reg_rule {
+	UNWIND_USER_REG_SAME = 0,
+	UNWIND_USER_REG_OFFSET,
+	UNWIND_USER_REG_FP_OFFSET,
+	UNWIND_USER_REG_SP_OFFSET,
+	UNWIND_USER_REG_VAL_OFFSET,
+	UNWIND_USER_REG_UNDEFINED,
+};
+
+/**
+ * struct unwind_user_frame - Evaluated unwind rule for stepping one user frame
+ * @cfa_off: Byte offset added to the CFA base register (before dereference
+ *           for indirect CFA rules).
+ * @cfa_deref_off: Non-negative post-dereference byte offset added after
+ *                 loading *(base + @cfa_off) for indirect CFA rules (0 when
+ *                 absent).
+ * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
+ * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
+ * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
+ * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
+ * @fp_rule: Recovery rule for FP (&enum unwind_user_reg_rule).
+ * @ra_rule: Recovery rule for RA (&enum unwind_user_reg_rule).
+ * @ra_signed: True if the recovered RA carries an AArch64 PAC signature.
+ */
 struct unwind_user_frame {
 	s32 cfa_off;
-	s32 ra_off;
+	s32 cfa_deref_off;
+	s32 sp_off;
 	s32 fp_off;
-	bool use_fp;
+	s32 ra_off;
+	u8 cfa_rule;
+	u8 sp_rule;
+	u8 fp_rule;
+	u8 ra_rule;
+	bool ra_signed;
+};
+
+#define UNWIND_USER_CFI_CACHE_SIZE	16U
+
+/**
+ * struct unwind_user_cfi_cache - Cached VMA -> parsed .eh_frame_hdr mapping
+ * @vma_start: Start virtual address of the cached executable VMA.
+ * @vma_end: End virtual address (exclusive) of the cached executable VMA
+ *           (0 marks an unused slot).
+ * @hdr: Parsed .eh_frame_hdr search-table descriptor (@hdr.hdr_uaddr == 0
+ *       marks a negative cache entry for non-ELF/JIT VMAs).
+ */
+struct unwind_user_cfi_cache {
+	unsigned long			vma_start;
+	unsigned long			vma_end;
+	struct dwarf_cfi_user_hdr	hdr;
 };
 
+/**
+ * struct unwind_user_cfi_table - Per-task mm_lock_seq-validated CFI VMA cache
+ * @mm: Address space for which @entries were populated.
+ * @exec_id: Task self_exec_id when @entries were populated (prevents mm ABA).
+ * @mm_seq: Even mm->mm_lock_seq snapshot validating @entries against VMA edits.
+ * @next: Second-chance (clock) replacement hand into @entries.
+ * @referenced: Bitmask of @entries hit since the @next hand last passed them.
+ * @ws: User word size in bytes (4 or 8) for which @entries were parsed.
+ * @entries: Cached executable VMA -> parsed .eh_frame_hdr descriptors.
+ */
+struct unwind_user_cfi_table {
+	struct mm_struct		*mm;
+	u64				exec_id;
+	unsigned int			mm_seq;
+	unsigned int			next;
+	u16				referenced;
+	u8				ws;
+	struct unwind_user_cfi_cache	entries[UNWIND_USER_CFI_CACHE_SIZE];
+};
+
+#define UNWIND_USER_MAX_SIGNALS	4U
+
+/**
+ * struct unwind_user_state - Iteration state for a user-space stack walk
+ * @ip: Current frame's user instruction pointer.
+ * @sp: Current frame's user stack pointer.
+ * @fp: Current frame's user frame pointer.
+ * @ra: Link register value for leaf/topmost frames when @ra_valid is true.
+ * @ws: User word size in bytes (4 for compat 32-bit tasks, 8 for 64-bit tasks).
+ * @current_type: Unwind method used for the current step.
+ * @available_types: Bitmask of &enum unwind_user_type methods available.
+ * @nr_signals: Number of signal frames unwound so far during this walk.
+ * @ra_valid: True if @ra holds a live link register value for this frame.
+ * @sp_valid: True if @sp holds the exact stack pointer of the current frame;
+ *            false after an architectural FP step that only establishes a lower
+ *            bound on the caller's SP.
+ * @signal: True if the current frame was entered from a signal trampoline, so
+ *          @ip points directly at the interrupted instruction rather than
+ *          immediately after a call instruction.
+ * @topmost: True when unwinding the innermost interrupted user frame.
+ * @done: True once the stack walk has reached the bottom or terminated.
+ */
 struct unwind_user_state {
 	unsigned long				ip;
 	unsigned long				sp;
 	unsigned long				fp;
+	unsigned long				ra;
 	unsigned int				ws;
 	enum unwind_user_type			current_type;
 	unsigned int				available_types;
+	unsigned int				nr_signals;
+	bool					ra_valid;
+	bool					sp_valid;
+	bool					signal;
 	bool					topmost;
 	bool					done;
 };
diff --git a/kernel/unwind/Makefile b/kernel/unwind/Makefile
index 73a1ccc2ad77..954083868790 100644
--- a/kernel/unwind/Makefile
+++ b/kernel/unwind/Makefile
@@ -9,4 +9,5 @@ KCOV_INSTRUMENT_dwarf_cfi.o := n
 
 obj-$(CONFIG_UNWIND_DWARF_CFI)		+= dwarf_cfi.o
 obj-$(CONFIG_UNWIND_USER)		+= user.o deferred.o
+obj-$(CONFIG_HAVE_UNWIND_USER_CFI)	+= user_cfi.o
 obj-$(CONFIG_UNWIND_DWARF_CFI_KUNIT_TEST) += dwarf_cfi_kunit.o
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 90ab3c1a205e..16ba2246c38b 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -1,8 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
-* Generic interfaces for unwinding user space
-*/
+ * Generic interfaces for unwinding user space.
+ */
 #include <linux/kernel.h>
+#include <linux/limits.h>
+#include <linux/overflow.h>
 #include <linux/sched.h>
 #include <linux/sched/task_stack.h>
 #include <linux/unwind_user.h>
@@ -11,56 +13,242 @@
 #define for_each_user_frame(state) \
 	for (unwind_user_start(state); !(state)->done; unwind_user_next(state))
 
+/**
+ * add_user_off() - Add a signed byte offset to a user address without wrapping
+ * @base: Base user virtual address.
+ * @off: Signed 32-bit byte offset to add to @base.
+ * @ws: User word size in bytes (4 or 8); 4-byte tasks on 64-bit kernels
+ *      reject results above U32_MAX.
+ * @out: Output validated user virtual address.
+ *
+ * The 4-byte checks here and in get_user_word() depend on CONFIG_64BIT rather
+ * than CONFIG_COMPAT: on x86-64 a 64-bit task can switch to the 32-bit user
+ * code segment even with CONFIG_COMPAT=n, in which case
+ * unwind_user_word_size() reports 4.
+ *
+ * Return: true if @base + @off is in range without unsigned overflow/underflow,
+ * or false otherwise.
+ */
+static inline bool add_user_off(unsigned long base, s32 off, unsigned int ws,
+				unsigned long *out)
+{
+	unsigned long res;
+
+	if (off >= 0) {
+		if (check_add_overflow(base, (unsigned long)off, &res))
+			return false;
+	} else {
+		unsigned long mag = (unsigned long)(-(s64)off);
+
+		if (base < mag)
+			return false;
+		res = base - mag;
+	}
+
+#ifdef CONFIG_64BIT
+	if (ws == sizeof(u32) && res > U32_MAX)
+		return false;
+#endif
+
+	*out = res;
+	return true;
+}
+
+/**
+ * get_user_word() - Read one native or compat word from user memory
+ * @word: Output zero-extended word value.
+ * @base: Base user virtual address.
+ * @off: Signed byte offset added to @base via add_user_off().
+ * @ws: User word size in bytes (4 or 8).
+ *
+ * Return: 0 on success, or -EFAULT if the address overflows or faults.
+ */
 static inline int
-get_user_word(unsigned long *word, unsigned long base, int off, unsigned int ws)
+get_user_word(unsigned long *word, unsigned long base, s32 off, unsigned int ws)
 {
-	unsigned long __user *addr = (void __user *)base + off;
-#ifdef CONFIG_COMPAT
-	if (ws == sizeof(int)) {
-		unsigned int data;
-		int ret = get_user(data, (unsigned int __user *)addr);
+	unsigned long addr;
+
+	if (!add_user_off(base, off, ws, &addr))
+		return -EFAULT;
+
+#ifdef CONFIG_64BIT
+	if (ws == sizeof(u32)) {
+		u32 data;
+		int ret = get_user(data, (u32 __user *)addr);
+
 		*word = data;
 		return ret;
 	}
 #endif
-	return get_user(*word, addr);
+	return get_user(*word, (unsigned long __user *)addr);
+}
+
+/**
+ * unwind_user_read_reg() - Load a saved user register according to @rule
+ * @state: Current user-space unwind state.
+ * @rule: Offset-based recovery rule (%UNWIND_USER_REG_OFFSET,
+ *        %UNWIND_USER_REG_FP_OFFSET, or %UNWIND_USER_REG_SP_OFFSET).
+ * @cfa: Computed Canonical Frame Address for the current frame.
+ * @off: Signed byte offset from the selected base (@cfa, FP, or SP).
+ * @val: Output recovered register value.
+ *
+ * Return: 0 on success, or -EINVAL if @rule is invalid, SP is unavailable, or
+ * the user stack read faults.
+ */
+static int unwind_user_read_reg(const struct unwind_user_state *state, u8 rule,
+				unsigned long cfa, s32 off, unsigned long *val)
+{
+	unsigned long base;
+
+	switch (rule) {
+	case UNWIND_USER_REG_OFFSET:
+		base = cfa;
+		break;
+	case UNWIND_USER_REG_FP_OFFSET:
+		base = state->fp;
+		break;
+	case UNWIND_USER_REG_SP_OFFSET:
+		if (!state->sp_valid)
+			return -EINVAL;
+		base = state->sp;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return get_user_word(val, base, off, state->ws) ? -EINVAL : 0;
 }
 
+/**
+ * unwind_user_next_common() - Apply a frame rule to step @state to its caller
+ * @state: Current user-space unwind state updated in place on success.
+ * @frame: Evaluated CFA, SP, FP, and RA recovery rules (from CFI or FP).
+ * @signal: True if this frame is a signal trampoline (relaxes SP monotonicity
+ *          and alignment checks for alternate signal stacks).
+ *
+ * Computes the CFA, recovers caller SP, RA (stripping PAC when indicated), and
+ * FP, validates stack progress and alignment, and clears single-frame flags
+ * such as @state->topmost and @state->ra_valid.
+ *
+ * Return: 0 on success, -ENOENT if RA is zero or %UNWIND_USER_REG_UNDEFINED
+ * (marking @state->done), or -EINVAL if the frame rule or stack read fails.
+ */
 static int unwind_user_next_common(struct unwind_user_state *state,
-				   const struct unwind_user_frame *frame)
+				   const struct unwind_user_frame *frame,
+				   bool signal)
 {
-	unsigned long cfa, fp, ra;
+	unsigned long cfa, sp, fp, ra;
+
+	if (signal && state->nr_signals >= UNWIND_USER_MAX_SIGNALS)
+		return -EINVAL;
 
 	/* Get the Canonical Frame Address (CFA) */
-	if (frame->use_fp) {
-		if (state->fp < state->sp)
+	switch (frame->cfa_rule) {
+	case UNWIND_USER_CFA_SP:
+		if (!state->sp_valid ||
+		    !add_user_off(state->sp, frame->cfa_off, state->ws, &cfa))
 			return -EINVAL;
-		cfa = state->fp;
-	} else {
-		cfa = state->sp;
+		break;
+	case UNWIND_USER_CFA_FP:
+		if ((!signal && state->fp < state->sp) ||
+		    !add_user_off(state->fp, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	case UNWIND_USER_CFA_SP_INDIRECT:
+		if (!state->sp_valid ||
+		    get_user_word(&cfa, state->sp, frame->cfa_off, state->ws) ||
+		    !add_user_off(cfa, frame->cfa_deref_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	case UNWIND_USER_CFA_FP_INDIRECT:
+		if ((!signal && state->fp < state->sp) ||
+		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws) ||
+		    !add_user_off(cfa, frame->cfa_deref_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/* Make sure that the CFA is word aligned */
+	if (!signal && (cfa & (state->ws - 1)))
+		return -EINVAL;
+
+	/* Get the caller Stack Pointer (SP) */
+	switch (frame->sp_rule) {
+	case UNWIND_USER_REG_SAME:
+		sp = cfa;
+		break;
+	case UNWIND_USER_REG_VAL_OFFSET:
+		if (!add_user_off(cfa, frame->sp_off, state->ws, &sp))
+			return -EINVAL;
+		break;
+	default:
+		if (unwind_user_read_reg(state, frame->sp_rule, cfa,
+					 frame->sp_off, &sp))
+			return -EINVAL;
+		break;
 	}
-	cfa += frame->cfa_off;
 
-	/* Make sure that stack is not going in wrong direction */
-	if (cfa <= state->sp)
+	/*
+	 * Make sure that stack is not going in wrong direction. The SP may be
+	 * unchanged if the frame has not allocated its stack frame yet (or has
+	 * already deallocated it), i.e. in the prologue or epilogue of the
+	 * topmost frame or of a frame interrupted by a signal, where ra_valid
+	 * is set.
+	 */
+	if (!signal && (state->ra_valid ? sp < state->sp : sp <= state->sp))
 		return -EINVAL;
 
-	/* Make sure that the address is word aligned */
-	if (cfa & (state->ws - 1))
+	/* Make sure that the stack pointer is word aligned */
+	if (!signal && (sp & (state->ws - 1)))
 		return -EINVAL;
 
 	/* Get the Return Address (RA) */
-	if (get_user_word(&ra, cfa, frame->ra_off, state->ws))
-		return -EINVAL;
+	switch (frame->ra_rule) {
+	case UNWIND_USER_REG_SAME:
+		if (!state->ra_valid)
+			return -EINVAL;
+		ra = state->ra;
+		break;
+	case UNWIND_USER_REG_UNDEFINED:
+		state->done = true;
+		return -ENOENT;
+	default:
+		if (unwind_user_read_reg(state, frame->ra_rule, cfa,
+					 frame->ra_off, &ra))
+			return -EINVAL;
+		break;
+	}
+
+	ra = unwind_user_strip_pac(ra, frame->ra_signed);
+	if (!ra) {
+		state->done = true;
+		return -ENOENT;
+	}
 
 	/* Get the Frame Pointer (FP) */
-	if (frame->fp_off && get_user_word(&fp, cfa, frame->fp_off, state->ws))
-		return -EINVAL;
+	switch (frame->fp_rule) {
+	case UNWIND_USER_REG_SAME:
+		fp = state->fp;
+		break;
+	case UNWIND_USER_REG_UNDEFINED:
+		fp = 0;
+		break;
+	default:
+		if (unwind_user_read_reg(state, frame->fp_rule, cfa,
+					 frame->fp_off, &fp))
+			return -EINVAL;
+		break;
+	}
 
 	state->ip = ra;
-	state->sp = cfa;
-	if (frame->fp_off)
-		state->fp = fp;
+	state->sp = sp;
+	state->fp = fp;
+	if (signal)
+		state->nr_signals++;
+	state->signal = signal;
+	state->ra_valid = false;
 	state->topmost = false;
 	return 0;
 }
@@ -68,18 +256,28 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 static int unwind_user_next_fp(struct unwind_user_state *state)
 {
 	struct pt_regs *regs = task_pt_regs(current);
+	int ret;
 
 	if (state->topmost && unwind_user_at_function_start(regs)) {
 		const struct unwind_user_frame fp_entry_frame = {
 			ARCH_INIT_USER_FP_ENTRY_FRAME(state->ws)
 		};
-		return unwind_user_next_common(state, &fp_entry_frame);
+
+		ret = unwind_user_next_common(state, &fp_entry_frame,
+					      /*signal=*/false);
+		if (!ret)
+			state->sp_valid = true;
+		return ret;
 	}
 
 	const struct unwind_user_frame fp_frame = {
 		ARCH_INIT_USER_FP_FRAME(state->ws)
 	};
-	return unwind_user_next_common(state, &fp_frame);
+
+	ret = unwind_user_next_common(state, &fp_frame, /*signal=*/false);
+	if (!ret)
+		state->sp_valid = unwind_user_fp_sets_sp();
+	return ret;
 }
 
 static int unwind_user_next(struct unwind_user_state *state)
@@ -90,11 +288,35 @@ static int unwind_user_next(struct unwind_user_state *state)
 	if (state->done)
 		return -EINVAL;
 
+	if (state->nr_signals < UNWIND_USER_MAX_SIGNALS &&
+	    unwind_user_sigreturn(state)) {
+		state->sp_valid = true;
+		state->nr_signals++;
+		return 0;
+	}
+	if (state->done) {
+		state->current_type = UNWIND_USER_TYPE_NONE;
+		return -EINVAL;
+	}
+
 	for_each_set_bit(bit, &iter_mask, NR_UNWIND_USER_TYPE_BITS) {
 		enum unwind_user_type type = BIT(bit);
 
 		state->current_type = type;
 		switch (type) {
+		case UNWIND_USER_TYPE_CFI: {
+			struct unwind_user_frame frame;
+			bool signal = false;
+
+			if (!unwind_user_next_cfi(state, &frame, &signal) &&
+			    !unwind_user_next_common(state, &frame, signal)) {
+				state->sp_valid = true;
+				return 0;
+			}
+			if (state->done)
+				break;
+			continue;
+		}
 		case UNWIND_USER_TYPE_FP:
 			if (!unwind_user_next_fp(state))
 				return 0;
@@ -123,22 +345,37 @@ static int unwind_user_start(struct unwind_user_state *state)
 		return -EINVAL;
 	}
 
+	if (IS_ENABLED(CONFIG_HAVE_UNWIND_USER_CFI))
+		state->available_types |= UNWIND_USER_TYPE_CFI;
 	if (IS_ENABLED(CONFIG_HAVE_UNWIND_USER_FP))
 		state->available_types |= UNWIND_USER_TYPE_FP;
 
 	state->ip = instruction_pointer(regs);
 	state->sp = user_stack_pointer(regs);
-	state->fp = frame_pointer(regs);
+	state->fp = unwind_user_frame_pointer(regs);
+	state->ra_valid = unwind_user_link_register(regs, &state->ra);
 	state->ws = unwind_user_word_size(regs);
 	if (!state->ws) {
 		state->done = true;
 		return -EINVAL;
 	}
+	state->sp_valid = true;
 	state->topmost = true;
 
 	return 0;
 }
 
+/**
+ * unwind_user() - Capture a user-space stack trace for the current task
+ * @trace: Output stack trace descriptor with caller-allocated @trace->entries.
+ * @max_entries: Maximum number of instruction pointers to store in @trace.
+ *
+ * Must be called in sleepable task context (e.g. syscall return / task_work
+ * deferred unwinding) because user stack and ELF .eh_frame_hdr reads may fault.
+ *
+ * Return: 0 on success (including 0 entries for kernel threads), or -EINVAL if
+ * @max_entries is 0.
+ */
 int unwind_user(struct unwind_stacktrace *trace, unsigned int max_entries)
 {
 	struct unwind_user_state state;
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
new file mode 100644
index 000000000000..18600554b74b
--- /dev/null
+++ b/kernel/unwind/user_cfi.c
@@ -0,0 +1,641 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * User-space Minimal DWARF CFI unwinding via ELF PT_GNU_EH_FRAME.
+ */
+
+#include <linux/elf.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
+#include <linux/mm.h>
+#include <linux/mmap_lock.h>
+#include <linux/overflow.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
+#include <linux/uaccess.h>
+#include <linux/unwind_deferred_types.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user.h>
+
+#define USER_CFI_MAX_PHDRS	64U
+#define USER_CFI_PHDR_BATCH	8U
+#define USER_CFI_MAX_VMA_STEPS	8U
+
+/*
+ * Speculative RCU VMA field read validated by mmap_lock_speculate_retry()
+ * before any result is consumed; writers hold mmap_write_lock and update
+ * mm->mm_lock_seq around all VMA mutations.
+ */
+#define vma_spec_read(field)	data_race(READ_ONCE(field))
+
+/*
+ * Read the ELF header and up to USER_CFI_MAX_PHDRS program headers in batches
+ * of USER_CFI_PHDR_BATCH, stopping once both the executable PT_LOAD covering
+ * (@vma_start, @vma_off) and PT_GNU_EH_FRAME are found. Computing the load
+ * bias from the executable PT_LOAD handles linkers such as ld.lld (and 64 KiB
+ * MAXPAGESIZE ELFs) where both the RO and RX PT_LOAD segments have
+ * vm_pgoff == 0. Must be called without holding mmap_lock.
+ */
+#define DEFINE_PARSE_USER_ELF_EH_HDR(bits)				\
+static noinline int							\
+parse_user_elf##bits##_eh_hdr(unsigned long elf_base,			\
+			      unsigned long vma_start,			\
+			      u64 vma_off,				\
+			      unsigned long *hdr_uaddr,			\
+			      size_t *hdr_size)				\
+{									\
+	struct elf##bits##_hdr ehdr;					\
+	struct elf##bits##_phdr phdrs[USER_CFI_PHDR_BATCH];		\
+	unsigned long phoff_uaddr;					\
+	u##bits load_bias = 0, eh_vaddr = 0, eh_memsz = 0;		\
+	u##bits off;							\
+	bool have_load = false, have_eh = false;			\
+	unsigned int i = 0;						\
+									\
+	if ((u64)(u##bits)vma_off != vma_off)				\
+		return -ENOENT;						\
+	off = vma_off;							\
+									\
+	if (copy_from_user(&ehdr, (const void __user *)elf_base,	\
+			   sizeof(ehdr)))				\
+		return -EFAULT;						\
+									\
+	if (memcmp(ehdr.e_ident, ELFMAG, SELFMAG) != 0 ||		\
+	    ehdr.e_ident[EI_CLASS] != ELFCLASS##bits ||			\
+	    ehdr.e_phentsize != sizeof(phdrs[0]) ||			\
+	    !ehdr.e_phnum || ehdr.e_phnum > USER_CFI_MAX_PHDRS)		\
+		return -EINVAL;						\
+									\
+	if (check_add_overflow(elf_base, (unsigned long)ehdr.e_phoff,	\
+			       &phoff_uaddr))				\
+		return -EINVAL;						\
+									\
+	while (i < ehdr.e_phnum && !(have_load && have_eh)) {		\
+		unsigned int batch = min_t(unsigned int,		\
+					   ehdr.e_phnum - i,		\
+					   USER_CFI_PHDR_BATCH);	\
+		unsigned long p_addr;					\
+		unsigned int j;						\
+									\
+		if (check_add_overflow(phoff_uaddr,			\
+				       (unsigned long)i * sizeof(phdrs[0]), \
+				       &p_addr))			\
+			return -EINVAL;					\
+									\
+		if (copy_from_user(phdrs, (const void __user *)p_addr,	\
+				   (size_t)batch * sizeof(phdrs[0])))	\
+			return -EFAULT;					\
+									\
+		for (j = 0; j < batch; j++) {				\
+			if (phdrs[j].p_type == PT_LOAD && !have_load &&	\
+			    (phdrs[j].p_flags & PF_X) &&		\
+			    phdrs[j].p_filesz) {			\
+				u##bits p_off_pg = ALIGN_DOWN(		\
+					phdrs[j].p_offset,		\
+					(u##bits)PAGE_SIZE);		\
+				u##bits p_va_pg = ALIGN_DOWN(		\
+					phdrs[j].p_vaddr,		\
+					(u##bits)PAGE_SIZE);		\
+				u##bits p_off_end, seg_va;		\
+									\
+				if (off >= p_off_pg &&			\
+				    !check_add_overflow(		\
+					phdrs[j].p_offset,		\
+					phdrs[j].p_filesz,		\
+					&p_off_end) &&			\
+				    off < p_off_end &&			\
+				    !check_add_overflow(		\
+					p_va_pg, off - p_off_pg,	\
+					&seg_va)) {			\
+					load_bias =			\
+						(u##bits)vma_start -	\
+						seg_va;			\
+					have_load = true;		\
+				}					\
+			} else if (phdrs[j].p_type == PT_GNU_EH_FRAME) { \
+				eh_vaddr = phdrs[j].p_vaddr;		\
+				eh_memsz = phdrs[j].p_memsz;		\
+				have_eh = true;				\
+			}						\
+			if (have_load && have_eh)			\
+				break;					\
+		}							\
+		i += batch;						\
+	}								\
+									\
+	if (!have_load || !have_eh || !eh_memsz)			\
+		return -ENOENT;						\
+									\
+	*hdr_uaddr = (u##bits)(load_bias + eh_vaddr);			\
+	*hdr_size = (size_t)eh_memsz;					\
+	return 0;							\
+}
+
+#ifdef CONFIG_64BIT
+DEFINE_PARSE_USER_ELF_EH_HDR(64)
+#else
+static inline int parse_user_elf64_eh_hdr(unsigned long elf_base,
+					  unsigned long vma_start,
+					  u64 vma_off,
+					  unsigned long *hdr_uaddr,
+					  size_t *hdr_size)
+{
+	return -EINVAL;
+}
+#endif
+DEFINE_PARSE_USER_ELF_EH_HDR(32)
+
+/**
+ * lookup_vma_elf_base() - Find the executable VMA and ELF base mapping for @ip
+ * @mm: Target task's memory descriptor.
+ * @ip: User instruction pointer to look up.
+ * @vma_start: Output start address of the executable VMA containing @ip.
+ * @vma_end: Output end address (exclusive) of the executable VMA containing @ip.
+ * @vma_off: Output byte file offset of @vma_start within its backing file.
+ * @elf_base: Output user virtual address of the vm_pgoff == 0 ELF header
+ *            mapping (walking up to %USER_CFI_MAX_VMA_STEPS preceding same-file
+ *            VMAs for -z separate-code binaries, or @vma_start for [vdso]).
+ *
+ * Performs a single maple-tree walk using vma_spec_read(). Anonymous
+ * PROT_NONE VMAs between the ELF header mapping and @ip's VMA are skipped:
+ * dynamic linkers such as Android's Bionic reserve the whole image with an
+ * anonymous PROT_NONE mapping before mapping each PT_LOAD over it, leaving
+ * such guard gaps between segments of 64 KiB MAXPAGESIZE binaries. Caller
+ * must hold mmap_read_lock(@mm) or an RCU read lock validated via
+ * mmap_lock_speculate_try_begin() / mmap_lock_speculate_retry().
+ *
+ * Return: true if both the executable VMA and its ELF base mapping were found,
+ * or false otherwise (note: @vma_start and @vma_end may still be populated for
+ * anonymous RX JIT mappings so callers can negatively cache the VMA).
+ */
+static bool lookup_vma_elf_base(struct mm_struct *mm, unsigned long ip,
+				unsigned long *vma_start,
+				unsigned long *vma_end,
+				u64 *vma_off,
+				unsigned long *elf_base)
+{
+	VMA_ITERATOR(vmi, mm, ip);
+	struct vm_area_struct *vma, *prev;
+	const struct vm_operations_struct *ops;
+	struct file *target_file;
+	unsigned long start, end, pgoff, base = 0;
+	vm_flags_t flags;
+	unsigned int steps = 0;
+	bool found = false;
+
+	vma = mas_walk(&vmi.mas);
+	if (!vma)
+		return false;
+
+	flags = vma_spec_read(vma->vm_flags);
+	if (!(flags & VM_EXEC))
+		return false;
+
+	start = vma_spec_read(vma->vm_start);
+	end = vma_spec_read(vma->vm_end);
+	if (ip < start || ip >= end)
+		return false;
+
+	*vma_start = start;
+	*vma_end = end;
+
+	ops = vma_spec_read(vma->vm_ops);
+	if (!ops)
+		return false;
+
+	target_file = vma_spec_read(vma->vm_file);
+	pgoff = vma_spec_read(vma->vm_pgoff);
+	*vma_off = (u64)pgoff << PAGE_SHIFT;
+	if (!target_file) {
+		if (pgoff == 0) {
+			/* Special mappings such as [vdso] */
+			*elf_base = start;
+			return true;
+		}
+		return false;
+	}
+
+	if (pgoff == 0 && (flags & VM_READ)) {
+		base = start;
+		found = true;
+	}
+
+	while (steps++ < USER_CFI_MAX_VMA_STEPS &&
+	       (prev = vma_prev(&vmi)) != NULL) {
+		struct file *prev_file = vma_spec_read(prev->vm_file);
+		vm_flags_t prev_flags = vma_spec_read(prev->vm_flags);
+
+		/* Skip anonymous PROT_NONE reservation gaps (see above). */
+		if (!prev_file &&
+		    !(prev_flags & (VM_READ | VM_WRITE | VM_EXEC)))
+			continue;
+		if (!vma_spec_read(prev->vm_ops) || prev_file != target_file)
+			break;
+		if (vma_spec_read(prev->vm_pgoff) == 0 &&
+		    (prev_flags & VM_READ)) {
+			*elf_base = vma_spec_read(prev->vm_start);
+			return true;
+		}
+	}
+
+	if (found) {
+		*elf_base = base;
+		return true;
+	}
+
+	return false;
+}
+
+/**
+ * lookup_vma_elf_base_speculative() - Locklessly resolve VMA and ELF base
+ * @mm: Target task's memory descriptor.
+ * @ip: User instruction pointer to look up.
+ * @vma_start: Output start address of the executable VMA containing @ip.
+ * @vma_end: Output end address (exclusive) of the executable VMA containing @ip.
+ * @vma_off: Output byte file offset of @vma_start.
+ * @elf_base: Output user virtual address of the ELF header mapping.
+ * @found_base: Output flag indicating whether @elf_base was located.
+ * @out_seq: Output mm_lock_seq snapshot validated across the lookup.
+ *
+ * Wraps lookup_vma_elf_base() in an RCU read-side critical section guarded by
+ * mmap_lock_speculate_try_begin() / mmap_lock_speculate_retry(), avoiding
+ * mmap_read_lock() contention in the common uncontended case.
+ *
+ * Return: 0 if the speculative lookup was consistent, or -EAGAIN if a
+ * concurrent mmap writer modified @mm and the caller should take mmap_lock.
+ */
+static int lookup_vma_elf_base_speculative(struct mm_struct *mm,
+					   unsigned long ip,
+					   unsigned long *vma_start,
+					   unsigned long *vma_end,
+					   u64 *vma_off,
+					   unsigned long *elf_base,
+					   bool *found_base,
+					   unsigned int *out_seq)
+{
+	unsigned long start = 0, end = 0, base = 0;
+	u64 off = 0;
+	unsigned int seq;
+	bool found;
+
+	guard(rcu)();
+
+	if (!mmap_lock_speculate_try_begin(mm, &seq))
+		return -EAGAIN;
+
+	found = lookup_vma_elf_base(mm, ip, &start, &end, &off, &base);
+	if (mmap_lock_speculate_retry(mm, seq))
+		return -EAGAIN;
+
+	*vma_start = start;
+	*vma_end = end;
+	*vma_off = off;
+	*elf_base = base;
+	*found_base = found;
+	*out_seq = seq;
+	return 0;
+}
+
+/**
+ * cfi_cache_reset() - Invalidate and rebind a task's per-VMA CFI header cache
+ * @cache: Per-task CFI header cache table to clear.
+ * @mm: Memory descriptor the cleared cache is bound to (or NULL if invalid).
+ * @exec_id: Task self_exec_id to detect execve() address-space replacements.
+ * @seq: mm_lock_seq snapshot at which the cache epoch begins.
+ * @ws: User word size in bytes (4 or 8) matching @state->ws.
+ */
+static void cfi_cache_reset(struct unwind_user_cfi_table *cache,
+			    struct mm_struct *mm, u64 exec_id,
+			    unsigned int seq, u8 ws)
+{
+	memset(cache->entries, 0, sizeof(cache->entries));
+	cache->mm = mm;
+	cache->exec_id = exec_id;
+	cache->mm_seq = seq;
+	cache->next = 0;
+	cache->referenced = 0;
+	cache->ws = ws;
+}
+
+/**
+ * cfi_cache_victim() - Choose a cache slot to replace using second chance
+ * @cache: Per-task CFI header cache table.
+ *
+ * Advances the @cache->next clock hand, clearing and skipping slots whose
+ * @cache->referenced bit was set by a hit since the hand last passed, so hot
+ * mappings (the main binary, libc, [vdso]) survive tasks that unwind through
+ * more than %UNWIND_USER_CFI_CACHE_SIZE executable VMAs. Unused slots never
+ * have their bit set, so while the cache fills slots are used in order and
+ * the lookup loop in find_user_eh_frame_hdr() may stop at the first unused
+ * slot. Terminates within %UNWIND_USER_CFI_CACHE_SIZE + 1 steps.
+ *
+ * Return: Index of the slot to overwrite.
+ */
+static unsigned int cfi_cache_victim(struct unwind_user_cfi_table *cache)
+{
+	BUILD_BUG_ON(UNWIND_USER_CFI_CACHE_SIZE >
+		     BITS_PER_TYPE(cache->referenced));
+
+	for (;;) {
+		unsigned int slot = cache->next++ % UNWIND_USER_CFI_CACHE_SIZE;
+
+		if (!(cache->referenced & BIT(slot)))
+			return slot;
+		cache->referenced &= ~BIT(slot);
+	}
+}
+
+/**
+ * find_user_eh_frame_hdr() - Resolve and cache the .eh_frame_hdr table for @ip
+ * @state: Current user-space unwind state (provides word size @state->ws).
+ * @ip: User instruction pointer whose containing ELF mapping is queried.
+ * @out_hdr: Output validated &struct dwarf_cfi_user_hdr search descriptor.
+ * @out_vma_start: Output start address of the executable VMA containing @ip.
+ * @out_vma_end: Output end address (exclusive) of the executable VMA.
+ *
+ * Checks the per-task mm_lock_seq-validated CFI cache first (supporting both
+ * positive ELF hits and negative hits for anonymous RX JIT VMAs), falls back
+ * to lockless speculative RCU VMA lookup, and takes mmap_read_lock_killable()
+ * only under concurrent mmap writers. Parses ELF program headers and the
+ * .eh_frame_hdr prefix outside mmap_lock because user reads may fault.
+ *
+ * The cache is validated as a whole against mm->mm_lock_seq, so any VMA
+ * change in the address space (including unrelated brk(), anonymous
+ * mmap()/munmap() or mprotect()) empties it. This is a deliberate trade-off:
+ * it needs no extra state in &struct mm_struct and no per-entry revalidation
+ * (a cached range could otherwise be silently remapped to another file at
+ * the same address), at the cost of re-parsing the ELF and .eh_frame_hdr
+ * headers of the mappings a task unwinds through after such changes.
+ *
+ * Return: 0 on success, -ENOENT if @ip has no valid PT_GNU_EH_FRAME, -EINTR
+ * if killed while waiting for mmap_lock, -EFAULT on fault, or -EINVAL.
+ */
+static int find_user_eh_frame_hdr(struct unwind_user_state *state,
+				  unsigned long ip,
+				  struct dwarf_cfi_user_hdr *out_hdr,
+				  unsigned long *out_vma_start,
+				  unsigned long *out_vma_end)
+{
+	struct mm_struct *mm = current->mm;
+	struct unwind_user_cfi_table *cache =
+		current->unwind_info.cache ?
+		&current->unwind_info.cache->cfi_cache : NULL;
+	u64 exec_id = current->self_exec_id, vma_off = 0;
+	unsigned long vma_start = 0, vma_end = 0, elf_base = 0;
+	unsigned long hdr_uaddr = 0;
+	size_t hdr_size = 0;
+	struct dwarf_cfi_user_hdr parsed_hdr = {};
+	unsigned int i, seq = 0;
+	bool found_base = false, seq_valid;
+	int err;
+
+	if (!mm)
+		return -EINVAL;
+
+	seq_valid = mmap_lock_speculate_try_begin(mm, &seq);
+	if (cache) {
+		if (!seq_valid) {
+			cfi_cache_reset(cache, /*mm=*/NULL, 0, 0, 0);
+		} else if (cache->mm != mm || cache->exec_id != exec_id ||
+			   cache->mm_seq != seq || cache->ws != state->ws) {
+			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
+		} else {
+			for (i = 0; i < ARRAY_SIZE(cache->entries); i++) {
+				const struct unwind_user_cfi_cache *c =
+					&cache->entries[i];
+
+				if (!c->vma_end)
+					break;
+				if (ip >= c->vma_start && ip < c->vma_end) {
+					cache->referenced |= BIT(i);
+					if (!c->hdr.hdr_uaddr)
+						return -ENOENT;
+					*out_hdr = c->hdr;
+					*out_vma_start = c->vma_start;
+					*out_vma_end = c->vma_end;
+					return 0;
+				}
+			}
+		}
+	}
+
+	err = lookup_vma_elf_base_speculative(mm, ip, &vma_start, &vma_end,
+					      &vma_off, &elf_base, &found_base,
+					      &seq);
+	if (err) {
+		if (mmap_read_lock_killable(mm))
+			return -EINTR;
+
+		seq_valid = mmap_lock_speculate_try_begin(mm, &seq);
+		found_base = lookup_vma_elf_base(mm, ip, &vma_start, &vma_end,
+						 &vma_off, &elf_base);
+		mmap_read_unlock(mm);
+	} else {
+		seq_valid = true;
+	}
+
+	if (!vma_end)
+		return -ENOENT;
+
+	if (!found_base) {
+		err = -ENOENT;
+		goto update_cache;
+	}
+
+	if (IS_ENABLED(CONFIG_64BIT) && state->ws == 8)
+		err = parse_user_elf64_eh_hdr(elf_base, vma_start, vma_off,
+					      &hdr_uaddr, &hdr_size);
+	else if (state->ws == 4)
+		err = parse_user_elf32_eh_hdr(elf_base, vma_start, vma_off,
+					      &hdr_uaddr, &hdr_size);
+	else
+		return -EINVAL;
+
+	if (!err)
+		err = dwarf_cfi_parse_user_eh_frame_hdr(hdr_uaddr, hdr_size,
+							state->ws, &parsed_hdr);
+	if (err == -EFAULT)
+		return err;
+
+update_cache:
+	if (cache && seq_valid && !mmap_lock_speculate_retry(mm, seq)) {
+		unsigned int slot;
+
+		if (cache->mm != mm || cache->exec_id != exec_id ||
+		    cache->mm_seq != seq || cache->ws != state->ws)
+			cfi_cache_reset(cache, mm, exec_id, seq, state->ws);
+
+		slot = cfi_cache_victim(cache);
+		cache->entries[slot] = (struct unwind_user_cfi_cache){
+			.vma_start	= vma_start,
+			.vma_end	= vma_end,
+			.hdr		= err ? (struct dwarf_cfi_user_hdr){} : parsed_hdr,
+		};
+	}
+
+	if (err)
+		return err;
+
+	*out_hdr = parsed_hdr;
+	*out_vma_start = vma_start;
+	*out_vma_end = vma_end;
+	return 0;
+}
+
+/**
+ * cfi_to_user_cfa_rule() - Translate a DWARF CFI CFA mode to unwind_user enum
+ * @cfa_rule: Value from &enum dwarf_cfi_cfa_rule.
+ *
+ * Return: Matching &enum unwind_user_cfa_rule value, or
+ * %UNWIND_USER_CFA_UNDEFINED for unknown modes.
+ */
+static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
+{
+	switch (cfa_rule) {
+	case DWARF_CFI_CFA_SP:
+		return UNWIND_USER_CFA_SP;
+	case DWARF_CFI_CFA_FP:
+		return UNWIND_USER_CFA_FP;
+	case DWARF_CFI_CFA_FP_INDIRECT:
+		return UNWIND_USER_CFA_FP_INDIRECT;
+	case DWARF_CFI_CFA_SP_INDIRECT:
+		return UNWIND_USER_CFA_SP_INDIRECT;
+	default:
+		return UNWIND_USER_CFA_UNDEFINED;
+	}
+}
+
+/**
+ * cfi_to_user_reg_rule() - Translate a DWARF CFI register rule to unwind_user
+ * @reg_rule: Value from &enum dwarf_cfi_rule.
+ *
+ * Return: Matching &enum unwind_user_reg_rule value, or
+ * %UNWIND_USER_REG_UNDEFINED for unknown rules.
+ */
+static enum unwind_user_reg_rule cfi_to_user_reg_rule(u8 reg_rule)
+{
+	switch (reg_rule) {
+	case DWARF_CFI_RULE_SAME:
+		return UNWIND_USER_REG_SAME;
+	case DWARF_CFI_RULE_OFFSET:
+		return UNWIND_USER_REG_OFFSET;
+	case DWARF_CFI_RULE_FP_OFFSET:
+		return UNWIND_USER_REG_FP_OFFSET;
+	case DWARF_CFI_RULE_SP_OFFSET:
+		return UNWIND_USER_REG_SP_OFFSET;
+	case DWARF_CFI_RULE_VAL_OFFSET:
+		return UNWIND_USER_REG_VAL_OFFSET;
+	default:
+		return UNWIND_USER_REG_UNDEFINED;
+	}
+}
+
+/**
+ * unwind_user_next_cfi() - Compute the Minimal DWARF CFI frame rule for @state
+ * @state: Current user-space unwind state (may set @state->done on bottom).
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ * @out_signal: Set to true if the evaluated FDE represents a signal frame.
+ *
+ * Looks up the user binary's parsed PT_GNU_EH_FRAME search table, evaluates
+ * the Minimal DWARF CFI bytecode at @state->ip (or @state->ip - 1 for normal
+ * call return addresses, preferring a signal trampoline FDE starting exactly
+ * at @state->ip, including one in a different VMA when @state->ip starts a
+ * page), and translates the resulting
+ * &struct dwarf_cfi_row into a &struct unwind_user_frame.
+ *
+ * Return: 0 on success, -ENOENT if no FDE covers @state->ip or if
+ * DW_CFA_undefined marks the bottom of the stack (setting @state->done), or a
+ * negative errno (-EINVAL, -EFAULT, -EOVERFLOW, -EINTR) on failure.
+ */
+int unwind_user_next_cfi(struct unwind_user_state *state,
+			 struct unwind_user_frame *out_frame, bool *out_signal)
+{
+	struct dwarf_cfi_arch arch;
+	struct dwarf_cfi_user_hdr hdr;
+	struct dwarf_cfi_row row;
+	unsigned long lookup_ip, signal_pc, vma_start = 0, vma_end = 0;
+	int err;
+
+	if (!unwind_user_cfi_arch(state->ws, &arch))
+		return -EINVAL;
+
+	lookup_ip = (state->topmost || state->signal || !state->ip) ?
+		    state->ip : state->ip - 1;
+	signal_pc = (lookup_ip != state->ip &&
+		     state->nr_signals < UNWIND_USER_MAX_SIGNALS) ?
+		    state->ip : 0;
+
+	if (signal_pc && ((lookup_ip ^ state->ip) & PAGE_MASK)) {
+		/*
+		 * state->ip starts a page, so state->ip - 1 may lie in an
+		 * unmapped gap or in a different (preceding) VMA whose table
+		 * cannot contain a signal trampoline FDE starting at
+		 * state->ip. Mirror the preference in
+		 * dwarf_cfi_unwind_user_table(): first look up state->ip in its
+		 * own VMA and accept the row only if it is an 'S' signal frame,
+		 * otherwise fall back to the FDE covering state->ip - 1.
+		 */
+		err = find_user_eh_frame_hdr(state, state->ip, &hdr,
+					     &vma_start, &vma_end);
+		if (!err) {
+			err = dwarf_cfi_unwind_user_table(&hdr, state->ip,
+							  /*signal_pc=*/0,
+							  &arch, &row);
+			if (!err && row.signal)
+				goto have_row;
+		}
+		if (err == -EINTR)
+			return err;
+	}
+
+	err = find_user_eh_frame_hdr(state, lookup_ip, &hdr,
+				     &vma_start, &vma_end);
+	if (!err) {
+		err = dwarf_cfi_unwind_user_table(&hdr, lookup_ip, signal_pc,
+						  &arch, &row);
+		if (err == -ENOENT && (state->topmost || state->signal) &&
+		    state->ip >= vma_start && state->ip < vma_end &&
+		    !unwind_user_cfi_plt_frame(state, vma_start, vma_end,
+					       out_frame)) {
+			*out_signal = false;
+			return 0;
+		}
+	}
+	if (err)
+		return err;
+
+have_row:
+	/* Explicit DW_CFA_undefined on RA marks bottom of stack (_start/clone) */
+	if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED) {
+		state->done = true;
+		return -ENOENT;
+	}
+
+	/*
+	 * Generic user unwinding tracks SP, FP, and default RA rather than
+	 * arbitrary GPRs. Reject unsupported CFA/SP/RA rules so callers may
+	 * fall back to FP, while degrading FP REGISTER rules to UNDEFINED
+	 * (fp = 0) to avoid truncating an otherwise valid walk.
+	 */
+	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
+	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
+	    row.sp_rule == DWARF_CFI_RULE_REGISTER ||
+	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
+	    row.ra_rule == DWARF_CFI_RULE_REGISTER ||
+	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
+		return -EINVAL;
+
+	*out_frame = (struct unwind_user_frame){
+		.cfa_off	= row.cfa_off,
+		.cfa_deref_off	= row.cfa_deref_off,
+		.sp_off		= row.sp_off,
+		.fp_off		= row.fp_off,
+		.ra_off		= row.ra_off,
+		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
+		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
+		.ra_rule	= cfi_to_user_reg_rule(row.ra_rule),
+		.ra_signed	= row.ra_signed,
+	};
+	*out_signal = row.signal;
+	return 0;
+}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

