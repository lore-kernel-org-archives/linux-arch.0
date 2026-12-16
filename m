Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399167;
	b=Jwq1ixxd7ba6IuzbOasxEJGI89c2fpqMHKUBhWgJ6qtb00FFrnbKVab7EsU7vH1LgbEp
	 mk+iXvPg7662eUSik/IYQA/7RUNEZ1x9f2ex6hdeoxgzZzk/taLB1CduquMByxnQ+L03B
	 xSbKWUM2jvefghcOqy+OlNvIoogfbiYZ3b71b1gr8iGYlqaUXvZhr5PSoUEql6PYC44sB
	 PpWzkaBVqPDhyFYoQ5v+g+vO7YXDrtuXPsaNdpsHGmzGrHeOQRwZrIUv/fa2+vUyWU4+h
	 m+b/bfj4wE9rD+wLpmJ+jHPl6yXsFMcUNhv2jj+pmNcLu7EZksNqfsSiXWRV7X3f28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+uueM8kVOBVoJklE4gokQARJo+3SlYgPxiNdhDkroWE=;
	b=OljuwbgsMVy6kVZbbNZUAnX8XqVKving0kCI4isHu5NWBJMEefSygn5Q09XF/CRoAKNy
	 dAa9JqQZV8oUi3w4DS4m5c1N1I/eF0ebLhv2WX7wZ2Wh6ksShsEdD4jXiOZQFTxl6/hC9
	 xeXQ0JLu6uLdnZ/XLyYIcFVn/EMZtIZYkRcFPZ7fO9IE/MnUTMJmdOWX4v+2sfIlmyKpi
	 IvEfKi5YuYn6v4PsPZ3pMAHdJAKi4y1sYHKniWONLGnURtfhKcYVGL40cH2z8QzWY9vTc
	 06okBn8QssVyI6u7jVvAPKS8LHlIiQsmSrvUjOK/efcRFD+SZRTsCZvzMtlHqA1wmfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvqrsCuI;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C7C606A68A
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C7C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WvqrsCuI
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so3770291eec.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399166; x=1798003966; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uueM8kVOBVoJklE4gokQARJo+3SlYgPxiNdhDkroWE=;
        b=WvqrsCuIxGWHlKFHMUdOmFcn1uGRhmuIorxG7RlenVG8hByAAGZXsiRmrSCG0z5HVS
         3fJhaNKL1cpzB68WhQdShKtScapmnl/MfsgP3oOW081W5bZZVFnxOB5nZ7inepa2D2BD
         x8xYBqFIwpFFcqp6haN+NrMOLLlwrw1U+sBajA9fn66nudLx7oSHWVXSdivr0q0uDocV
         4XUzXB/VtD39c0kAsO707c8nX1Cx09u93ZRoq0LfIpoysnC4J4RhQQ47JWRKBLQVvH1t
         WqBbUwtZGRaG1DBKGnqsz3ZU15OH/IpeewRRIR4At2LdOLbn9hoti00z8uAqlNrZzOLd
         X9ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399166; x=1798003966;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+uueM8kVOBVoJklE4gokQARJo+3SlYgPxiNdhDkroWE=;
        b=Q2DcnKPXFp00pAmshC2XsJZvtl2tFEiVvDTaGaFlL1964OGjT1cwhuT5ingmgDkzvY
         iw5GGQHsj0jdqz07uBJOqTh/wb9mzdVv10j41hKQMU0KzKJsgNywiEvv6K3ZkjICWTKv
         YeOUExhrnEH70u0Vf9PC8FccSYFs7MZFdEIBzirHDWpEYGs3629uVUbhgtLUQWGF53UA
         N3evmFXrNM3qf4bMwNRTrxmMxUk41+q+EIxxkD5Cj5YSaPoyl9Skj1DJfF76PeRVn6zm
         moqPfniix30oeGT45mbUv+ngSL/LqmD7NPwiLbx3QvupiKk0IudJewp0sq+jQNMPwAba
         KVjQ==
