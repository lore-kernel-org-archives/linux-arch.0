Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486438;
	b=QuVZiE1jxQ4Mb+TbXzAeYAsoDtc+mYxhcUToLAXtVxx+Cx02WYfSHha4KEeYWLotKX/p
	 bl/rH/ivTaK8/lUk+ZVfThfc9Zn5idprxmw+SscRwYBj0JwJ9oVOpa2sO207/PJGQgSBq
	 rVIanugzVY73ukQN69xpSIJS7T6kCpwbPwFAFNrOsDWXubJ09c7AFomEFL9Cwa4arNEqI
	 GC3o33NVEVy5s2lP1I8Oh2ZvYG0B7UU4O/yqGK2G0LKejgPo1ETdlVcmK077yEqD3IOPH
	 SxNWxYCI9S4QqbZiUXq656TA3mG10goiOp1uxXPoFpjiADZXPQKoxblb4ZEkianxRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=;
	b=DPETImjteqmYLGyopu4g9E79ZLcYck9g44am75OhTE9q3AkzbLCIQJLV1wa6w7kRK/bd
	 wMHD2BzajeXYgtJDjbTHmFrIWhumaiygY533gVwXtNYxSDouWhplVUyRNUbDbjiCJt5ZA
	 HIplg9khPD082MIFCMo4uB1NLjZPYn4nE12nvrnLa6YtzdNOQLkC2yzC2LeW8k0tTFG4a
	 vEYooPC9FDi/v1PMMXHh36ANnPRHaNlLAFoFXvTNw2OlKQejXyyUSK0hOsX1jvPTnGl6N
	 jCdXtGaScrXULU8v8M2Z2vgcZM510pSdw+yCDXHg+KgdaQtLP1xzaCj5cTeS4Xe+2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=msRBwlI7;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B960E606A320
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B960E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=msRBwlI7
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so1038370c88.1
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 21:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486437; x=1798091237; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=;
        b=msRBwlI7L52Z1gtMGyHr2/ibnpotmmjPZMf1efO2uweupibB0qa+AZd0u7DBMRq718
         v/5BYawPvTqD7JJmAHea5Peb/ybhUce6V2R8qwbsGTAtGDU3raz/PkIY6oq3GUyLJGPw
         E7nEhvVRJjNKdl6xLAhBMsMWjKgRZgnvGXL+6PJVRbOHmVQbiS5hpe8tZWgQqTzwCYlI
         qrJaC8iMPJbaYqkyoJtQmYxJDXFV5CkMFWyCJE33mnYu582gynUEBVvBCfqVPnsi33Er
         8jZugAjs+jRce4e6UMjI1tbJhBb6Vc+btoScAv6pUEZpZtk8tF0dvpkFlHypy87GAedI
         7IgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486437; x=1798091237;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RylcMsiXqfxmT4IyxT2FQqOWoas0sprVCmgHfuGIF1I=;
        b=VG6i3jCknJa4Tb2p/xOZ5HJRv9kfUjK9w2YJDjcCT6ZJMklWn/JXnNrJpxcKyJJJkv
         HpoFKTBeUiDpZcayoQrQ5dRrHe4fz5+J6TSxoJgU7R6DesgWMZp3lhS6YKyV6lhHr+fd
         s4bX15CXH8lzNLvmwlBaJ7Lr6mzvG27bMPjizxZGfGEZYP387aU3G8qkZ61A7snN2KL3
         iJ38EHdEzlIEAy9pGwrHfIx1BYqUAzzMdyzvcC41FTeCeCbt6OFF+ZAlZoXWy7y58afw
         pCyxnb81NVG8TbQRC1MghgQnG+UnW5/omJlmisKxL+gPeVpYqkAThX+RD8qW3reDfaGq
         rC+Q==
X-Forwarded-Encrypted: i=1; AL+hErGVrC5GSOUuinUyp1lBUDCxe6XNuo89qgKRk+tgRM4wYwlQZUcXh7dTl4cWY6NoShZMQUuS8zyc+74F@vger.kernel.org
X-Gm-Message-State: AB4q+uEfSxS5VfpBgMRGNERoTgy4D1LnTDa1eD9DhUz+H+/Aiib82CRq
	Rt23CqyTllYnutD+X2zh14nYmFXiTotQxtQAYMZnM7xNGq+y6bEFEWkm/dK42SDlrJalnMftXS/
	20U81sPmSDw==
