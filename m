Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611111;
	b=EWVBAbzTz/jJn2HlE0KgyHA2WpBWtdOXTyP9eteMhobbnwYTmp3IbO2qS4iuYSHe7+xJ
	 PkgE+MXjL72N653GZUqlPxxkpDf5llDDZTREpGBL96y8aobfosl1M1ZX9xOEodr5SlJoy
	 10k9f8VMVZzcVS48rcFQBCXpgQOuT0FN/3hMqn6YDxC/Xy6HywOKVnyLbiOqnpHZxJlpd
	 wx13uM9zLkbZaifWCTKIQnx8oNfKH/zv4ErYEnf7sUHLt/3t17zHP8byOG0cqJHLla98f
	 AU1NEHl8fpX6iV93Xz0aFOc9NNfG6g2aghbWx+8rwMde1Ot6pxFjGwLA67e4a3exLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
	b=VvwbDjfZ3pibgYei0go7lA39SN+Twm9+qVyRdxVcMTxcFuqVGxTNlMWN9eIL0eT3qgFn
	 k3O970nTLq+kBhehuy+Ce/7ROa9C/EAdRpo+mojQmvtLNQCPy6UwckCf7LkYLu9NUgYCb
	 z2GJ6mAnX3opBIW2svASx7vkFyXriQCd+17uwhZ1Ku2xMXq+bfusPq2fn2VD/bCIkxEuU
	 J4PciX3w1kcUh9iNJlzw2ZGCCA+dUtqTLcFgN5SeHQkRAK35hWr3g9a3sxcQKRcqUTaAg
	 7MUvMlwppbkOm8nX+L9vMhJrxq79rNgZZmPqAyngwG47kmzfX4RkkOz4ytYQQnAydEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lbgWkKes;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289F4606A330
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lbgWkKes
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so4629047eec.0
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611110; x=1797215910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=lbgWkKes00h8UiQftJiuxpMbwrd/21nQE0qZShxaY4OLeG76GzfEr2LhQfXdO48neM
         Mp88kd7b5eKB4fa9ggydXLrsj4ZJUpYmgx3dwwF8zF+DwLnIS2+Azk0T7CACO/2vRe0p
         VWGVcfpxgebuI+0aqkuUM5hQEKPHd+08C7MB96v2og83XjBstpCvD4C8kpwTzkM4cRYN
         KwsdDzN8dd0+nCv6sMfGOqXffYlfRMQF4/HRtECnvhsalQk5jzoobo1DQHdXOqoU4dMe
         snChdjzpUkgK6/X59OpdmrRp6fx696c3+1zGNrmaBk+7YW3tVQ2P2jyWIdtRKUtXDjT3
         /iig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611110; x=1797215910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=URH20rgKZ6iUYRoP9NjEUX7ABKyYirYoTvC4qiPPPa5JIXUxO6q8guhmKwPyHHIjz0
         oKmAR5s61xCgI7hAwHLlIbgFyrkCCY1Y1S3NfzDbzosI5X/UDmeEsbcX/KfRrm8nrVAX
         wa7i/FINBHnZe4O8aidNZm+MMRAqLOTo2ZFu8qmhaw/nqTP1BisCxYeMsGQ9yk6QlG9+
         3AIIK50WyO5XU7pTyecEIS25+tmxbsTOiueM4pVaj2V+u96FP4u0Bn7Eso9FWSk54Lbo
         NZG+XmGth4gUij/fZYs54WFblNemrVzmMXPdhSj9fNR2ooRlMHCO70H6p27/pgT3q+5D
         2/6g==
X-Forwarded-Encrypted: i=1; AL+hErECq/hzgtMUEBAF1FSkBb7iNsdBcKCVIBn0WZHzKATFugI0zXCeavjKhij/7eynCOlw8rc0r/0KqTzZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5nx1pfSxN65p3jXKAn1ZtCS7uOWDyEK736LzdzELuN8V1wIqn
	fZDnmtfdgIlEOQYjjZl9rtmKkp4KeF4S8nwZJwPeCl6MYEzI6kZ6phuKRkVEh8OuQFg=
