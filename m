Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291419;
	b=LAfZCK6unSQYEvROuUpJ/7jAhm91il6qMz8Wpx+BB2BDZ6YLIwdL88qiRzS/AzAEZO8y
	 Cy/ByfVcQD1uLcjt1O+HHrXfMO+U0/n7M82cZqYZDPqbbhFJV29s0uqac6mGsQ3hz+loI
	 PRCXsP0p8QviRynIM3cFMyhLwyzxOOZjTxjWj6iipBlW06bI/KTOVHKVqz0csO2jc1rKI
	 /7+y8fHCBCFN1hCH9uTDMiOgmvcjoCzRErqOFjpVJKqOs/vyHZHEU9YrBnchc4H1X5LKF
	 76u4nkBnaQVGEMrw61ZCRmnzkQG5lOaulifG4qyq31KNDH02tQHQvkp72Sj0slX92KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=L8juKfG219mW0XBZLYBsvbiHOEfwxISTLVgTAljWT3c=;
	b=ku8pifdrCZY4TJ9BN9Ill4q93mSmELPXwmzCv5VDd9oXU4bcGbDyL4OOfHK/BL5KDHQS
	 mkTwkuFuje3pLQB2U87+8YXMfNN1ZI/sI/Df08z6E3zpKLI78WN1qpfbcu/1+iom6Ddci
	 SsFEGcoe5tLjFBjCs2SmNvX6yhAoEwofADsaiIsWDwbyuudSvjo3LirDXEjZEk556dCZR
	 N73Twyd4sHqvqsd2EjMgniyd8F8ECWViGWhlCmcpTz25tyq7aPEQDC6NWBWFrGfemHo4m
	 pYwgNkh49kUNdDZ6rO260ssDPPOweRfXQXVAuw3wfDQytDSnmX6dmK/ij4OHrVppgEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=leKjXtw9;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24736606A68F
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 23:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24736606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=leKjXtw9
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so169721eec.1
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 15:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291418; x=1797896218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8juKfG219mW0XBZLYBsvbiHOEfwxISTLVgTAljWT3c=;
        b=leKjXtw9c9cV3FB2kVbkwV/r17Wfaqs3O8sk3m6r6v3/ttEtSn6FIMpXc4N0sx5MTZ
         Twy7pHYlrGg7hkMoM7KGl3BOVYzOKldGQrbEMSyDSuU1jmKiKKwIXgjwG5d3sQNZxTMa
         l7+XiopFA9DZtNlsGBU039tU4EaisqoRk8/T62+MdePAch2aGmlrKfz0vMWHyKQCmMt1
         x+DoGmvQlwDrIKfRSb8giYTjUxeUOu6Uxv0V5r1SIDCpgyZu27hq0aYfFoYKa9zhlE8h
         DLb/fxfvfoerPgogW45NvFc6xMFWyx7MzbFljmOwqJWDY5oD0eKExe1R3szoztlKyPIg
         VNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291418; x=1797896218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8juKfG219mW0XBZLYBsvbiHOEfwxISTLVgTAljWT3c=;
        b=Wd3wkVJx4k766y3UpZYkeSDim1djlGUOW+stjSugewIgyI13BByP7e+fT9MrIRmMk7
         U1hCJrblhFfrJ6DZRBosqwm4yCUSNoLC070jpEe/pWNQzpERZK5UAAzovr2bqYutslas
         4ZdDq1Xy420sR1iZ3wR+y9/OhmiirSyt7n4ZT57FuspIIXUpsdl3t6Xfn/BJL4+Zw9D3
         41WWM48/s1m39bJYaKM9YDTeB6SqSYIB1Ss7haEq8jxXophGtMqFIjAldV7n8YQ/1Eu/
         avfFPZ+9Nj5y24B7850r9xc0Wz0enrj6hlZjTnKiVo30Igs5AVWJXtJqWxaQ58sZELlX
         MaNg==
X-Forwarded-Encrypted: i=1; AL+hErHj8g/Bfm9HhYss1VaOhUcPUyz1+P6VY9wtHGro4IkPRB9/k/PGpxt406EIlXaJsFod6h9Z5K8spTLx@vger.kernel.org
X-Gm-Message-State: APuU4Z8lqOXofWjw//Z3jX+fUarveQKSTtrXrYj4o3ePuzdYXwtkVSfh
	UReDSjMmhJr7T8zv0aJM18bcggwwVjeXhYDbyxQDkLElyM1sQP7VXigmUC9EMQiPyQl1GTBZ0NK
	pd1VuaqO9Kw==
X-Received: from dycmb9-n2.prod.google.com ([2002:a05:693c:20c9:20b0:387:48a0:a074])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c95:b0:387:702a:f166
 with SMTP id 5a478bee46e88-389fc949f5amr8347461eec.18.1797291417714; Mon, 14
 Dec 2026 15:36:57 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:19 -0800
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
Message-ID: <20261214233628.2800829-7-irogers@google.com>
Subject: [RFC PATCH v4 06/15] x86: unwind_user: Support Minimal DWARF CFI user unwinding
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

