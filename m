Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291431;
	b=vJZdIK8kGIJRqolLA3PwWmQWHxlGgQSRTpfSzo7/LhCz2h8LzyHGBvBr+ElAmnGmHv0J
	 Ds/YAdWVEzkndQjXCtaKE38w0xvbuuRTx4wFwPjA/gbH2esjR7kZ10pBjk/UjmD183Dp/
	 wQwGJAaYEqGbtYq+JwQYKNShKQhaI0ijwZNQ3dBHjDN3MTRf9rQQSfmgpGqBwk6UvzwIP
	 tT4hfUVUhKgoctVxZQL+1g81CWVFLwbXEVFBzRAInDq6Z9LImVyvKqGeslHqCa8oDOqZE
	 w9AMG/5e7tedIs44Vq4FgTFgUZT4fDSt3ukXDE7eTqHuf2O4WJikhPDbKaq2LnaWWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=07ex7hQuNmfWFkDhyj4LlEZPSMLxeOvWStSMDVG9VA8=;
	b=PY4PrKKuL7oz7MQeB97nv+zDPZcvJfLocgkRvwNJxnsswRROaS0LkHcWioaU53zs/gqS
	 bgBYkhp4fIt9VcNH6BnfaL8021BGSx9aVy1GbJkj8duo6R1aUzlImB4qdCQanC78ZoEE7
	 eUORdr/FSDRwgEaM4b8cppmH7jA3gknVVzXUw9U1X4UJuvtvOKdN8bKJqciGYTGgYpY6F
	 7EINFZawmC8O+exQk0+FKFzIhlaABO2OSp84ajNUs3XsYyECmpXXcixGNYquDJwKw5r+K
	 9PIhAOafYuQQMiMFa+2UifGdUYkyIsDYTfX/2VeCJz/cCoud2Do3Js8R3OO0qCmpyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ykaj95Dk;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A70606A6A9
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 23:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A70606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ykaj95Dk
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso262410eec.1
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 15:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291429; x=1797896229; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07ex7hQuNmfWFkDhyj4LlEZPSMLxeOvWStSMDVG9VA8=;
        b=Ykaj95DkyjJXzoFHdn5VEmZ5FV6M8vD/BGPPn38s6vMGHwx91jGkbnlIDUY+xT5o8m
         mpG60iPOBaesCwW8y3AJTJ2/POMbJfWb3SniDMnZjMRSd/MYXw5hDsKvBuwklXbaXmD4
         tLNuW2ziIVrOl96bEqiB/LPfvaR8TjujjuiL4RyO3pW8A7TzDAvBwKk73S0UKPoDQPhG
         soi5BWuu3IyUFgj1vLdtyw5QH+dtWUQvC6N91aksCVsAHMLh1Imia6ic9Qib6qavAnhr
         18BElmo0H/gJXvbxqovXm8biz3zHfWmoh605bNXowh9bsNnq9al6rIgDJbftcgnEC5Kn
         r48A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291429; x=1797896229;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07ex7hQuNmfWFkDhyj4LlEZPSMLxeOvWStSMDVG9VA8=;
        b=XUKGmR5r6JkJdP5SPrF7dvvpxpJZlIu4RP/aBdwe4PK/YRQDtQubWnT33fRuGw13f5
         +n0GhLkWCgAKKvstz2ToxtZwszFpb68OwjfWytJL3txclL0pxXNgPqtFomO1WpqbL+Z/
         S03DoJ5BddHuDlRGZWHy/5hAT/5KgRiWmTWmNz56ZkWZ+ZNMfTGMej4WMksGhd0Td6Kt
         6EsqCwV0cyRj/tsvlO64l5WnGtqz76i1RR5YoiaOoT5AILEKJL3POo9yTzfGfKwjg049
         3sDjJF8faY5AIdH1XFsK1mBUlABrmgARNv6muy2nLeF7kdioqQWjAreHzo6BsTdpFUII
         N08A==
X-Forwarded-Encrypted: i=1; AL+hErHfDBT4MrFyzrFtaFQGodIO+u1ArFZfUA3SX9Wz4L/UOow7AOBfOiACnVPtgvXbIhz2RBkZgss/qVNS@vger.kernel.org
X-Gm-Message-State: AB4q+uELq3ptfnbe3fmABL92sBLhhMjYxpwgLc/REqbSkO8kEOYxM9YC
	xHqu8fAAUWTCrMqkf2Isyt/ubgKswVe6WjCWmE4fH66T3CosukCP4O0HrVhqV9KvCgJ3fp5uT0+
	t5RJBS1O/UQ==
X-Received: from dybqm1.prod.google.com ([2002:a05:7301:6701:b0:387:5693:962f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4316:b0:386:c850:1f25
 with SMTP id 5a478bee46e88-38a40ae6bd1mr393703eec.21.1797291428899; Mon, 14
 Dec 2026 15:37:08 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:24 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-12-irogers@google.com>
Subject: [RFC PATCH v4 11/15] s390: unwind_user: Add lazy FPU save and PLT
 stub fallback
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

Refine the s390 Minimal DWARF CFI user unwinder in two ways:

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

2. Add unwind_user_cfi_plt_frame() in arch/s390/kernel/stacktrace.c:
   Match canonical 64-bit s390x .plt (larl/lg/br/basr/lgf/jg) and .plt0
   (stg/larl/mvc/lg/br) stubs lacking linker-synthesized .eh_frame FDEs
   (such as those emitted by ld.lld).  Neither modifies r15 (SP),
   r11 (FP), or r14 (RA), so returning CFA = SP with SAME rules for SP,
   FP, and RA recovers the caller cleanly from topmost or
   signal-interrupted PLT frames.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/include/asm/unwind_user.h       | 31 ++++---
 arch/s390/include/asm/unwind_user_types.h | 10 ++-
 arch/s390/kernel/signal.c                 |  4 +-
 arch/s390/kernel/stacktrace.c             | 98 +++++++++++++++++++++++
 4 files changed, 127 insertions(+), 16 deletions(-)

diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
index f172b988396f..e5ac56795767 100644
--- a/arch/s390/include/asm/unwind_user.h
+++ b/arch/s390/include/asm/unwind_user.h
@@ -4,11 +4,9 @@
 
 #ifdef CONFIG_UNWIND_USER
 
-#include <linux/array_size.h>
 #include <linux/build_bug.h>
 #include <linux/errno.h>
 #include <linux/sched.h>
-#include <linux/sched/task_stack.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/unwind_dwarf_cfi.h>
@@ -41,19 +39,15 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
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
@@ -94,7 +88,8 @@ static inline bool unwind_user_cfi_arch(unsigned int ws,
  * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
  *
  * Resolves register rules in the topmost frame and in a frame interrupted by
- * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions; for the
+ * topmost frame, user FPU state is flushed lazily on first FPR lookup.
  *
  * Return: 0 on success, or -EINVAL for an unsupported register number.
  */
@@ -116,7 +111,12 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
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
@@ -127,6 +127,13 @@ static inline int unwind_user_get_reg(struct unwind_user_state *state,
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
2.56.1.987.g2ec0ab4260-goog

