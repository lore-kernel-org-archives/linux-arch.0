Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399185;
	b=MnyM8wXYlKes3lq+2CQwpkP2cZP6HpEAP1knnuSnEPiBn3vUs7iIlfNJ1QDmPW2+F08s
	 zY6srKTGTNrI0FdA2BAvwlkhAQjX/nLZ50nlW2V+Qah9cSO7n2Hv8vTiLsnKNy6J2SnhA
	 qw/KgXR0cnlgm9XL/8pXnRYv4rMhc58D2iPayd8VClPZsNYrDaTSD78XoiYkEeSppQwOG
	 H0jR/ibAm7UEfcrkYQwPwyQOvxdkgW91hzfdC2NTvjyP9wK0g434SSq+ZfH7BnUIOGf2+
	 hAoiUOHncSHsYvNcWU/sXy0dV6AXIl732saEfPrt4/6Q8h/Z/jTGEhh/xpqig08bXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/A4oLLB5nKAj4lh5gFLZiM5+0CS6mcJ3q9Z9Oy+ykX8=;
	b=sd8cg/3GLoucaRNXjN9VBVd18ZD6m6FE0uNWAPLypMA5iD/z0hzkdBhRPqMo4cQGbQYx
	 8Th3CkSH++0aJRUmjZz2rv4fOJLEcvjt93Gl5KTCRo9CgRqbU8R48JKJCTiSDu3oHm04t
	 Z6y5aWz2HfRXvMUfbt/S0BqfemqsA7Y4y6vbm7sxUv1MQ6VSDTr/fpNV2d9LXjmntrBBV
	 BvDr/HEjpwLHvZzb1W/zYxcWn0VpCEkYvILOfaUj8ZeEewCDmDh2lPpS7goQM+JfIDzeS
	 5fVuCweyJI80jdpCRD3aXmrX7Q2OdVKVYiL+s8sx8Sh10RNNnay63IyAe/P90AF63hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rn9+qTv4;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0291606A332
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0291606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rn9+qTv4
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58032f0f20fso1789213b6e.3
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399184; x=1798003984; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/A4oLLB5nKAj4lh5gFLZiM5+0CS6mcJ3q9Z9Oy+ykX8=;
        b=Rn9+qTv4J2jbT3qphC9eEswUhnWiTRq037HrjrfKvUuNn0GtoKwscVMzxJ7kv1GPdC
         b4w6MI0Pa7jKj4zHIY3zNMXd9xMNyXy2my8dlHjc8mfonHO3dADMdmWr+6Vl1tEnNWS0
         fiAg1fKus0J7iC8I+rldpg+7A3YC9ThRM3afwCbRF3HbZY12UJzZlde0DaD1RUNMm3Oj
         yXnJjFhOQNz9DN+EpCbY4Sd5GanJCTf72YMkFTkOgjePsoVwJC36CsZnyW7OtKF7yHhY
         0kP5WyPuQYFYEWGBt9xVbIpEoU5XH//mOUmPoHlkvJHTwGofG8fH/Z+o6CBWuQ5Gk05f
         aTSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399184; x=1798003984;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/A4oLLB5nKAj4lh5gFLZiM5+0CS6mcJ3q9Z9Oy+ykX8=;
        b=BpwCHZeNIMUMOzKjR7qdrNkWJBd0C5hRUoMHIhbBm6Zf+QFf6Q3ztgNG/PnQLHHkEk
         OGEsBnzkqY12bJF8DIWuBNFbc2gLDr0d5yzIXvikD3xvra7KfkZxnJ9/fRkyO261oo3R
         Xd5h0jLwsxxl2LZnrROuvxTdkkX8WATRjmsrfAgdsXZukXFL/l73R90YYt2Zw8ghwCLz
         O/H3IVfLhtXB05dYg9Fsn9fWJ9w2a5LfXoySE9+uRQIz/c5mDdWLW7usYPgk8vwRkNdM
         T/cgh+cW5HWrKhr97yk3RJH4E4y9x5F+hWliUy17nvfnh+CVeqbgqRvdK3Pe+Ho78M1V
         5jIg==