X-Gm-Gg: AZFdTZeRWPGAKQN18rImiV4mjsvv2sr69zfw7XU4G9Es4svFR59PtUx1Sab6mMcVoH0
	31XCoDDrfnrUgB0GKGIXvR/birpjiA68SmJKAKbY0EqlGo3Yp5FlKRC984Djf/z9GIunooed6mt
	qKPrKFdA2SjL+Z01po/Ff7zNkugzhIUwjnVQFSOZUzsfeyLTinK5GsDB03ftTqWAhAaE+eBEtKA
	hKO+y1h2tDxP+PsauwwjEJQ63hr1fIxqft5mS81dc1AFUqPzl+YplfLfARmYX/sFwyhBbDGCPSO
	Gypm0Yh9UZS1nxZ5Ueu8HVcSXtEISf+1XaYC/OCBA2AqOf/ZYCo/tdMOwFUZjFts9w5ImSJXHpi
	KTqhnsd8BRo+jbpQrwxdlW2K0mSA+UbKTJ7p8JDg2INM5Qf2PXgQLB6/ahI4ZAszhJDOa6KbCMG
	ODPuUCRqGfOGoTMGmL2udCQgm4tqJuDaNRbUq+NSfvGWJSDUn5AWwe7aRtJ2pc275CKG+lqcJYd
	zGnb7KNiNc8vUFei7oJEdWjSDhSzyy0bNosmkeZW3xYfNCfkaoU0j4sBZXVjlFMjpo2CA6QKPDp
	NAH/YJe2e/SzkOkS2sJmThMwgOJEST34zyfKvszFOA9MWV3aIFCTY+h0zRUdJNQG9TP9
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr9999566eec.8.1796611109899;
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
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
Subject: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:46 +0800
Message-Id: <20261207023553.4591-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 134 ++++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 008533fba57ff..5f5ea62566350 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
@@ -57,6 +60,137 @@
 #define __PCPU_GPRS_END(gprs)						\
 	REG_S " zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define __PCPU_8_16_LRSC_CONTEXT(sz, pcp, mask_type)			\
+	const unsigned long __pcpu_addr = (__force unsigned long)(pcp);	\
+	const unsigned long shift = (__pcpu_addr & 0x3) * BITS_PER_BYTE;\
+	const mask_type field_mask = GENMASK((sz) - 1, 0),		\
+			mask = field_mask << shift;			\
+	void __percpu *pcp32 = (void __percpu *)(__pcpu_addr & ~0x3UL)
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option arch, +" isa "\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		".option push\n"					\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		".option pop\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* The body begins with LR and may branch to 1 to skip SC. */
+#define __PERCPU_8_16_LRSC(body, ret_arg, tmp_arg, pcp_arg, ...)	\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		"0:\n"							\
+		body							\
+		"sc.w %[tmp], %[tmp], 0(%[addr])\n"			\
+		"bnez %[tmp], 0b\n"					\
+		"1:\n"							\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg), [tmp] "=&r" (tmp_arg)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), __VA_ARGS__			\
+		: "memory");						\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 val_trunc = val & field_mask;				\
+	u32 field, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[tmp], 0(%[addr])\n"			\
+		"and %[ret], %[tmp], %[mask]\n"				\
+		"srl %[ret], %[ret], %[shift]\n"			\
+		#name " %[ret], %[ret], %[val]\n"			\
+		"and %[ret], %[ret], %[field_mask]\n"			\
+		"sll %[ret], %[ret], %[shift]\n"			\
+		"and %[tmp], %[tmp], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[ret]\n",				\
+		field, tmp, pcp32,					\
+		[mask] "r" (mask), [shift] "r" (shift),			\
+		[val] "r" (val_trunc), [field_mask] "r" (field_mask),	\
+		[inv_mask] "r" (~mask));				\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, val)						\
+({									\
+	(void)op(&(pcp), (__force unsigned long)(val));			\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PERCPU_8_16_OP_CASE
+#undef __PCPU_8_16_LRSC_CONTEXT
+#undef __PCPU_OP_CONTEXT
+#undef __PERCPU_8_16_LRSC
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

