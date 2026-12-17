Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486451;
	b=mbFaqD87bmDpjmHZ91qj4gUJEmCemApk1wn9pCBuAYcIIVnDYu022Mht/hd9JMrFqHia
	 phNOj7RvbhURIdEqf1uD6WmWxam5oZi8WW+DSdoFj28TDpTZfHZw0agXvamYaRwoB+6pX
	 ppW2scKC0a/IydOaEeitDMCskon/TPg+v883SfkpqD1tpZ1J+Y4ck8zUQX4Pd/N0FVZ4T
	 MwLoEuBvniWddiaCi70kUXx3x4UX5ORaLTPUrgG+PBvQHD+YmM2Cp4n/Gw35l6P/1mBcV
	 ZiLJn6ny5ha/V+qAlio5z+AGXuvX4TxES3CqU6a7Uc+/R2bvY3gpV9OX6M6SB7zn8Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=;
	b=q2d7C3M9hY3L1pN1Bg4uT9WaqNHflgHcz2j28TOqXJBU5ORoebVQN/NmreYGAZsg3sqB
	 xFsZlWUpLOeO872urzWKTZTt+TFxREnwplIbwJwEygipyfLPQJY93Je2PIXcdn8SvAcUK
	 gkacFWCJf6axolSzFbToljn135J0crvhy5KlIyt0Lufdf54hUYluFjeJmHHNqf5wTebBG
	 +skNiUDX1Pdv0NpLuSA1jL0fhKV/QdNgt5hhX8KIqJ2xtSognh7T7xuKjaE12PBFcvN3Q
	 W85OYbT73N2n1FLa6MMkKuh7T1lANxpngCuoN9hEmD/YCtYl8wnQf2sdcSX4jGno5lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=irNZrWUh;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FBE606A337
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FBE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=irNZrWUh
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so443411eec.0
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 21:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486450; x=1798091250; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=;
        b=irNZrWUhg9LN/bCQ9O5K9u+XJNUBB0u94KOFOub5ZhR97qW7OUxwnfr5XZi6N+t+E+
         Wqkp5tVYM+43B2I18wweYvDU4EbUbUUeHQLJiTvkxrho2QiHic2xqQTdlZOaehup93A0
         uxr7o63tn2ERYthdiUhURS3a8H2PBNDZXLo7621kDsmVzcK1Hj2uLfsXQChNQMiNslTT
         R+kBRF83e4tH4wZDN6v4ttUdAAJ007B6hcjfMvNcgqScNLy3u7YsFAuA0kwymImJuPz8
         tKr2rT3p7rmGDVHj/e55VHTQPnprG1K9YrvlnAFUsdJo1Fy8jiY7TfXz/Y44adqsMwWe
         ZHyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486450; x=1798091250;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXRdiU4X/TA3xuR3uL7zWz1Az/tLNqkSFnYcBOZiej8=;
        b=OXkKE6Prc7erCm1zX6Kaq3933rTbvX+5QlPV2OC4XLthPXUspIGXZVLp9igjBNs1Ga
         0KsRVg05zGUKuxI3qJ9XXARevipbjzZUy/gOeJVs/gn6bIKkH5Vk8xZrXq4qOaWopSLx
         1Kd7hC1ZtybASYY8HheEo2tG7aB5rLrhYNvJQyYzjQps1Hc5Z5UwFr4B10UaE9ddr9VM
         jsmu7gh+Kx1hQmQcBhKKgtmkInlXztyIf86f3G8L1M+MIYpubCrsg82gbNvT+1MiFi8A
         MQ6Vz5mJEkGAE+m4MbVvJlDkVNUxlQseJhC2zBr3/7O8ybf1LrIgt77h4pDHynwMYU0H
         piaA==
X-Forwarded-Encrypted: i=1; AL+hErErtcK6OGCWcDu/Lb31G4GXkLNFpi2DuUghrNr8rUmmKHEVsaKwJFLHXL7ZCoe64jwGISleoIqq84l6@vger.kernel.org
X-Gm-Message-State: AB4q+uEuBYUElglPNdoMX8n/AP2vWe9Hcu+TvbWe9ZlxPYObikI4S5Hd
	6uogaUUXWnLb/w7mXItka8ASUM6dhTqOgRQJbrTSRSXJ+kHuaCgHvTge6ZDRIx7ok2CGNJZWj7U
	n7Hu5B2zGDA==