X-Forwarded-Encrypted: i=1; AL+hErFH3ug99Ki/z0wHvmcG1PdSgMBedu8EZWW2mxy/0V3+XlW+11H2jeHYRp/P6TVYmtu7TcOBcoK5YNyO@vger.kernel.org
X-Gm-Message-State: AB4q+uGKmcyawn7DarnyFW104uliD7mJru3gzI1PwlXBYumG77ZuGdQ2
	Nbi6kJNxbQFMVIBhEKJh4GlVAga/0R75zuYKopjIOQ841MoQMzmNbmanktAZT3RtEBq8WwiNpDg
	EieEDL3Auow==
X-Received: from dlbpu9.prod.google.com ([2002:a05:7022:e889:b0:1a7:3dca:e320])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c952:b0:1b5:d170:5ac2
 with SMTP id a92af1059eb24-1b85898353bmr1889987c88.15.1797399165445; Tue, 15
 Dec 2026 21:32:45 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:18 -0800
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
Message-ID: <20261216053228.145757-7-irogers@google.com>
Subject: [RFC PATCH v5 06/16] x86: unwind_user: Support Minimal DWARF CFI user unwinding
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

Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
(%esp=4, %ebp=5, %eip=8) user tasks, and select HAVE_UNWIND_USER_CFI on
X86_64.

Also implement ARCH_UNWIND_USER_REGS (retaining a pointer to the
interrupted pt_regs without copying all GPRs into unwind_user_state),
unwind_user_init_regs(), and unwind_user_get_reg() for both x86-64
(DWARF registers 0..15) and IA-32 compat (DWARF registers 0..7, handling
the swapped ecx/edx numbering) so scratch-register CFA definitions and
DW_CFA_register rules (such as OpenSSL/BoringSSL perlasm leaf routines
and DRAP prologues) resolve on the topmost frame.

Implement unwind_user_cfi_plt_frame() in arch/x86/kernel/stacktrace.c to
recognize canonical 64-bit and 32-bit .plt0, lazy .plt, CET/IBT .plt and
.plt.sec, and .plt.got stubs lacking linker-synthesized .eh_frame FDEs
(e.g. ld.lld), including the 0xf2 (BND) prefixed jumps GNU ld emits in
x86-64 IBT and -z bndplt PLTs. Only instruction boundaries are matched,
and both padding bytes after an 8-byte .plt.got jump are checked so that
the start of an arbitrary instruction (e.g. a 0x66 prefix) is not
mistaken for padding.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/x86/Kconfig                         |   1 +
 arch/x86/include/asm/unwind_user.h       |  73 ++++++
 arch/x86/include/asm/unwind_user_types.h |  19 ++
 arch/x86/kernel/stacktrace.c             | 305 +++++++++++++++++++++++
 4 files changed, 398 insertions(+)
 create mode 100644 arch/x86/include/asm/unwind_user_types.h

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..750aa61fec34 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -300,6 +300,7 @@ config X86
 	select HAVE_SYSCALL_TRACEPOINTS
 	select HAVE_UACCESS_VALIDATION		if HAVE_OBJTOOL
 	select HAVE_UNSTABLE_SCHED_CLOCK
+	select HAVE_UNWIND_USER_CFI		if X86_64
 	select HAVE_UNWIND_USER_FP		if X86_64
 	select HAVE_USER_RETURN_NOTIFIER
 	select VDSO_GETRANDOM			if X86_64
diff --git a/arch/x86/include/asm/unwind_user.h b/arch/x86/include/asm/unwind_user.h
index 165f5e250168..894984f8e36e 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -4,6 +4,9 @@
 
 #ifdef CONFIG_UNWIND_USER
 
+#include <linux/errno.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
 #include <asm/ptrace.h>
 #include <asm/uprobes.h>
 
