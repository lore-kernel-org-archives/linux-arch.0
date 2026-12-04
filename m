Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374820;
	b=RTYiHPMFB8bEDC9wkR+EcTSI60T7V/Js8va/EZdan3pEmh7C7K01NQgALdGuVNXGvmva
	 GWbqbCfcohXbR80rDRizqzILxVuJDNYUVRBYhjqzmqLSO6gOu7zXzjMv3xP26jd6s2OQn
	 RvkC8ayr4qZF31D3gY8FMwjV+xepXGKpUC3JR58xIBpkaLP1hNMQQZkvVULLZkSGPVMv7
	 hgU4ITMbh7hEFQ4qzSecmygBXH1iOVeQYbEZI8qH3NWjs0Jb71ZHQoCvxICbM8CK3f21/
	 IA3aOSSGo3UdaXEe52HQhgLNnywELHj4R+Tyg+J7tDQ6y+2tFtHwUgFkg2nbuHdMqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
	b=0satXFGZSpOHNTtdwi4gkSoHKUPgpVELe2xKrwCFNNzOyNTwGy5K4oDf7thNv64gISmC
	 QXaIv+iODFdjHkrmAM06jnYI4JSIvWTAvWTwoYDJz2/c+YB2yWU5Nz33x9byG2HVsi00n
	 Wn6TZU+P2hPOiRviynsYpJNrEXHtKSIVMF1QVSqmFJCu+FlcsMfkDuiKiwpVs3CwN0Yx+
	 8LGHwhT+ggau/lJCMercr7n3y67ILu32h5qgOrxP2v/E/NuJ4N6/1rh0lI+ktQMZs2O4I
	 +fXiKnv5N7Udrg3KOSiyYYv5ePahpiyJWn7pKND+ziFoxTS9r9jmBXSBjwzPlUGZweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dxRjNGu8;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E9E606A32C
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E9E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dxRjNGu8
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so405962b3a.1
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374819; x=1796979619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
        b=dxRjNGu8VGxVbwx2Cv5SEt5DJP6p65q5OYYdJJ9wfvSO/u1iuxdwAIWwZU2W1nLGxy
         tCgv0rsJ5CFV0dZp1Td5gkzJY0KGeXKs30dwhP/zlbpVKv12BfjM98znWPxPfdWc9y6v
         xmWd24TpEsFtbv2/zk++QTkZ0/jUuzO5Xbmi9hVWOUL5WNhqUB5jdcQciht74Ig5Vpe7
         f/bLD4743NpA1fEWHJClww7WnbZlWHzengp5cWKHMpe4g7ABKn0J5XqvT3qqaQYdtGxH
         vvknTeYKzmGcIGmFI9N7gpmNXCLHirWrDYz03eQBEdiGAnaBVU54fPXrGqPoZnLY8mfZ
         TSLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374819; x=1796979619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AvBl630/8sl2Im80E0MOnb7vZAmShgROADmxB+RIU3Q=;
        b=U8oI7SSDJ5/Zkf2gTp1/a6D+2d2xQhNkW83t2cbqug2FE/NH5G4Ack22wt8LyHOLPa
         fnRBwZnLbaljuHroIsrJ7GC85/UluO5nnVsrvG7WKwcJt1Sljy33HOHN3j07C6umRO3J
         XDNKr5FL/aepBf6Dum9zj4Eru7foKJB1c2ciqLzhkZyKCMzFTppo9erENyCzZTZDtnAb
         eeuY2+bosaU+OwZq56wtr3KLOsPDanzDWZrOEr6/VQNgKzpHb69ekq3NfPEQXuM22ybF
         3sm6RRssdLceWns0SS0M3TRBCIXGIvwUyCGnz2rGQTssuYQ9snRv4pYNyxLWFz1E06pN
         6SRw==
X-Forwarded-Encrypted: i=1; AL+hErGwV7TZuH9dFqIBwEMOx2s8X3+2HKUT4bdU0Cv8HtIfdoQwbb5uOZbuGlEFAlJBoXU/Rwo/MiUya690@vger.kernel.org
X-Gm-Message-State: APuU4Z9CapnYXTADXoNqnouleYO3uAoyF/pOA81aMi89QoUKzeZ8D/3A
	sggZ0dNDI9BEk2nSkAfcGQnV4yVTcaRbqcWC6yoaQFP50V+VonBoXNMqTXTTke47dAo=