X-Received: from dli21-n1.prod.google.com ([2002:a05:7022:295:10b0:1a0:a0b4:204c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:695f:20b0:1b7:8522:1de9
 with SMTP id a92af1059eb24-1bc0a40d5efmr702498c88.7.1797486436401; Wed, 16
 Dec 2026 21:47:16 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:23 -0800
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
Message-ID: <20261217054630.1711222-9-irogers@google.com>
Subject: [RFC PATCH v6 08/15] riscv: unwind_user: Support Minimal DWARF CFI
 and FP user unwinding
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

Wire up CONFIG_HAVE_UNWIND_USER_CFI and CONFIG_HAVE_UNWIND_USER_FP on
MMU-enabled RISC-V kernels by adding arch/riscv/include/asm/unwind_user.h
and unwind_user_sigreturn():

 - Define DWARF CFI register mappings for RV64 and RV32/compat user
   tasks (sp=2, fp/s0=8, ra=1).
 - Provide unwind_user_link_register() reading regs->ra for leaf-frame
   unwinding and ARCH_INIT_USER_FP_FRAME matching the RISC-V psABI
   frame layout (CFA = s0, RA at s0 - ws, saved s0 at s0 - 2*ws).
 - Implement unwind_user_sigreturn() (and compat_unwind_user_sigreturn())
   to validate the user rt_sigframe via access_ok() and recover pc, ra,
   sp, and s0 from rt_sigframe.uc.uc_mcontext.sc_regs across
   __vdso_rt_sigreturn (whose vDSO FDE omits register rules so libgcc
   takes its instruction-matching sigcontext fallback), handling
   sigret + 4 on topmost and nested signal frames, reading
   mm->context.vdso once via READ_ONCE() paired with WRITE_ONCE() in
   vdso_mremap(), and setting state->done on sigframe recovery failure
   so unwinding terminates cleanly instead of self-stepping through the
   empty vDSO FDE.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/riscv/Kconfig                   |  2 +
 arch/riscv/include/asm/signal32.h    |  9 +++
 arch/riscv/include/asm/unwind_user.h | 85 ++++++++++++++++++++++++++++
 arch/riscv/kernel/compat_signal.c    | 59 +++++++++++++++++++
 arch/riscv/kernel/signal.c           | 71 +++++++++++++++++++++++
 arch/riscv/kernel/vdso.c             |  2 +-
 6 files changed, 227 insertions(+), 1 deletion(-)
 create mode 100644 arch/riscv/include/asm/unwind_user.h

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..8f3149b2b1d7 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -202,6 +202,8 @@ config RISCV
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
 	select HAVE_STACKPROTECTOR
 	select HAVE_SYSCALL_TRACEPOINTS
+	select HAVE_UNWIND_USER_CFI if MMU
+	select HAVE_UNWIND_USER_FP if MMU
 	select HOTPLUG_PARALLEL if HOTPLUG_CPU
 	select IRQ_DOMAIN
 	select IRQ_FORCED_THREADING
diff --git a/arch/riscv/include/asm/signal32.h b/arch/riscv/include/asm/signal32.h
index 96dc56932e76..c1cbcb681aa7 100644
--- a/arch/riscv/include/asm/signal32.h
+++ b/arch/riscv/include/asm/signal32.h
@@ -3,9 +3,12 @@
 #ifndef __ASM_SIGNAL32_H
 #define __ASM_SIGNAL32_H
 
+struct unwind_user_state;
+
 #if IS_ENABLED(CONFIG_COMPAT)
 int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 			  struct pt_regs *regs);
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state);
 #else
 static inline
 int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
@@ -13,6 +16,12 @@ int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 {
 	return -1;
 }
+
+static inline
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	return false;
+}
 #endif
 
 #endif