@@ -15,6 +18,76 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
 	return user_64bit_mode(regs) ? 8 : 4;
 }
 
+/**
+ * unwind_user_cfi_arch() - Populate x86/x86-64 DWARF register numbers
+ * @ws: User word size in bytes (8 for x86-64, 4 for i386).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 8,
+			.sp_reg	= 7,	/* %rsp */
+			.fp_reg	= 6,	/* %rbp */
+			.ra_reg	= 16,	/* %rip */
+		};
+		return true;
+	}
+	if (ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 4,
+			.sp_reg	= 4,	/* %esp */
+			.fp_reg	= 5,	/* %ebp */
+			.ra_reg	= 8,	/* %eip */
+		};
+		return true;
+	}
+	return false;
+}
+
+/**
+ * unwind_user_init_regs() - Populate x86 user unwind register state from @regs
+ * @state: Unwind state to populate.
+ * @regs: User-mode register state of the interrupted frame.
+ *
+ * Records @regs on @state and sets @state->regs_valid so
+ * unwind_user_get_reg() can resolve DWARF scratch-register CFA and register
+ * rules on the topmost frame. Masks @state->sp and @state->fp to 32 bits when
+ * @state->ws == 4, matching unwind_user_get_reg(), so a 64-bit task running
+ * in a 32-bit user code segment with non-zero upper bits in sp/bp does not
+ * trip add_user_off() 32-bit range checks.
+ */
+static inline void unwind_user_init_regs(struct unwind_user_state *state,
+					 struct pt_regs *regs)
+{
+	state->sp = user_stack_pointer(regs);
+	state->fp = frame_pointer(regs);
+	if (state->ws == 4) {
+		state->sp = (u32)state->sp;
+		state->fp = (u32)state->fp;
+	}
+	state->sp_valid = true;
+	state->ra_valid = false;
+	state->pt_regs = regs;
+	state->regs_valid = true;
+}
+#define unwind_user_init_regs unwind_user_init_regs
+
+int unwind_user_get_reg(struct unwind_user_state *state,
+			unsigned long *val, unsigned int regnum);
+#define unwind_user_get_reg unwind_user_get_reg
+
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
 #endif /* CONFIG_UNWIND_USER */
 
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
diff --git a/arch/x86/include/asm/unwind_user_types.h b/arch/x86/include/asm/unwind_user_types.h
new file mode 100644
index 000000000000..c13bf3caece2
--- /dev/null
+++ b/arch/x86/include/asm/unwind_user_types.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_X86_UNWIND_USER_TYPES_H
+#define _ASM_X86_UNWIND_USER_TYPES_H
+
+struct pt_regs;
+
+/*
+ * Retain a pointer to the interrupted user pt_regs so unwind_user_get_reg()
+ * can resolve scratch-register CFA definitions and DW_CFA_register rules on
+ * the topmost frame (e.g. OpenSSL/BoringSSL perlasm leaf routines or DRAP
+ * prologues) without copying all GPRs into struct unwind_user_state.
+ */
+#define ARCH_UNWIND_USER_REGS			\
+	unsigned long		sp;		\
+	unsigned long		fp;		\
+	unsigned long		ra;		\
+	const struct pt_regs	*pt_regs;
+
+#endif /* _ASM_X86_UNWIND_USER_TYPES_H */
diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c
index 9412ac4ddf46..6c4fcf73e3f9 100644
--- a/arch/x86/kernel/stacktrace.c
+++ b/arch/x86/kernel/stacktrace.c
@@ -9,6 +9,8 @@
 #include <linux/stacktrace.h>
 #include <linux/export.h>
 #include <linux/uaccess.h>
+#include <linux/unaligned.h>
+#include <linux/unwind_user.h>
 #include <asm/stacktrace.h>
 #include <asm/unwind.h>
 
@@ -127,3 +129,306 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 	}
 }
 
