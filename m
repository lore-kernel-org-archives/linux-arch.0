Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399170;
	b=Mt8fgM7Nihqy7zYhs0mDgNelHPyaQx1KTV8U+mZZzUHogAekg84ve9BzwkbESnBsBESj
	 cUEeyIfhj+tiI1W+u85bg2lShLYcPcDQ2OWsysbDTosICEkmf904FsKHBvj0lwvUvoKb/
	 NFgFFl4nGrx1U+GDGpgtz3xN2+zEMGr/aY7mgLhZBsKMNtXbzJdlNUDC4ui9Dwn0g16wQ
	 iXgREC8rCs+WLOG239LHjIuc2XZ5bj6tt5FK3sP4xIo50RdGUO5Vy6i3uCKqgSEAi17Oh
	 6pOKMDDY0lZUpg0hMUZLs0MlS6NcGuntDS2MTwICanTB9m3wxCJUgqXhr8umlKk+J3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=udcmQl+W8WVGVr5kVZkqoBNj9aUvompoF5kY6GP4gdc=;
	b=Mrz9UPgPllwGDRitgGehyENVHhMK5s8oqtZjb/Pbu+Wz4KIolbpL7C9UFBzOZI45qVfQ
	 2493vVvToFDRLvC8d8aM0kw6FrfXCtcICGvBBs/zWgEQNWkM6fyA6NVMwecNnK7r3zCL+
	 JhNAj4UPi7UKReNCm3yKVbmKprgJUZ5EvFJewOf1yNaViOvTocJx8NtIaPwlgikbn1LbX
	 Moa55dWvFt4XA9iUOuQhO1X3OqnsNOMmGhSGwzQ30Ty92nMk62NGM5+2ZIck7l7rmOXA8
	 ebFetjlbhHXOTgDLYydX5bMK2xcS71tfBc07RtEfM9hIhbsEAuLS1cjvFX6LaZPBviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QY1n6lto;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36958606A68A
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36958606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QY1n6lto
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so1452776c88.0
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399168; x=1798003968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udcmQl+W8WVGVr5kVZkqoBNj9aUvompoF5kY6GP4gdc=;
        b=QY1n6lto8rzOnbawFxEQHFqevcVT3x4Le3vkAVA7fGhQHSkkGD8Mt8qR9eoJotsR84
         GMduof5ngyKds04ZK1h7lawSAd+NFTdVzb9ttCmk33VT+Z4lqorf/uaNvcA/AIABMtTg
         1ic63ce8bgfna0wYV2X5O+wHtq6zoa2e9rJ6BhiTin4Yp0m+I2/l3Y1U5wMPhc7hHwp9
         6AvxljqtZGs9+xB6FEMKAvw7UeT8GNdagE93UWKPFWnJ2jCc3hhJ47Cm6AnHNgZFgipG
         XYmLs/olhjl5qQbQyCzHEfBZKxqn4PqXN29ADLm+2+IWHtbcBWWhkRLpg9hvVy0b44JD
         OZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399168; x=1798003968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udcmQl+W8WVGVr5kVZkqoBNj9aUvompoF5kY6GP4gdc=;
        b=dr9Yi/JzlIT/nFGVPlg56YSt8d5F2D0Q25pB88tkelP221Kq2Xq2MuBriaOZKeYZVz
         O1kfQkjNwwKPhOvf4QL5f1uOIFhWGuokwPnoyH3iPjVoKmxYa6lhkNeROQpC8TVLWUhn
         ztt+ISifId1DH3c6Sir/4cMyOCrvmsC/NEGdxmcrrqH9ZjLdYOj6JzBAlFA1Tq+5W9xt
         c8X20szNw1F0O0F23Vlt32T8OFKgKnyWCP1yevQ7NCplQgB0Tdqn8e8gm5eUg0wnSjp4
         E9TAEFVP8x2c+CNHJgfOiq9NmDDsTj/AS68lathKzQvQuqVyhHVtApSfxiaqcmcl/PmJ
         nHQw==