diff --git a/arch/riscv/include/asm/unwind_user.h b/arch/riscv/include/asm/unwind_user.h
new file mode 100644
index 000000000000..660021ae3aad
--- /dev/null
+++ b/arch/riscv/include/asm/unwind_user.h
@@ -0,0 +1,85 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASM_RISCV_UNWIND_USER_H
+#define _ASM_RISCV_UNWIND_USER_H
+
+#ifdef CONFIG_UNWIND_USER
+
+#include <linux/compat.h>
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
+#include <asm/ptrace.h>
+
+/**
+ * unwind_user_word_size() - Return the user-space word size in bytes on RISC-V
+ * @regs: User-mode register state.
+ *
+ * Return: 4 for RV32 compat user tasks, or sizeof(unsigned long) otherwise.
+ */
+static inline int unwind_user_word_size(struct pt_regs *regs)
+{
+	if (IS_ENABLED(CONFIG_COMPAT) && is_compat_task())
+		return 4;
+	return sizeof(unsigned long);
+}
+
+/**
+ * unwind_user_link_register() - Fetch the user link register (ra/x1) from @regs
+ * @regs: User-mode register state.
+ * @ra: Output link register value.
+ *
+ * Return: Always true on RISC-V.
+ */
+static inline bool unwind_user_link_register(struct pt_regs *regs,
+					     unsigned long *ra)
+{
+	*ra = regs->ra;
+	return true;
+}
+
+#define unwind_user_link_register unwind_user_link_register
+
+/**
+ * unwind_user_cfi_arch() - Populate RISC-V DWARF register numbers
+ * @ws: User word size in bytes (4 for RV32, 8 for RV64).
+ * @arch: Output DWARF CFI architecture descriptor.
+ *
+ * Return: true if @ws is 4 or 8, false otherwise.
+ */
+static inline bool unwind_user_cfi_arch(unsigned int ws,
+					struct dwarf_cfi_arch *arch)
+{
+	if (ws == 8 || ws == 4) {
+		*arch = (struct dwarf_cfi_arch){
+			.ws	= (u8)ws,
+			.sp_reg	= 2,	/* sp (x2) */
+			.fp_reg	= 8,	/* s0/fp (x8) */
+			.ra_reg	= 1,	/* ra (x1) */
+		};
+		return true;
+	}
+	return false;
+}
+
+bool unwind_user_sigreturn(struct unwind_user_state *state);
+#define unwind_user_sigreturn unwind_user_sigreturn
+
+#endif /* CONFIG_UNWIND_USER */
+
+#ifdef CONFIG_HAVE_UNWIND_USER_FP
+
+/*
+ * Standard RISC-V psABI frame record stores {saved_s0, saved_ra} at
+ * [s0 - 2 * ws, s0), with s0 pointing to the caller's stack pointer (CFA).
+ */
+#define ARCH_INIT_USER_FP_FRAME(ws)			\
+	.cfa_rule	= UNWIND_USER_CFA_FP,		\
+	.cfa_off	=  0,				\
+	.sp_rule	= UNWIND_USER_REG_SAME,		\
+	.ra_rule	= UNWIND_USER_REG_OFFSET,	\
+	.ra_off		= -1 * (ws),			\
+	.fp_rule	= UNWIND_USER_REG_OFFSET,	\
+	.fp_off		= -2 * (ws),
+
+#endif /* CONFIG_HAVE_UNWIND_USER_FP */
+
+#endif /* _ASM_RISCV_UNWIND_USER_H */
diff --git a/arch/riscv/kernel/compat_signal.c b/arch/riscv/kernel/compat_signal.c
index cf3eb33a11e4..e8518582a994 100644
--- a/arch/riscv/kernel/compat_signal.c
+++ b/arch/riscv/kernel/compat_signal.c
@@ -5,6 +5,7 @@
 #include <linux/uaccess.h>
 #include <linux/syscalls.h>
 #include <linux/linkage.h>
+#include <linux/unwind_user.h>
 
 #include <asm/csr.h>
 #include <asm/signal32.h>
@@ -243,3 +244,61 @@ int compat_setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 
 	return 0;
 }
+
+#ifdef CONFIG_UNWIND_USER
+/**
+ * compat_unwind_user_sigreturn() - Unwind an RV32 compat vDSO rt_sigreturn frame
+ * @state: Current user unwind state.
+ *
+ * Return: true if @state was at the compat vDSO __vdso_rt_sigreturn trampoline
+ * and advanced to the interrupted 32-bit user context, false otherwise.
+ */
+bool compat_unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	struct mm_struct *mm = current->mm;
+	struct compat_rt_sigframe __user *frame;
+	struct compat_user_regs_struct cregs;
+	unsigned long sigret;
+	void *vdso;
+
+	if (!mm)
+		return false;
+
+	vdso = READ_ONCE(mm->context.vdso);
+	if (!vdso)
+		return false;
+
+	sigret = (unsigned long)COMPAT_VDSO_SYMBOL(vdso, rt_sigreturn);
+	if (state->ip != sigret &&
+	    !((state->topmost || state->signal) && state->ip == sigret + 4))
+		return false;
+
+	if (!state->sp_valid || (state->sp & 3UL)) {
+		state->done = true;
+		return false;
+	}
+
+	frame = (struct compat_rt_sigframe __user *)state->sp;
+	if (!access_ok(frame, sizeof(*frame)) ||
+	    copy_from_user(&cregs, &frame->uc.uc_mcontext.sc_regs,
+			   offsetofend(struct compat_user_regs_struct, s0))) {
+		state->done = true;
+		return false;
+	}
+
+	if ((cregs.sp & 3U) || !cregs.pc) {
+		state->done = true;
+		return false;
+	}
+
+	state->ip = cregs.pc;
+	state->ra = cregs.ra;
+	state->sp = cregs.sp;
+	state->fp = cregs.s0;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+#endif
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 6f6f3315bc09..1daf9824e3e8 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -13,6 +13,7 @@
 #include <linux/resume_user_mode.h>
 #include <linux/linkage.h>
 #include <linux/entry-common.h>