Provide unwind_user_cfi_arch() in arch/x86/include/asm/unwind_user.h for
both 64-bit x86-64 (%rsp=7, %rbp=6, %rip=16) and 32-bit IA-32 compat
(%esp=4, %ebp=5, %eip=8) user tasks, select HAVE_UNWIND_USER_CFI on
X86_64, and implement unwind_user_cfi_plt_frame() in
arch/x86/kernel/stacktrace.c to recognize canonical 64-bit and 32-bit
.plt0, lazy .plt, CET/IBT .plt and .plt.sec, and .plt.got stubs lacking
linker-synthesized .eh_frame FDEs (e.g. ld.lld).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/x86/Kconfig                   |   1 +
 arch/x86/include/asm/unwind_user.h |  40 +++++++++
 arch/x86/kernel/stacktrace.c       | 125 +++++++++++++++++++++++++++++
 3 files changed, 166 insertions(+)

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
index 165f5e250168..e803b131702e 100644
--- a/arch/x86/include/asm/unwind_user.h
+++ b/arch/x86/include/asm/unwind_user.h
@@ -4,6 +4,8 @@
 
 #ifdef CONFIG_UNWIND_USER
 
+#include <linux/unwind_dwarf_cfi.h>
+#include <linux/unwind_user_types.h>
 #include <asm/ptrace.h>
 #include <asm/uprobes.h>
 
@@ -15,6 +17,44 @@ static inline int unwind_user_word_size(struct pt_regs *regs)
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
+#ifdef CONFIG_HAVE_UNWIND_USER_CFI
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame);
+#define unwind_user_cfi_plt_frame unwind_user_cfi_plt_frame
+#endif
+
 #endif /* CONFIG_UNWIND_USER */
 
 #ifdef CONFIG_HAVE_UNWIND_USER_FP
diff --git a/arch/x86/kernel/stacktrace.c b/arch/x86/kernel/stacktrace.c
index 9412ac4ddf46..0e3acbf218e8 100644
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
 
@@ -127,3 +129,126 @@ void arch_stack_walk_user(stack_trace_consume_fn consume_entry, void *cookie,
 	}
 }
 
+#if defined(CONFIG_UNWIND_USER) && defined(CONFIG_HAVE_UNWIND_USER_CFI)
+static bool x86_plt_is_jmp_got(const u8 *p, bool is_64)
+{
+	return p[0] == 0xff && (p[1] == 0x25 || (!is_64 && p[1] == 0xa3));
+}
+
+static bool x86_plt_is_endbr(const u8 *p, bool is_64)
+{
+	return p[0] == 0xf3 && p[1] == 0x0f && p[2] == 0x1e &&
+	       p[3] == (is_64 ? 0xfa : 0xfb);
+}
+
+static bool x86_plt_is_pad(u8 b)
+{
+	return b == 0x66 || b == 0x90 || b == 0x0f || b == 0xcc;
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
+ * synthesized .eh_frame FDEs.
+ *
+ * Return: 0 on match, or -ENOENT if @state->ip is not a recognized PLT stub.
+ */
+int unwind_user_cfi_plt_frame(struct unwind_user_state *state,
+			      unsigned long vma_start, unsigned long vma_end,
+			      struct unwind_user_frame *out_frame)
+{
+	unsigned long base;
+	unsigned int ws = state->ws;
+	unsigned int off;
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
+	 * .plt0: pushq GOT+8(%rip); jmpq *GOT+16(%rip) (64-bit / non-PIC 32-bit)
+	 * or pushl 4(%ebx); jmpl *8(%ebx) (PIC 32-bit).
+	 */
+	if ((code[0] == 0xff && code[1] == 0x35 &&
+	     code[6] == 0xff && code[7] == 0x25 &&
+	     get_unaligned_le32(&code[8]) ==
+	     get_unaligned_le32(&code[2]) + (is_64 ? 2U : 4U)) ||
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
+		   code[6] == 0x68 && code[11] == 0xe9 &&
+		   (s32)get_unaligned_le32(&code[12]) < 0) {
+		/* Standard lazy .plt: jmp *got; push $idx; jmp .plt0 */
+		if (off == 0 || off == 6)
+			cfa_off = ws;
+		else if (off == 11)
+			cfa_off = 2 * ws;
+		else
+			return -ENOENT;
+	} else if (x86_plt_is_endbr(&code[0], is_64) &&
+		   code[4] == 0x68 && code[9] == 0xe9 &&
+		   (s32)get_unaligned_le32(&code[10]) < 0) {
+		/* CET/IBT lazy .plt: endbr; push $idx; jmp .plt0 */
+		if (off == 0 || off == 4)
+			cfa_off = ws;
+		else if (off == 9)
+			cfa_off = 2 * ws;
+		else
+			return -ENOENT;
+	} else if (x86_plt_is_endbr(&code[0], is_64) &&
+		   x86_plt_is_jmp_got(&code[4], is_64)) {
+		/* CET/IBT .plt.sec or .plt.got: endbr; jmp *got */
+		if (off == 0 || off == 4)
+			cfa_off = ws;
+		else
+			return -ENOENT;
+	} else {
+		/* Non-CET 8-byte aligned .plt.got: jmp *got + NOP/INT3 pad */
+		unsigned int half = off & 8;
+		const u8 *p = code + half;
+
+		if (off != half || !x86_plt_is_jmp_got(p, is_64) ||
+		    !x86_plt_is_pad(p[6]))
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
+#endif /* CONFIG_UNWIND_USER && CONFIG_HAVE_UNWIND_USER_CFI */
+
-- 
2.56.1.987.g2ec0ab4260-goog