+#ifdef CONFIG_UNWIND_USER
+/**
+ * unwind_user_get_reg() - Fetch an x86/x86-64 user GPR by DWARF register number
+ * @state: Current user unwind state (must have @state->regs_valid set).
+ * @val: Output register value (masked to 32 bits for 32-bit IA-32 user tasks).
+ * @regnum: DWARF register number (0..15 for x86-64, 0..7 for IA-32).
+ *
+ * Resolves DWARF scratch-register CFA definitions (e.g. OpenSSL/BoringSSL
+ * perlasm prologues/epilogues or DRAP setup) and DW_CFA_register rules on
+ * the topmost frame from the interrupted task's &struct pt_regs. Note that
+ * DWARF register numbers 1 and 2 are swapped between x86-64 (1=%rdx, 2=%rcx)
+ * and IA-32 (1=%ecx, 2=%edx).
+ *
+ * Return: 0 on success, or -EINVAL if @state has no valid pt_regs or @regnum
+ * is unsupported for @state->ws.
+ */
+int unwind_user_get_reg(struct unwind_user_state *state,
+			unsigned long *val, unsigned int regnum)
+{
+	const struct pt_regs *regs = state->pt_regs;
+
+	if (!state->regs_valid || !regs)
+		return -EINVAL;
+
+#ifdef CONFIG_X86_64
+	if (state->ws == 8) {
+		switch (regnum) {
+		case 0:
+			*val = regs->ax;
+			return 0;
+		case 1:
+			*val = regs->dx;
+			return 0;
+		case 2:
+			*val = regs->cx;
+			return 0;
+		case 3:
+			*val = regs->bx;
+			return 0;
+		case 4:
+			*val = regs->si;
+			return 0;
+		case 5:
+			*val = regs->di;
+			return 0;
+		case 6:
+			*val = regs->bp;
+			return 0;
+		case 7:
+			*val = regs->sp;
+			return 0;
+		case 8:
+			*val = regs->r8;
+			return 0;
+		case 9:
+			*val = regs->r9;
+			return 0;
+		case 10:
+			*val = regs->r10;
+			return 0;
+		case 11:
+			*val = regs->r11;
+			return 0;
+		case 12:
+			*val = regs->r12;
+			return 0;
+		case 13:
+			*val = regs->r13;
+			return 0;
+		case 14:
+			*val = regs->r14;
+			return 0;
+		case 15:
+			*val = regs->r15;
+			return 0;
+		default:
+			return -EINVAL;
+		}
+	}
+#endif
+	if (state->ws == 4) {
+		switch (regnum) {
+		case 0:
+			*val = (u32)regs->ax;
+			return 0;
+		case 1:
+			*val = (u32)regs->cx;
+			return 0;
+		case 2:
+			*val = (u32)regs->dx;
+			return 0;
+		case 3:
+			*val = (u32)regs->bx;
+			return 0;
+		case 4:
+			*val = (u32)regs->sp;
+			return 0;
+		case 5:
+			*val = (u32)regs->bp;
+			return 0;
+		case 6:
+			*val = (u32)regs->si;
+			return 0;
+		case 7:
+			*val = (u32)regs->di;
+			return 0;
+		default:
+			return -EINVAL;
+		}
+	}
+	return -EINVAL;
+}
+#endif /* CONFIG_UNWIND_USER */
+
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+/*
+ * Return true if @p starts "jmp *mem": ff 25 (RIP-relative on x86-64,
+ * absolute on i386) or, on i386, ff a3 (PIC, relative to %ebx).
+ */
+static bool x86_plt_is_jmp_got(const u8 *p, bool is_64)
+{
+	return p[0] == 0xff && (p[1] == 0x25 || (!is_64 && p[1] == 0xa3));
+}
+
+/*
+ * Return the length of the 0xf2 (BND) prefix (0 or 1) of a "jmp *mem" at @p,
+ * or UINT_MAX if @p does not start one. GNU ld emits the prefix in x86-64 IBT
+ * and -z bndplt PLT stubs.
+ */
+static unsigned int x86_plt_jmp_got_prefix(const u8 *p, bool is_64)
+{
+	if (x86_plt_is_jmp_got(p, is_64))
+		return 0;
+	if (is_64 && p[0] == 0xf2 && x86_plt_is_jmp_got(p + 1, is_64))
+		return 1;
+	return UINT_MAX;
+}
+
+static bool x86_plt_is_endbr(const u8 *p, bool is_64)
+{
+	return p[0] == 0xf3 && p[1] == 0x0f && p[2] == 0x1e &&
+	       p[3] == (is_64 ? 0xfa : 0xfb);
+}
+
+/*
+ * Return true if @p starts a "jmp rel32" back to .plt0 (negative
+ * displacement), with the 0xf2 (BND) prefix only if @bnd_ok. Callers pass
+ * @bnd_ok only where the prefixed 6-byte form fits in their 16-byte buffer.
+ * On a match *@len is set to the instruction length (5 or 6).
+ */
+static bool x86_plt_is_jmp_plt0(const u8 *p, bool bnd_ok, unsigned int *len)
+{
+	unsigned int pfx = (bnd_ok && p[0] == 0xf2) ? 1 : 0;
+
+	if (p[pfx] != 0xe9 || (s32)get_unaligned_le32(&p[pfx + 1]) >= 0)
+		return false;
+	*len = pfx + 5;
+	return true;
+}
+
+/*
+ * Return true if the @len (1 or 2) bytes at @p are padding that linkers place
+ * after an 8-byte .plt.got "jmp *mem": a NOP (90), the 2-byte NOP "xchg
+ * %ax,%ax" (66 90), or INT3 (cc). Both bytes are checked so the first byte of
+ * an arbitrary instruction (e.g. a 0x66 operand-size prefix) cannot match.
+ */
+static bool x86_plt_is_pad(const u8 *p, unsigned int len)
+{
+	if (len == 2 && p[0] == 0x66 && p[1] == 0x90)
+		return true;
+	for (unsigned int i = 0; i < len; i++) {
+		if (p[i] != 0x90 && p[i] != 0xcc)
+			return false;
+	}
+	return true;
+}
+
+/**
+ * unwind_user_cfi_plt_frame() - Match x86/x86-64 PLT stubs lacking CFI FDEs
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Recognizes canonical 64-bit and 32-bit .plt0, lazy .plt, CET/IBT .plt and
+ * .plt.sec, and .plt.got stubs emitted by linkers such as ld.lld without
+ * synthesized .eh_frame FDEs, including the 0xf2 (BND) prefixed jumps that
+ * GNU ld emits in x86-64 IBT and -z bndplt PLTs. Only instruction boundaries
+ * are accepted: before the first instruction CFA = SP + ws (return address
+ * on top of stack), and each push of .plt0 or the lazy-binding index adds
+ * one word.
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	unsigned long base;
+	unsigned int ws = state->ws;
+	unsigned int off, pfx, jlen;
+	bool is_64;
+	s32 cfa_off = 0;
+	u8 code[16];
+
+	if (!state->sp_valid || (ws != 8 && ws != 4) ||
+	    state->ip < vma_start || state->ip >= vma_end)
+		return -ENOENT;
+
+	base = ALIGN_DOWN(state->ip, 16);
+	if (base < vma_start || vma_end - base < sizeof(code))
+		return -ENOENT;
+
+	if (copy_from_user(code, (const void __user *)base, sizeof(code)))
+		return -ENOENT;
+
+	off = state->ip - base;
+	is_64 = (ws == 8);
+
+	/*
+	 * .plt0: pushq GOT+8(%rip); [bnd] jmpq *GOT+16(%rip) (64-bit /
+	 * non-PIC 32-bit) or pushl 4(%ebx); jmpl *8(%ebx) (PIC 32-bit). Both
+	 * RIP-relative displacements address the GOT, so the jmp's equals the
+	 * push's plus 8 (GOT+16 vs GOT+8) minus the extra distance from the end
+	 * of the push (6) to the end of the jmp: 6 bytes, or 7 with BND.
+	 * Non-PIC 32-bit uses absolute addresses differing by 4.
+	 */
+	pfx = x86_plt_jmp_got_prefix(&code[6], is_64);
+	if ((code[0] == 0xff && code[1] == 0x35 && pfx <= 1 &&
+	     code[7 + pfx] == 0x25 &&
+	     get_unaligned_le32(&code[8 + pfx]) ==
+	     get_unaligned_le32(&code[2]) + (is_64 ? 2U - pfx : 4U)) ||
+	    (!is_64 && code[0] == 0xff && code[1] == 0xb3 &&
+	     get_unaligned_le32(&code[2]) == 4U &&
+	     code[6] == 0xff && code[7] == 0xa3 &&
+	     get_unaligned_le32(&code[8]) == 8U)) {
+		if (off == 0)
+			cfa_off = 2 * ws;
+		else if (off == 6)
+			cfa_off = 3 * ws;
+		else
+			return -ENOENT;
+	} else if (x86_plt_is_jmp_got(&code[0], is_64) &&
+		   code[6] == 0x68 && x86_plt_is_jmp_plt0(&code[11], false, &jlen)) {
+		/* Standard lazy .plt: jmp *got; push $idx; jmp .plt0 */
+		if (off == 0 || off == 6)
+			cfa_off = ws;
+		else if (off == 11)
+			cfa_off = 2 * ws;
+		else
+			return -ENOENT;
+	} else if (x86_plt_is_endbr(&code[0], is_64) &&
+		   code[4] == 0x68 && x86_plt_is_jmp_plt0(&code[9], is_64, &jlen)) {
+		/* CET/IBT lazy .plt: endbr; push $idx; [bnd] jmp .plt0 */
+		if (off == 0 || off == 4)
+			cfa_off = ws;
+		else if (off == 9)
+			cfa_off = 2 * ws;
+		else
+			return -ENOENT;
+	} else if (x86_plt_is_endbr(&code[0], is_64) &&
+		   x86_plt_jmp_got_prefix(&code[4], is_64) <= 1) {
+		/* CET/IBT .plt.sec or .plt.got: endbr; [bnd] jmp *got */
+		if (off == 0 || off == 4)
+			cfa_off = ws;
+		else
+			return -ENOENT;
+	} else if (is_64 && code[0] == 0x68 &&
+		   x86_plt_is_jmp_plt0(&code[5], is_64, &jlen) && jlen == 6) {
+		/* -z bndplt lazy .plt: push $idx; bnd jmp .plt0 */
+		if (off == 0)
+			cfa_off = ws;
+		else if (off == 5)
+			cfa_off = 2 * ws;
+		else
+			return -ENOENT;
+	} else {
+		/*
+		 * 8-byte aligned .plt.got or -z bndplt .plt.sec entry:
+		 * [bnd] jmp *got followed by 1-2 bytes of NOP/INT3 padding.
+		 */
+		unsigned int half = off & 8;
+		const u8 *p = code + half;
+
+		pfx = x86_plt_jmp_got_prefix(p, is_64);
+		if (off != half || pfx > 1 ||
+		    !x86_plt_is_pad(p + 6 + pfx, 2 - pfx))
+			return -ENOENT;
+		cfa_off = ws;
+	}
+
+	*out_frame = (struct unwind_user_frame){
+		.cfa_rule	= UNWIND_USER_CFA_SP,
+		.cfa_off	= cfa_off,
+		.sp_rule	= UNWIND_USER_REG_SAME,
+		.ra_rule	= UNWIND_USER_REG_OFFSET,
+		.ra_off		= -(s32)ws,
+		.fp_rule	= UNWIND_USER_REG_SAME,
+	};
+	return 0;
+}
+
+#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