+#include <linux/unwind_user.h>
 
 #include <asm/ucontext.h>
 #include <asm/vdso.h>
@@ -589,3 +590,73 @@ bool sigaltstack_size_valid(size_t ss_size)
 	return ss_size > get_rt_frame_size(false);
 }
 #endif /* CONFIG_DYNAMIC_SIGFRAME */
+
+#ifdef CONFIG_UNWIND_USER
+/**
+ * unwind_user_sigreturn() - Unwind a RISC-V rt_sigreturn user signal frame
+ * @state: Current user unwind state.
+ *
+ * __vdso_rt_sigreturn carries an empty .cfi_signal_frame FDE without register
+ * rules so user-space unwinders such as libgcc take their instruction-matching
+ * sigcontext fallback. Recover pc, ra, sp, and s0 directly from
+ * &rt_sigframe.uc.uc_mcontext.sc_regs so interrupted leaf functions,
+ * -fomit-frame-pointer code, and alternate signal stacks unwind cleanly.
+ *
+ * Return: true if @state was at the rt_sigreturn trampoline and advanced to
+ * the interrupted user context, false otherwise.
+ */
+bool unwind_user_sigreturn(struct unwind_user_state *state)
+{
+	struct mm_struct *mm = current->mm;
+	struct rt_sigframe __user *frame;
+	struct user_regs_struct sc_regs;
+	unsigned long sigret;
+	void *vdso;
+
+	if (!mm)
+		return false;
+
+	if (IS_ENABLED(CONFIG_COMPAT) && state->ws == 4)
+		return compat_unwind_user_sigreturn(state);
+
+	if (state->ws != sizeof(unsigned long))
+		return false;
+
+	vdso = READ_ONCE(mm->context.vdso);
+	if (!vdso)
+		return false;
+
+	sigret = (unsigned long)VDSO_SYMBOL(vdso, rt_sigreturn);
+	if (state->ip != sigret &&
+	    !((state->topmost || state->signal) && state->ip == sigret + 4))
+		return false;
+
+	if (!state->sp_valid || (state->sp & (sizeof(unsigned long) - 1))) {
+		state->done = true;
+		return false;
+	}
+
+	frame = (struct rt_sigframe __user *)state->sp;
+	if (!access_ok(frame, sizeof(*frame)) ||
+	    copy_from_user(&sc_regs, &frame->uc.uc_mcontext.sc_regs,
+			   offsetofend(struct user_regs_struct, s0))) {
+		state->done = true;
+		return false;
+	}
+
+	if ((sc_regs.sp & (sizeof(unsigned long) - 1)) || !sc_regs.pc) {
+		state->done = true;
+		return false;
+	}
+
+	state->ip = sc_regs.pc;
+	state->ra = sc_regs.ra;
+	state->sp = sc_regs.sp;
+	state->fp = sc_regs.s0;
+	state->ra_valid = true;
+	state->sp_valid = true;
+	state->signal = true;
+	state->topmost = false;
+	return true;
+}
+#endif
diff --git a/arch/riscv/kernel/vdso.c b/arch/riscv/kernel/vdso.c
index 5666cec180ac..fc942d87934f 100644
--- a/arch/riscv/kernel/vdso.c
+++ b/arch/riscv/kernel/vdso.c
@@ -35,7 +35,7 @@ static struct __vdso_info compat_vdso_info;
 static int vdso_mremap(const struct vm_special_mapping *sm,
 		       struct vm_area_struct *new_vma)
 {
-	current->mm->context.vdso = (void *)new_vma->vm_start;
+	WRITE_ONCE(current->mm->context.vdso, (void *)new_vma->vm_start);
 
 	return 0;
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