X-Received: from dlgv30-n2.prod.google.com ([2002:a05:701a:cb9e:20b0:1ba:a4:a0bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:815d:10b0:1bb:f3a1:f542
 with SMTP id a92af1059eb24-1bc0a6fb7b7mr752048c88.14.1797486449121; Wed, 16
 Dec 2026 21:47:29 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:26 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-12-irogers@google.com>
Subject: [RFC PATCH v6 11/15] s390: unwind_user: Support Minimal DWARF CFI
 user unwinding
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

From: Jens Remus <jremus@linux.ibm.com>

Select HAVE_UNWIND_USER_CFI and provide the s390 hooks required by the
generic DWARF CFI based user space unwinder:

- unwind_user_word_size(): Always 8.  s390 has no 32-bit compat support.

- unwind_user_cfi_arch(): The ABI defines the CFA as caller's SP plus
  160 bytes (size of the caller-provided register save area).  Compilers
  emit no rule for SP (r15).  Use r15 as designated SP, r11 as preferred
  FP, r14 as designated RA, and an SP value offset of -160 from the CFA.

- ARCH_UNWIND_USER_REGS: Provide all GPRs and FPRs as register state of
  the interrupted context.  SP (r15), preferred FP (r11), and RA (r14)
  alias their GPR.  This allows to resolve register rules and a CFA based
  on any GPR, which GCC emits for stack clash protection, and register
  rules for FPRs, as GCC saves call-saved GPRs in FPRs in leaf functions.

- unwind_user_init_regs(): Copy the GPRs and FPRs of the interrupted
  context.  This also provides r15 as SP, r11 as FP, and r14 as RA.  The
  FPRs are the high half of the corresponding vector registers, which
  requires saving the user FPU state.  HAVE_UNWIND_USER_FP is not
  selected, but CFI may define the CFA relative to r11 as preferred FP.

- unwind_user_get_reg(): Resolve DW_CFA_register rules from the register
  state.  Support GPRs (DWARF registers 0..15) and FPRs (16..31).  DWARF
  FPR numbers are not in hardware order, so convert them.

Implement unwind_user_sigreturn() to unwind signal frames.  A signal
frame is recognized by the IP pointing at "svc __NR_sigreturn" or
"svc __NR_rt_sigreturn" and not by a vDSO symbol address.  That also
covers SA_RESTORER stubs in user space.  The interrupted PSW address
as IP and the GPRs, including r15 as SP, r11 as preferred FP, and r14
as RA, as well as the FPRs are taken from the _sigregs in the signal
frame.  The IP and SP alignment is validated, as is the saved IP.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: validate sigframe user range against overflow before offset
 arithmetic, set state->done when sigframe recovery fails, and omit the
 on_sig_stack() monotonic SP check so SS_AUTODISARM altstacks are not
 falsely rejected (generic unwind_user_next() already bounds signal
 frames via UNWIND_USER_MAX_SIGNALS)]

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/Kconfig                         |   1 +
 arch/s390/include/asm/unwind_user.h       | 132 ++++++++++++++++++++++
 arch/s390/include/asm/unwind_user_types.h |  26 +++++
 arch/s390/kernel/signal.c                 |  89 +++++++++++++++
 4 files changed, 248 insertions(+)
 create mode 100644 arch/s390/include/asm/unwind_user.h
 create mode 100644 arch/s390/include/asm/unwind_user_types.h

diff --git a/arch/s390/Kconfig b/arch/s390/Kconfig
index 7138d923d86f..e5c4ca498be2 100644
--- a/arch/s390/Kconfig
+++ b/arch/s390/Kconfig
@@ -257,6 +257,7 @@ config S390
 	select HAVE_SOFTIRQ_ON_OWN_STACK
 	select HAVE_STACKPROTECTOR if CC_HAS_STACKPROTECTOR_GLOBAL
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI
 	select HAVE_VIRT_CPU_ACCOUNTING
 	select HAVE_VIRT_CPU_ACCOUNTING_IDLE
 	select HOTPLUG_SMT
diff --git a/arch/s390/include/asm/unwind_user.h b/arch/s390/include/asm/unwind_user.h
new file mode 100644
index 000000000000..f172b988396f
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user.h
@@ -0,0 +1,132 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_H
+#define _ASM_S390_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/array_size.h>
+#include <linux/build_bug.h>
+#include <linux/errno.h>
+#include <linux/sched.h>
+#include <linux/sched/task_stack.h>
+#include <linux/stddef.h>
+#include <linux/string.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/fpu.h>
+#include <asm/ptrace.h>
+
+static_assert(offsetof(struct unwind_user_regs, fp) ==
+	      offsetof(struct unwind_user_regs, gprs[11]));
+static_assert(offsetof(struct unwind_user_regs, ra) ==
+	      offsetof(struct unwind_user_regs, gprs[14]));
+static_assert(offsetof(struct unwind_user_regs, sp) ==
+	      offsetof(struct unwind_user_regs, gprs[15]));
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on s390
+ * @regs: User-mode register state.
+ *
+ * Return: Always 8. 32-bit compat is no longer supported on s390.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	return 8;
+}
+
+/**
+ * unwind_user_init_regs() - Populate the register state from @regs
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state.
+ *
+ * Copy all GPRs, which includes the SP (r15), the preferred frame pointer
+ * (r11), and the link register (r14).  s390 has no HAVE_UNWIND_USER_FP, but
+ * CFI may define the CFA relative to r11.  Also copy all FPRs, which requires
+ * saving the user FPU state.  GCC saves call-saved GPRs in FPRs in leaf
+ * functions.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	int i;
+
+	memcpy(state->gprs, regs->gprs, sizeof(state->gprs));
+	save_user_fpu_regs();
+	for (i = 0; i < ARRAY_SIZE(state->fprs); i++)
+		state->fprs[i] = current->thread.ufpu.vxrs[i].high;
+	state->sp_valid = true;
+	state->ra_valid = true;
+	state->regs_valid = true;
+}
+
+#define unwind_user_init_regs unwind_user_init_regs
+
+/**
+ * unwind_user_cfi_arch() - Populate s390 64-bit (s390x) DWARF register numbers
+ * @ws: User word size in bytes (8).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * On s390, the CFA is defined as the SP at the call site plus 160 (size of
+ * the register save area).  Compilers emit no rule for SP (r15), hence the
+ * SP offset of -160 from the CFA.
+ *
+ * Return: true if @ws is 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws != 8)
+		return false;
+	*arch = (struct dwarf_cfi_arch){
+		.ws	= 8,
+		.sp_reg	= 15,	/* r15 (SP) */
+		.fp_reg	= 11,	/* r11 (preferred FP) */
+		.ra_reg	= 14,	/* r14 (RA) */
+		.sp_off	= -160,	/* caller SP = CFA - 160 */
+	};
+	return true;
+}
+
+/**
+ * unwind_user_get_reg() - Fetch a user register by DWARF register number
+ * @state: Current user unwind state.
+ * @val: Output register value.
+ * @regnum: DWARF register number (0..15 GPRs, 16..31 FPRs).
+ *
+ * Resolves register rules in the topmost frame and in a frame interrupted by
+ * a signal.  GCC saves call-saved GPRs in FPRs in leaf functions.
+ *
+ * Return: 0 on success, or -EINVAL for an unsupported register number.
+ */
+static inline int unwind_user_get_reg(struct unwind_user_state *state,
+				      unsigned long *val, unsigned int regnum)
+{
+	if (regnum <= 15) {
+		*val = state->gprs[regnum];
+		return 0;
+	}
+	if (regnum <= 31) {
+		unsigned int fpr;
+
+		/*
+		 * Convert the DWARF FPR number (16..31) to the FPR number
+		 * (0..15): rotate the lower three bits left, keep bit 3.
+		 */
+		fpr  = (regnum & 3) << 1;
+		fpr |= (regnum & 4) >> 2;
+		fpr |= (regnum & 8);
+
+		*val = state->fprs[fpr];
+		return 0;
+	}
+	return -EINVAL;
+}
+
+#define unwind_user_get_reg unwind_user_get_reg
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#endif /* CONFIG_UNWIND_USER */
+
+#endif /* _ASM_S390_UNWIND_USER_H */
diff --git a/arch/s390/include/asm/unwind_user_types.h b/arch/s390/include/asm/unwind_user_types.h
new file mode 100644
index 000000000000..f9bbc5446142
--- /dev/null
+++ b/arch/s390/include/asm/unwind_user_types.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_S390_UNWIND_USER_TYPES_H
+#define _ASM_S390_UNWIND_USER_TYPES_H
+
+/*
+ * Register state of the interrupted context: All GPRs and FPRs, to resolve
+ * register rules, such as CFA in r1 with stack clash protection, or call-saved
+ * GPRs saved in other GPRs or in FPRs in leaf functions.
+ *
+ * The SP (r15), preferred FP (r11), and RA (r14) alias their GPR.  The FPRs
+ * are in hardware order, i.e. not in DWARF register order.
+ */
+#define ARCH_UNWIND_USER_REGS				\
+	union {						\
+		unsigned long gprs[16];			\
+		struct {				\
+			unsigned long __gprs0[11];	\
+			unsigned long fp;		\
+			unsigned long __gprs12[2];	\
+			unsigned long ra;		\
+			unsigned long sp;		\
+		};					\
+	};						\
+	unsigned long fprs[16];
+
+#endif /* _ASM_S390_UNWIND_USER_TYPES_H */
diff --git a/arch/s390/kernel/signal.c b/arch/s390/kernel/signal.c
index 70094d533866..f01dac397239 100644
--- a/arch/s390/kernel/signal.c
+++ b/arch/s390/kernel/signal.c
@@ -16,6 +16,7 @@
 #include <linux/mm.h>
 #include <linux/smp.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/signal.h>
 #include <linux/entry-common.h>
 #include <linux/errno.h>