X-Gm-Gg: AZFdTZfzWOP8cFK8nmh6j2tV0iCxOnAiFlXfdKJ599QBNv3bpHEk+++r6WH7RQxyrzN
	RqjPzNvJ3qp5i4EG6m/CYLJ7cFqnQOAbfeDyMBRjn+xRWlQB62U2mrlW5eQj0dzACEYKMN+n9rk
	Z67oMcrKkytEMy0IVp7oW8uWex2lgsmZU+eEkAJstQAKzNaBmIBzItbrtGPM+gbctbsC9JnW5zT
	ODrJ9tBTmNcFDFstl0iBj1h3RD6V9herbGgVb6QmrJS8IfCKufE246cC7M1VeRv8uNpJPHUrZpB
	UwcOJ9IatZxsSPel0agX39PDvGkTGeo5nMRk/nSy4W0WX45mVNAfrgmv8W8FoCGEkZ/kG2Pz1LJ
	0EbHS5ZnuRcbG2kBzktWhuTFfEAjagp0tpSV7bEEP63w2d3V0NT9hJem0J/NXisfv9scyYiM97G
	Pu4DtopsomZQs6m5YRvtnaKt1mUeBfTlni0TX3MKAnsH98B4vp0zTSOAZhXLrRxXJ3ce7A3ITt+
	KjBI0rLfawqpQNyVJu0M+NvJ08iQYr0kNbpIL97O9JMS57sZSy6xbkK0nFsW/4EjMvcSFVjftma
	2nhVVEVQyRQgx0DkpnIABoyUDayPl4eZepjcuWMHKFHLInUa6SA3+GCu8eQwJNzgNSA=
X-Received: by 2002:a17:90b:3a47:b0:3b3:b9e4:e3ed with SMTP id 98e67ed59e1d1-3b5e066f1dfmr1009959a91.63.1796374817592;
        Fri, 04 Dec 2026 01:00:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:17 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:50 +0800
Message-Id: <20261204085859.42277-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Generic this_cpu operations disable preemption or local interrupts to
keep per-CPU accesses on the current CPU. Provide infrastructure for
RISC-V operations to remain preemptible.

Track the registers used for per-CPU address generation so exception
return can repair an interrupted operation after CPU migration.

Preserve this state across exception handlers so handlers can use
per-CPU operations independently. Make the entry/exit protocol available
to NMI-like paths, including SBI Supervisor Software Events.

Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Suggested-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         | 21 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
 arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
 arch/riscv/include/asm/thread_info.h |  3 ++
 arch/riscv/kernel/Makefile           |  6 ++++
 arch/riscv/kernel/asm-offsets.c      |  4 +++
 arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
 arch/riscv/kernel/entry.S            | 17 ++++++++++
 arch/riscv/mm/extable.c              | 18 ----------
 9 files changed, 156 insertions(+), 19 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..6515adb29dc60 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,27 @@
 
 /* Common assembly source macros */
 