X-Forwarded-Encrypted: i=1; AL+hErEQQOWIqBdgBZY4aOsC5owBs/0bYCXh6m9Fve6JHFOKViFWmsBEc7ohCLh0hbim/z4JPoiJnEzVzRMP@vger.kernel.org
X-Gm-Message-State: AB4q+uEDN/HndM7/9MnxNcDU/LOV/1x0X0nmNif+6SMKpMUc6+CdN+Wo
	p9/OQ4JPUTpZoqIgxGIaHoGaFCnLzP3bl0GN2gw5p6IzEMue/SfP4e8nSyCmjGq8q6qXHZMLZMs
	mC5yxrU5TyA==
X-Received: from dly13-n1.prod.google.com ([2002:a05:701b:204d:10b0:1b9:56c:17f8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c6:20b0:1b7:7637:250a
 with SMTP id a92af1059eb24-1b8ebb0d7ccmr1132859c88.8.1797399167974; Tue, 15
 Dec 2026 21:32:47 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:19 -0800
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
Message-ID: <20261216053228.145757-8-irogers@google.com>
Subject: [RFC PATCH v5 07/16] arm64: unwind_user: Support Minimal DWARF CFI
 and FP user unwinding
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

Wire up CONFIG_HAVE_UNWIND_USER_CFI and CONFIG_HAVE_UNWIND_USER_FP on
arm64 by providing arch/arm64/include/asm/unwind_user.h,
unwind_user_sigreturn(), and unwind_user_cfi_plt_frame():

 - Populate DWARF CFI register mappings for both 64-bit AArch64
   (ws=8, sp=31, fp=29, lr=30) and 32-bit AArch32 compat tasks
   (ws=4, sp=13, fp=11, lr=14).
 - Expose the user frame pointer (x29 / compat_fp) and link register
   (x30 / compat_lr) via unwind_user_frame_pointer() and
   unwind_user_link_register(), and override unwind_user_fp_sets_sp() to
   return false because AArch64 frame records live at the bottom of the
   callee's stack frame rather than at caller_sp - 16.
 - Implement unwind_user_sigreturn() in arch/arm64/kernel/signal.c to
   validate the user rt_sigframe via access_ok() and recover pc, sp, x29,
   and x30 directly from rt_sigframe.uc.uc_mcontext at
   __kernel_rt_sigreturn (including sigtramp + 4 on topmost and nested
   signal frames, reading mm->context.vdso once via READ_ONCE() paired
   with WRITE_ONCE() in vdso_mremap()) when state->sp_valid is true
   (falling back to user->next_frame via FP otherwise), preserving
   interrupted leaf functions and SA_ONSTACK alternate signal stacks.
 - Implement unwind_user_cfi_plt_frame() in arch/arm64/kernel/stacktrace.c
   to recognize canonical AArch64 .plt0 / .plt stubs (including BTI and
   PAC-PLT variants) and AArch32 compat ARM .plt0 / .plt stubs emitted
   without .eh_frame FDEs (e.g. ld.lld).
 - Strip user-space pointer authentication codes via
   ptrauth_strip_user_insn_pac() (and clear Thumb bit 0 for compat user
   tasks) in unwind_user_strip_pac(), and define ARCH_INIT_USER_FP_FRAME
   for both 64-bit AArch64 PCS frame records and 32-bit AArch32
   compat_frame_tail layouts.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/arm64/Kconfig                   |   2 +
 arch/arm64/include/asm/unwind_user.h | 155 +++++++++++++++++++++
 arch/arm64/kernel/signal.c           |  62 +++++++++
 arch/arm64/kernel/stacktrace.c       | 193 +++++++++++++++++++++++++++
 arch/arm64/kernel/vdso.c             |   2 +-
 5 files changed, 413 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/include/asm/unwind_user.h

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index dc4292f29a7f..69bc03664a19 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -227,6 +227,8 @@ config ARM64
 	select HAVE_STACKPROTECTOR
 	select HAVE_STATIC_CALL if CFI
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI
+	select HAVE_UNWIND_USER_FP
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
 	select HOTPLUG_CORE_SYNC_DEAD if HOTPLUG_CPU
diff --git a/arch/arm64/include/asm/unwind_user.h b/arch/arm64/include/asm/unwind_user.h
new file mode 100644
index 000000000000..6660ea1a19da
--- /dev/null
+++ b/arch/arm64/include/asm/unwind_user.h
@@ -0,0 +1,155 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __ASM_ARM64_UNWIND_USER_H
+#define __ASM_ARM64_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/sched.h>
+#include <linux/sched/task_stack.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/compiler.h>
+#include <asm/ptrace.h>
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on arm64
+ * @regs: User-mode register state.
+ *
+ * Return: 4 for AArch32 compat user mode, or 8 for AArch64 user mode.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	return compat_user_mode(regs) ? 4 : 8;
+}
+
+/**
+ * unwind_user_frame_pointer() - Fetch the user frame pointer from @regs
+ * @regs: User-mode register state.
+ *
+ * Return: r11 (compat_fp) for AArch32 compat tasks, or x29 for AArch64 tasks.
+ */
+static inline unsigned long unwind_user_frame_pointer(struct pt_regs *regs)
+{
+	return compat_user_mode(regs) ? regs->compat_fp : frame_pointer(regs);
+}
+
+#define unwind_user_frame_pointer unwind_user_frame_pointer
+
+/**
+ * unwind_user_fp_sets_sp() - Indicate ARM64 FP records do not recover caller SP
+ *
+ * AArch64 PCS places {x29, x30} at the bottom of the callee's frame rather than
+ * adjacent to the caller's stack pointer, so FP unwinding only yields a lower
+ * bound on the caller's SP.
+ *
+ * Return: Always false on arm64.
+ */
+static inline bool unwind_user_fp_sets_sp(void)
+{
+	return false;
+}
+
+#define unwind_user_fp_sets_sp unwind_user_fp_sets_sp
+
+/**
+ * unwind_user_link_register() - Fetch the user link register from @regs
+ * @regs: User-mode register state.
+ * @ra: Output link register value (r14 for AArch32 compat, x30 for AArch64).
+ *
+ * Return: Always true on arm64 because a link register is architecturally
+ * present in both AArch64 and AArch32 execution states.
+ */
+static inline bool unwind_user_link_register(struct pt_regs *regs,
+					     unsigned long *ra)
+{
+	if (compat_user_mode(regs))
+		*ra = regs->compat_lr;
+	else
+		*ra = procedure_link_pointer(regs);
+	return true;
+}
+
+#define unwind_user_link_register unwind_user_link_register
+
+/**
+ * unwind_user_strip_pac() - Normalize user return address on arm64
+ * @ip: Recovered user return address.
+ * @ra_signed: Whether CFI marked the return address as PAC-signed (unused;
+ *             arm64 strips user instruction PAC bits unconditionally via the
+ *             task's configured pointer authentication mask).
+ *
+ * Return: @ip with Thumb bit 0 cleared for AArch32 compat tasks, or @ip with
+ * user instruction PAC bits stripped for AArch64 tasks.
+ */
+static inline unsigned long unwind_user_strip_pac(unsigned long ip,
+						  bool ra_signed)
+{
+	if (IS_ENABLED(CONFIG_COMPAT) &&
+	    compat_user_mode(task_pt_regs(current)))
+		return ip & ~1UL;
+	return ptrauth_strip_user_insn_pac(ip);
+}
+
+#define unwind_user_strip_pac unwind_user_strip_pac
+
+/**
+ * unwind_user_cfi_arch() - Populate AArch64/AArch32 DWARF register numbers
+ * @ws: User word size in bytes (8 for AArch64, 4 for AArch32 compat).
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
+			.sp_reg	= 31,	/* sp */
+			.fp_reg	= 29,	/* x29 */
+			.ra_reg	= 30,	/* x30 (lr) */
+		};
+		return true;
+	}
+	if (ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= 4,
+			.sp_reg	= 13,	/* r13 (sp) */
+			.fp_reg	= 11,	/* r11 (fp) */
+			.ra_reg	= 14,	/* r14 (lr) */
+		};
+		return true;
+	}
+	return false;
+}
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
+#endif /* CONFIG_UNWIND_USER */
+
+#ifdef CONFIG_HAVE_UNWIND_USER_FP
+
+/*
+ * AArch64 PCS stores {fp, lr} at [fp, fp + 16), while 32-bit AArch32 compat
+ * APCS stores struct compat_frame_tail {fp, sp, lr} at [compat_fp - 12, compat_fp).
+ */
+#define ARCH_INIT_USER_FP_FRAME(ws)			\
+	.cfa_rule	= UNWIND_USER_CFA_FP,		\
+	.cfa_off	= (ws) == 8 ? 2 * (ws) : 0,	\
+	.sp_rule	= UNWIND_USER_REG_SAME,		\
+	.ra_rule	= UNWIND_USER_REG_OFFSET,	\
+	.ra_off		= -1 * (ws),			\
+	.fp_rule	= UNWIND_USER_REG_OFFSET,	\
+	.fp_off		= (ws) == 8 ? -2 * (ws) : -3 * (ws),
+
+#endif /* CONFIG_HAVE_UNWIND_USER_FP */
+
+#endif /* __ASM_ARM64_UNWIND_USER_H */
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b..9e823125aa7a 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -21,6 +21,7 @@
 #include <linux/rseq.h>
 #include <linux/syscalls.h>
 #include <linux/pkeys.h>