@@ -28,6 +29,7 @@
 #include <linux/binfmts.h>
 #include <linux/syscalls.h>
 #include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 #include <asm/ucontext.h>
 #include <asm/vdso-symbols.h>
 #include <asm/access-regs.h>
@@ -470,3 +472,90 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 	/* If there's no signal to deliver, put the saved sigmask back. */
 	restore_saved_sigmask();
 }
+
+#ifdef CONFIG_UNWIND_USER
+
+#define S390_SVC_OPCODE			0x0a
+#define S390_INSN_SVC_SIGRETURN		((S390_SVC_OPCODE << 8) | __NR_sigreturn)
+#define S390_INSN_SVC_RT_SIGRETURN	((S390_SVC_OPCODE << 8) | __NR_rt_sigreturn)
+
+/**
+ * unwind_user_sigreturn() - Unwind an s390 signal frame
+ * @state: Current user unwind state.
+ *
+ * A signal frame has the IP pointing at svc __NR_sigreturn or
+ * svc __NR_rt_sigreturn, either in the vDSO or in a SA_RESTORER stub in user
+ * space, and the SP pointing at the signal frame. Recover the interrupted
+ * IP, all GPRs, including SP (r15), FP (r11) and RA (r14), and all FPRs from
+ * the frame's _sigregs, so that interrupted leaf functions, which may have
+ * register rules for GPRs and FPRs, and alternate signal stacks unwind
+ * accurately.
+ *
+ * Return: true if @state was at a sigreturn trampoline and advanced to the
+ * interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	const _sigregs __user *sr;
+	struct unwind_user_regs regs;
+	unsigned long ip;
+	unsigned short insn;
+	size_t frame_end;
+
+	if (!state->sp_valid)
+		return false;
+	/* The ABI requires the IP to be 2-byte and the SP 8-byte aligned */
+	if ((state->ip & 1) || (state->sp & 7))
+		return false;
+	if (get_user(insn, (unsigned short __user *)state->ip))
+		return false;
+
+	switch (insn) {
+	case S390_INSN_SVC_SIGRETURN:
+		frame_end = offsetofend(struct sigframe, sregs);
+		if (state->sp > ULONG_MAX - frame_end ||
+		    !access_ok((const void __user *)state->sp, frame_end))
+			goto bad_sigframe;
+		sr = &((const struct sigframe __user *)state->sp)->sregs;
+		break;
+	case S390_INSN_SVC_RT_SIGRETURN:
+		frame_end = offsetofend(struct rt_sigframe, uc.uc_mcontext);
+		if (state->sp > ULONG_MAX - frame_end ||
+		    !access_ok((const void __user *)state->sp, frame_end))
+			goto bad_sigframe;
+		sr = &((const struct rt_sigframe __user *)state->sp)->uc.uc_mcontext;
+		break;
+	default:
+		return false;
+	}
+
+	BUILD_BUG_ON(sizeof(regs.gprs) != sizeof(sr->regs.gprs));
+	BUILD_BUG_ON(sizeof(regs.fprs) != sizeof(sr->fpregs.fprs));
+	BUILD_BUG_ON(sizeof(regs) != sizeof(regs.gprs) + sizeof(regs.fprs));
+	if (get_user(ip, &sr->regs.psw.addr) ||
+	    copy_from_user(regs.gprs, &sr->regs.gprs, sizeof(regs.gprs)) ||
+	    copy_from_user(regs.fprs, &sr->fpregs.fprs, sizeof(regs.fprs)))
+		goto bad_sigframe;
+
+	if (!ip || (ip & 1) || (regs.sp & 7))
+		goto bad_sigframe;
+
+	state->ip = ip;
+	state->regs = regs;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->regs_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+
+bad_sigframe:
+	/*
+	 * Avoid falling through to the empty vDSO sigreturn FDE when a
+	 * sigframe cannot be recovered.
+	 */
+	state->done = true;
+	return false;
+}
+
+#endif /* CONFIG_UNWIND_USER */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