+#ifdef CONFIG_SMP
+/*
+ * Save and clear the active per-CPU GPR state on exception entry. Entry
+ * paths which bypass handle_exception, such as SBI Supervisor Software
+ * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
+ */
+.macro pcpu_gprs_entry tsk regs tmp
+	lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
+	REG_S \tmp, PT_PCPU_GPRS(\regs)
+	sh zero, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
+/*
+ * Restore the saved state before resuming the interrupted context. tmp must
+ * contain PT_PCPU_GPRS from the interrupted frame.
+ */
+.macro pcpu_gprs_exit tsk tmp
+	sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+#endif
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index bbb88a42b48f8..4d88c6830a7e5 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,13 +3,61 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
-#endif
+
+#define PCPU_GPR_PCP_SHIFT	0
+#define PCPU_GPR_PCP		GENMASK(4, 0)
+#define PCPU_GPR_OFF_SHIFT	5
+#define PCPU_GPR_OFF		GENMASK(9, 5)
+#define PCPU_GPR_ADDR_SHIFT	10
+#define PCPU_GPR_ADDR		GENMASK(14, 10)
+
+#define __PCPU_GPR_NUM(gpr)	".L__gpr_num_%[" __stringify(gpr) "]"
+
+#define __PCPU_GPRS_VALUE						\
+	"("								\
+		"(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) ") | " \
+		"(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) ") | " \
+		"(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT) ")" \
+	")"
+
+#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
+	".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
+	".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
+	".if ((.L__pcpu_gpr_pcp == .L__pcpu_gpr_off) || " \
+	      "(.L__pcpu_gpr_pcp == .L__pcpu_gpr_addr) || " \
+	      "(.L__pcpu_gpr_off == .L__pcpu_gpr_addr))\n" \
+	".error \"PCPU GPRs overlap\"\n" \
+	".endif\n"
+
+/*
+ * Mark a region where the per-CPU offset and address registers may need to
+ * be rewritten by exception return after migration.  The three registers
+ * must remain distinct for the whole region.
+ */
+#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+	__DEFINE_ASM_GPR_NUMS						\
+	__PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	"li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"	\
+	"sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"	\
+	REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\n" \
+	"add %[" __stringify(addr) "], %[" __stringify(pcp) "], "	\
+	     "%[" __stringify(off) "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	"sh zero, %[" __stringify(gprs) "]\n"
+
+#endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
 
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..338612cb5d28d 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,10 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+#ifdef CONFIG_SMP
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
+#endif
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+#ifdef CONFIG_SMP
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+#endif
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 523e95c1eedb8..4a123d40fbf4d 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -79,6 +79,9 @@ struct thread_info {
 #ifdef CONFIG_RISCV_USER_CFI
 	struct cfi_state	user_cfi_state;
 #endif
+#ifdef CONFIG_SMP
+	unsigned short		pcpu_gprs;
+#endif
 };
 
 #ifdef CONFIG_SHADOW_CALL_STACK
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..1f0639d807f1a 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -3,6 +3,11 @@
 # Makefile for the RISC-V Linux kernel
 #
 
+KASAN_SANITIZE_entry-common.o := n
+UBSAN_SANITIZE_entry-common.o := n
+KCOV_INSTRUMENT_entry-common.o := n
+CFLAGS_entry-common.o += -DDISABLE_BRANCH_PROFILING
+
 CFLAGS_syscall_table.o	+= $(call cc-disable-warning, override-init)
 CFLAGS_compat_syscall_table.o += $(call cc-disable-warning, override-init)
 
@@ -52,6 +57,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-$(CONFIG_SMP) += entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index 50fdfe75eaf78..9cfd0ee8e6316 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -40,6 +40,7 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 #ifdef CONFIG_SMP
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 #endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
@@ -132,6 +133,9 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+#ifdef CONFIG_SMP
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
+#endif
 
 	OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
 
diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry-common.c
new file mode 100644
index 0000000000000..164505962d131
--- /dev/null
+++ b/arch/riscv/kernel/entry-common.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/bitfield.h>
+#include <linux/compiler.h>
+#include <linux/percpu.h>
+
+#include <asm/current.h>
+#include <asm/ptrace.h>
+
+/*
+ * If the interrupted context had an active per-CPU operation, rewrite its
+ * saved offset and address registers for the CPU on which it will resume.
+ */
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
+{
+	unsigned long pcpu_offset = __my_cpu_offset;
+	unsigned long gprs = regs->pcpu_gprs;
+	unsigned long pcp;
+	unsigned int reg_pcp;
+	unsigned int reg_off;
+	unsigned int reg_addr;
+
+	reg_pcp = FIELD_GET(PCPU_GPR_PCP, gprs);
+	reg_off = FIELD_GET(PCPU_GPR_OFF, gprs);
+	reg_addr = FIELD_GET(PCPU_GPR_ADDR, gprs);
+
+	pcp = regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
+	regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
+	regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_offset);
+}
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a7..bb50317deecc5 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+#ifdef CONFIG_SMP
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+	pcpu_gprs_exit tp t0
+.Lpcpu_regs_restored:
+#endif
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
@@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
 	REG_S x3,  PT_GP(sp)
 	REG_S x5,  PT_T0(sp)
 	save_from_x6_to_x31
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
 
 	REG_L s0, TASK_TI_KERNEL_SP(tp)
 	csrr s1, CSR_STATUS
diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
index e252eba55edec..cb64c58148a83 100644
--- a/arch/riscv/mm/extable.c
+++ b/arch/riscv/mm/extable.c
@@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_table_entry *ex,
 	return true;
 }
 
-static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigned int offset)
-{
-	if (unlikely(!offset || offset > MAX_REG_OFFSET))
-		return 0;
-
-	return *(unsigned long *)((unsigned long)regs + offset);
-}
-
-static inline void regs_set_gpr(struct pt_regs *regs, unsigned int offset,
-				unsigned long val)
-{
-	if (unlikely(offset > MAX_REG_OFFSET))
-		return;
-
-	if (offset)
-		*(unsigned long *)((unsigned long)regs + offset) = val;
-}
-
 static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
 					struct pt_regs *regs)
 {
-- 
2.39.5