X-Forwarded-Encrypted: i=1; AL+hErEKAsNe5ykkSeCCh/KWl3A3QRC6ycDII2kzIUq+mvhefdqGZa8PedByvuGcHPZ597xFx+YwFdHeCxyQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZPiVaB+Jb2IS+cIjPfFSJhuCtjVKHiyBPBbNx++ioCGyaB2L
	q3ckh8uezYASt/Ob1/PmnEpscmr67z10FSlQPS5NCTXIs8kAyv6k/aIvaNvXaG5FIHouu38Glml
	RSUbFn1tUFQ==
X-Received: from oiaj6-n2.prod.google.com ([2002:a05:6808:8186:20b0:580:3917:5585])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:57f:da60:f118
 with SMTP id 5614622812f47-581f1e19033mr1902315b6e.10.1797399183571; Tue, 15
 Dec 2026 21:33:03 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:24 -0800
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
Message-ID: <20261216053228.145757-13-irogers@google.com>
Subject: [RFC PATCH v5 12/16] s390: unwind_user: Add lazy FPU save, Spectre v1
 guard, and PLT fallback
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

Refine the s390 Minimal DWARF CFI user unwinder in three ways:

1. Defer saving user FPU registers lazily:
   Most user callchains never evaluate an FPR DW_CFA_register rule.
   Track whether state->fprs was populated via a new fprs_valid flag in
   ARCH_UNWIND_USER_REGS: unwind_user_init_regs() only copies GPRs and
   clears fprs_valid, while unwind_user_get_reg() calls
   save_user_fpu_regs() on demand if a DWARF FPR (16..31) is actually
   requested for the topmost frame.  unwind_user_sigreturn() continues
   copying _sigregs.fpregs.fprs from the signal frame and sets
   fprs_valid = true so signal-interrupted frames read the saved signal
   context rather than the signal handler's live FPU state.

2. Harden unwind_user_get_reg() GPR indexing against Spectre v1:
   The DWARF register number passed to unwind_user_get_reg() originates
   from untrusted user .eh_frame bytecode (u8, 0..255). Clamp @regnum
   with array_index_nospec(regnum, ARRAY_SIZE(state->gprs)) before
   indexing state->gprs[] so speculative execution past the bounds check
   cannot read past the end of state->gprs[] (the FPR path already masks
   bits 0..3 into 0..15).

3. Add unwind_user_cfi_plt_frame() in arch/s390/kernel/stacktrace.c:
   Match canonical 64-bit s390x .plt (larl/lg/br/basr/lgf/jg) and .plt0
   (stg/larl/mvc/lg/br) stubs lacking linker-synthesized .eh_frame FDEs
   (such as those emitted by ld.lld).  Neither modifies r15 (SP),
   r11 (FP), or r14 (RA), so returning CFA = SP with SAME rules for SP,
   FP, and RA recovers the caller cleanly from topmost or
   signal-interrupted PLT frames.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/include/asm/unwind_user.h       | 41 +++++++---
 arch/s390/include/asm/unwind_user_types.h | 10 ++-
 arch/s390/kernel/signal.c                 |  4 +-
 arch/s390/kernel/stacktrace.c             | 98 +++++++++++++++++++++++
 4 files changed, 137 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
index f172b988396f..8fba18d50016 100644
--- a/arch/s390/include/asm/unwind_user.h
+++ b/arch/s390/include/asm/unwind_user.h
@@ -7,8 +7,8 @@
 #include <linux/array_size.h>
 #include <linux/build_bug.h>
 #include <linux/errno.h>
+#include <linux/nospec.h>
 #include <linux/sched.h>
-#include <linux/sched/task_stack.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/unwind_dwarf_cfi.h>
@@ -41,19 +41,15 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
  *
  * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
  * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
- * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
- * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
- * functions.
+ * CFI may define the CFA relative to r11.  FPRs are saved lazily in
+ * unwind_user_get_reg() only when a leaf function actually references an FPR
+ * via DW_CFA_register.
  */
 static inline void unwind_user_init_regs(struct unwind_user_state *state,
 					 struct pt_regs *regs)
 {
-	int i;
-
 	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
-	save_user_fpu_regs();
-	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
-		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->fprs_valid = false;
 	state->sp_valid = true;
 	state->ra_valid = true;
 	state->regs_valid = true;
@@ -94,14 +90,21 @@ static inline bool unwind_user_cfi_arch(unsigned int ws,
  * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
  *
  * Resolves register rules in the topmost frame and in a frame interrupted by
- * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions; for the
+ * topmost frame, user FPU state is flushed lazily on first FPR lookup.
  *
  * Return: 0 on success, or -EINVAL for an unsupported register number.
  */
 static inline int unwind_user_get_reg(struct unwind_user_state *state,
 				      unsigned long *val, unsigned int regnum)
 {
-	if (regnum <= 15) {
+	if (regnum < ARRAY_SIZE(state->gprs)) {
+		/*
+		 * @regnum originates from untrusted user .eh_frame bytecode;
+		 * clamp it before indexing @state->gprs to prevent Spectre v1
+		 * speculative out-of-bounds reads.
+		 */
+		regnum = array_index_nospec(regnum, ARRAY_SIZE(state->gprs));
 		*val = state->gprs[regnum];
 		return 0;
 	}
@@ -111,12 +114,19 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 		/*
 		 * Convert the DWARF FPR number (16..31) to the FPR number
 		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 * The explicit bitmasks keep @fpr unconditionally in 0..15
+		 * even under speculation.
 		 */
 		fpr  = (regnum & 3) << 1;
 		fpr |= (regnum & 4) >> 2;
 		fpr |= (regnum & 8);
 
-		*val = state->fprs[fpr];
+		if (state->fprs_valid) {
+			*val = state->fprs[fpr];
+		} else {
+			save_user_fpu_regs();
+			*val = current->thread.ufpu.vxrs[fpr].high;
+		}
 		return 0;
 	}
 	return -EINVAL;
@@ -127,6 +137,13 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
 bool unwind_user_sigreturn(struct unwind_user_state *state);
 #define unwind_user_sigreturn unwind_user_sigreturn
 
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
 #endif /* CONFIG_UNWIND_USER */
 
 #endif /* _ASM_S390_UNWIND_USER_H */
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
index f9bbc5446142..7238624e58c4 100644
--- a/arch/s390/include/asm/unwind_user_types.h
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -2,13 +2,18 @@
 #ifndef _ASM_S390_UNWIND_USER_TYPES_H
 #define _ASM_S390_UNWIND_USER_TYPES_H
 
+#include <linux/types.h>
+
 /*
  * Register state of the interrupted context: All GPRs and FPRs, to resolve
  * register rules, such as CFA in r1 with stack clash protection, or call-saved
  * GPRs saved in other GPRs or in FPRs in leaf functions.
  *
  * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
- * are in hardware order, i.e. not in DWARF register order.
+ * are in hardware order, i.e. not in DWARF register order.  @fprs_valid is
+ * false for the topmost frame so user FPU state is only saved lazily if an
+ * FPR register rule is actually evaluated, and true after signal-frame
+ * recovery where @fprs was copied from user _sigregs.
  */
 #define ARCH_UNWIND_USER_REGS				\
 	union {						\
@@ -21,6 +26,7 @@
 			unsigned long sp;		\
 		};					\
 	};						\
-	unsigned long fprs[16];
+	unsigned long fprs[16];				\
+	bool fprs_valid;
 
 #endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index f01dac397239..59efcfb35b46 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -497,7 +497,7 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 bool unwind_user_sigreturn(struct unwind_user_state *state)
 {
 	const _sigregs __user *sr;
-	struct unwind_user_regs regs;
+	struct unwind_user_regs regs = {};
 	unsigned long ip;
 	unsigned short insn;
 	size_t frame_end;
@@ -531,11 +531,11 @@ bool unwind_user_sigreturn(struct unwind_user_state *state)
 
 	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
 	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
-	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
 	if (get_user(ip, &sr->regs.psw.addr) ||
 	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
 	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
 		goto bad_sigframe;
+	regs.fprs_valid = true;
 
 	if (!ip || (ip & 1) || (regs.sp & 7))
 		goto bad_sigframe;
diff --git a/arch/s390/kernel/stacktrace.c b/arch/s390/kernel/stacktrace.c
index 191f8a93371e..8ccc61905a96 100644
--- a/arch/s390/kernel/stacktrace.c
+++ b/arch/s390/kernel/stacktrace.c
@@ -7,7 +7,9 @@
 
 #include <linux/perf_event.h>
 #include <linux/stacktrace.h>
+#include <linux/string.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/asm-offsets.h>
 #include <asm/stacktrace.h>
 #include <asm/unwind.h>
@@ -146,3 +148,99 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 {
 	arch_stack_walk_user_common(consume_entry, cookie, NULL, regs, false);
 }
+
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+/**
+ * unwind_user_cfi_plt_frame() - Match s390x PLT stubs lacking CFI FDEs
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Recognizes canonical 64-bit s390x .plt and .plt0 stubs emitted without
+ * .eh_frame FDEs by linkers such as ld.lld. Neither modifies r15 (SP),
+ * r11 (FP), or r14 (RA).
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	static const u8 s390_plt_body[18] = {
+		0xe3, 0x10, 0x10, 0x00, 0x00, 0x04,	/* lg   %r1, 0(%r1) */
+		0x07, 0xf1,				/* br   %r1 */
+		0x0d, 0x10,				/* basr %r1, 0 */
+		0xe3, 0x10, 0x10, 0x0c, 0x00, 0x14,	/* lgf  %r1, 12(%r1) */
+		0xc0, 0xf4,				/* jg   .plt0 */
+	};
+	static const u8 s390_plt0_head[8] = {
+		0xe3, 0x10, 0xf0, 0x38, 0x00, 0x24,	/* stg  %r1, 56(%r15) */
+		0xc0, 0x10,				/* larl %r1, GOT */
+	};
+	static const u8 s390_plt0_tail[14] = {
+		0xd2, 0x07, 0xf0, 0x30, 0x10, 0x08,	/* mvc  48(8,%r15), 8(%r1) */
+		0xe3, 0x10, 0x10, 0x10, 0x00, 0x04,	/* lg   %r1, 16(%r1) */
+		0x07, 0xf1,				/* br   %r1 */
+	};
+	unsigned long before, after;
+	unsigned int n, ip_off, k;
+	u8 buf[52];
+
+	if (!state->sp_valid || state->ws != 8 ||
+	    state->ip < vma_start || state->ip >= vma_end || (state->ip & 1))
+		return -ENOENT;
+
+	before = min_t(unsigned long, state->ip - vma_start, 24);
+	after = min_t(unsigned long, vma_end - state->ip, 28);
+	n = before + after;
+	ip_off = before;
+	if (after < 2 || n < 26)
+		return -ENOENT;
+
+	if (copy_from_user(buf, (const void __user *)(state->ip - before), n))
+		return -ENOENT;
+
+	/* .plt entry: larl %r1; lg %r1,0(%r1); br %r1; basr %r1,0; lgf %r1,12(%r1); jg */
+	for (k = 0; k + 28 <= n; k += 2) {
+		unsigned int off;
+
+		if (ip_off < k || ip_off > k + 22)
+			continue;
+		off = ip_off - k;
+		if (off != 0 && off != 6 && off != 12 &&
+		    off != 14 && off != 16 && off != 22)
+			continue;
+		if (buf[k] == 0xc0 && buf[k + 1] == 0x10 &&
+		    !memcmp(&buf[k + 6], s390_plt_body, sizeof(s390_plt_body)))
+			goto matched;
+	}
+
+	/* .plt0 resolver stub */
+	for (k = 0; k + 26 <= n; k += 2) {
+		unsigned int off;
+
+		if (ip_off < k || ip_off > k + 24)
+			continue;
+		off = ip_off - k;
+		if (off != 0 && off != 6 && off != 12 &&
+		    off != 18 && off != 24)
+			continue;
+		if (!memcmp(&buf[k], s390_plt0_head, sizeof(s390_plt0_head)) &&
+		    !memcmp(&buf[k + 12], s390_plt0_tail, sizeof(s390_plt0_tail)))
+			goto matched;
+	}
+
+	return -ENOENT;
+
+matched:
+	*out_frame = (struct unwind_user_frame){
+		.cfa_rule	= UNWIND_USER_CFA_SP,
+		.cfa_off	= 0,
+		.sp_rule	= UNWIND_USER_REG_SAME,
+		.ra_rule	= UNWIND_USER_REG_SAME,
+		.fp_rule	= UNWIND_USER_REG_SAME,
+	};
+	return 0;
+}
+#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