+#include <linux/unwind_user.h>
 
 #include <asm/daifflags.h>
 #include <asm/debug-monitors.h>
@@ -1705,6 +1706,67 @@ void __init minsigstksz_setup(void)
 		16; /* max alignment padding */
 }
 
+#ifdef CONFIG_UNWIND_USER
+/**
+ * unwind_user_sigreturn() - Unwind an AArch64 vDSO rt_sigreturn signal frame
+ * @state: Current user unwind state.
+ *
+ * __kernel_rt_sigreturn intentionally omits .eh_frame directives in the arm64
+ * vDSO so libgcc uses its sigcontext fallback path, and the synthetic
+ * user->next_frame FP record skips the interrupted PC. Recover the interrupted
+ * PC, SP, x29, and x30 directly from &rt_sigframe.uc.uc_mcontext so leaf
+ * functions, -fomit-frame-pointer code, and alternate signal stacks unwind
+ * accurately.
+ *
+ * Return: true if @state was at __kernel_rt_sigreturn and advanced to the
+ * interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	struct mm_struct *mm = current->mm;
+	struct rt_sigframe __user *sf;
+	unsigned long sigtramp;
+	void *vdso;
+	u64 fp_lr[2], sp_pc[2];
+
+	if (!mm || state->ws != 8 || !state->sp_valid)
+		return false;
+
+	vdso = READ_ONCE(mm->context.vdso);
+	if (!vdso)
+		return false;
+
+	sigtramp = (unsigned long)VDSO_SYMBOL(vdso, sigtramp);
+	if (state->ip != sigtramp &&
+	    !((state->topmost || state->signal) && state->ip == sigtramp + 4))
+		return false;
+
+	if (state->sp & 0xfUL)
+		return false;
+
+	sf = (struct rt_sigframe __user *)state->sp;
+	if (!access_ok(sf, sizeof(*sf)))
+		return false;
+	if (copy_from_user(fp_lr, &sf->uc.uc_mcontext.regs[29], sizeof(fp_lr)) ||
+	    copy_from_user(sp_pc, &sf->uc.uc_mcontext.sp, sizeof(sp_pc)))
+		return false;
+
+	sp_pc[1] = ptrauth_strip_user_insn_pac(sp_pc[1]);
+	if ((sp_pc[0] & 7ULL) || !sp_pc[1])
+		return false;
+
+	state->fp = fp_lr[0];
+	state->ra = ptrauth_strip_user_insn_pac(fp_lr[1]);
+	state->sp = sp_pc[0];
+	state->ip = sp_pc[1];
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+#endif
+
 /*
  * Compile-time assertions for siginfo_t offsets. Check NSIG* as well, as
  * changes likely come with new fields that should be added below.
diff --git a/arch/arm64/kernel/stacktrace.c b/arch/arm64/kernel/stacktrace.c
index 3ebcf8c53fb0..a85a12ba7104 100644
--- a/arch/arm64/kernel/stacktrace.c
+++ b/arch/arm64/kernel/stacktrace.c
@@ -14,6 +14,8 @@
 #include <linux/sched/debug.h>
 #include <linux/sched/task_stack.h>
 #include <linux/stacktrace.h>
+#include <linux/uaccess.h>
+#include <linux/unwind_user.h>
 
 #include <asm/efi.h>
 #include <asm/irq.h>
@@ -619,3 +621,194 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 #endif
 	}
 }
+
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+#define A64_INSN_BTI_C		0xd503245fU
+#define A64_INSN_AUTIA1716	0xd503219fU
+#define A64_INSN_STP_X16_X30	0xa9bf7bf0U
+#define A64_INSN_BR_X17		0xd61f0220U
+
+static int arm64_plt_frame_64(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	unsigned long before = min_t(unsigned long, (state->ip - vma_start) / 4, 5);
+	unsigned long after = min_t(unsigned long, (vma_end - state->ip) / 4, 7);
+	unsigned int n = before + after, ip_idx = before, i, k;
+	__le32 raw[12];
+	u32 insns[12];
+
+	if (!after || n < 4)
+		return -ENOENT;
+
+	if (copy_from_user(raw, (const void __user *)(state->ip - before * 4),
+			   n * sizeof(raw[0])))
+		return -ENOENT;
+
+	for (i = 0; i < n; i++)
+		insns[i] = le32_to_cpu(raw[i]);
+
+	for (k = 0; k + 3 < n; k++) {
+		unsigned int start, end;
+		bool is_plt0;
+
+		/* adrp x16, #page; ldr x17, [x16, #off]; add x16, x16, #off */
+		if ((insns[k] & 0x9f00001fU) != 0x90000010U ||
+		    (insns[k + 1] & 0xffc003ffU) != 0xf9400211U ||
+		    (insns[k + 2] & 0xffc003ffU) != 0x91000210U)
+			continue;
+		if ((((insns[k + 1] >> 10) & 0xfffU) << 3) !=
+		    ((insns[k + 2] >> 10) & 0xfffU))
+			continue;
+
+		if (insns[k + 3] == A64_INSN_BR_X17)
+			end = k + 3;
+		else if (k + 4 < n && insns[k + 3] == A64_INSN_AUTIA1716 &&
+			 insns[k + 4] == A64_INSN_BR_X17)
+			end = k + 4;
+		else
+			continue;
+
+		is_plt0 = k > 0 && insns[k - 1] == A64_INSN_STP_X16_X30;
+		if (is_plt0)
+			start = (k >= 2 && insns[k - 2] == A64_INSN_BTI_C) ?
+				k - 2 : k - 1;
+		else
+			start = (k > 0 && insns[k - 1] == A64_INSN_BTI_C) ?
+				k - 1 : k;
+
+		if (ip_idx < start || ip_idx > end)
+			continue;
+
+		if (is_plt0 && ip_idx >= k) {
+			*out_frame = (struct unwind_user_frame){
+				.cfa_rule	= UNWIND_USER_CFA_SP,
+				.cfa_off	= 16,
+				.sp_rule	= UNWIND_USER_REG_SAME,
+				.ra_rule	= UNWIND_USER_REG_OFFSET,
+				.ra_off		= -8,
+				.fp_rule	= UNWIND_USER_REG_SAME,
+			};
+		} else {
+			*out_frame = (struct unwind_user_frame){
+				.cfa_rule	= UNWIND_USER_CFA_SP,
+				.cfa_off	= 0,
+				.sp_rule	= UNWIND_USER_REG_SAME,
+				.ra_rule	= UNWIND_USER_REG_SAME,
+				.fp_rule	= UNWIND_USER_REG_SAME,
+			};
+		}
+		return 0;
+	}
+
+	return -ENOENT;
+}
+
+#ifdef CONFIG_COMPAT
+static int arm64_plt_frame_32(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	unsigned long before, after;
+	unsigned int n, ip_idx, i, k;
+	__le32 raw[7];
+	u32 insns[7];
+
+	if (state->topmost && compat_thumb_mode(task_pt_regs(current)))
+		return -ENOENT;
+
+	before = min_t(unsigned long, (state->ip - vma_start) / 4, 3);
+	after = min_t(unsigned long, (vma_end - state->ip) / 4, 4);
+	n = before + after;
+	ip_idx = before;
+	if (!after || n < 3)
+		return -ENOENT;
+
+	if (copy_from_user(raw, (const void __user *)(state->ip - before * 4),
+			   n * sizeof(raw[0])))
+		return -ENOENT;
+
+	for (i = 0; i < n; i++)
+		insns[i] = le32_to_cpu(raw[i]);
+
+	/* .plt0: str lr, [sp, #-4]!; add lr, pc, #; add lr, lr, #; ldr pc, [lr, #]! */
+	for (k = 0; k + 3 < n; k++) {
+		if (ip_idx < k || ip_idx > k + 3)
+			continue;
+		if (insns[k] != 0xe52de004U ||
+		    (insns[k + 1] & 0xfffff000U) != 0xe28fe000U ||
+		    (insns[k + 2] & 0xfffff000U) != 0xe28ee000U ||
+		    (insns[k + 3] & 0xfffff000U) != 0xe5bef000U)
+			continue;
+
+		*out_frame = (struct unwind_user_frame){
+			.cfa_rule	= UNWIND_USER_CFA_SP,
+			.cfa_off	= ip_idx > k ? 4 : 0,
+			.sp_rule	= UNWIND_USER_REG_SAME,
+			.ra_rule	= ip_idx > k ? UNWIND_USER_REG_OFFSET :
+						       UNWIND_USER_REG_SAME,
+			.ra_off		= ip_idx > k ? -4 : 0,
+			.fp_rule	= UNWIND_USER_REG_SAME,
+		};
+		return 0;
+	}
+
+	/* .plt: add r12, pc, #; add r12, r12, #; ldr pc, [r12, #]! */
+	for (k = 0; k + 2 < n; k++) {
+		if (ip_idx < k || ip_idx > k + 2)
+			continue;
+		if ((insns[k] & 0xfffff000U) != 0xe28fc000U ||
+		    (insns[k + 1] & 0xfffff000U) != 0xe28cc000U ||
+		    (insns[k + 2] & 0xfffff000U) != 0xe5bcf000U)
+			continue;
+
+		*out_frame = (struct unwind_user_frame){
+			.cfa_rule	= UNWIND_USER_CFA_SP,
+			.cfa_off	= 0,
+			.sp_rule	= UNWIND_USER_REG_SAME,
+			.ra_rule	= UNWIND_USER_REG_SAME,
+			.fp_rule	= UNWIND_USER_REG_SAME,
+		};
+		return 0;
+	}
+
+	return -ENOENT;
+}
+#else
+static int arm64_plt_frame_32(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	return -ENOENT;
+}
+#endif
+
+/**
+ * unwind_user_cfi_plt_frame() - Match AArch64/AArch32 PLT stubs lacking CFI
+ * @state: Current user unwind state (topmost or signal-interrupted).
+ * @vma_start: Start address of the executable ELF VMA containing @state->ip.
+ * @vma_end: End address (exclusive) of the executable ELF VMA.
+ * @out_frame: Output frame recovery rule for unwind_user_next_common().
+ *
+ * Recognizes canonical AArch64 .plt0 / .plt stubs (including BTI and PAC-PLT
+ * variants) and AArch32 compat ARM .plt0 / .plt stubs emitted without
+ * .eh_frame FDEs by linkers such as ld.lld.
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	if (!state->sp_valid || state->ip < vma_start ||
+	    state->ip >= vma_end || (state->ip & 3))
+		return -ENOENT;
+
+	if (state->ws == 8)
+		return arm64_plt_frame_64(state, vma_start, vma_end, out_frame);
+	if (state->ws == 4)
+		return arm64_plt_frame_32(state, vma_start, vma_end, out_frame);
+
+	return -ENOENT;
+}
+#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
index 50596dab23f9..18e9e9d82b13 100644
--- a/arch/arm64/kernel/vdso.c
+++ b/arch/arm64/kernel/vdso.c
@@ -59,7 +59,7 @@ static struct vdso_abi_info vdso_info[] __ro_after_init = {
 static int vdso_mremap(const struct vm_special_mapping *sm,
 		struct vm_area_struct *new_vma)
 {
-	current->mm->context.vdso = (void *)new_vma->vm_start;
+	WRITE_ONCE(current->mm->context.vdso, (void *)new_vma->vm_start);
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

