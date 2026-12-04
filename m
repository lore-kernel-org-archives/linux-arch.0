Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374836;
	b=KsBxKhIvLQW8gnVpxWf2xA7jMxpx0wAouAKK5AYiONwQI1tWhfizy1wialmborzyE+DK
	 u0si/cmR1a0t1oALRZRk3vIWbUkM+ap8zIahPx/y2FWGzEIQ2qq7ML4KoX1aaC7Fwt2qR
	 FUXysA/fqvWWeDdO8/eLMbMpYi2zH0FwwbE0XVMDBvWd5Xf3PRjVZ918bat+e5mB711vZ
	 dCh/2p8H0Rgt4ulfVqGYysCna6Ju60Fz4JAOeN4SmJs22jtwYQr8gZyvLiND/HXodXzOm
	 lnqdbbC+Hr1xW6cieulQUWOE1zS/boxDfOjLz9snsAu7lWcQTO6C47KaoT+zNK6oVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
	b=L3fRel5g68mo6Mj9GhcaRzhzsWPsB8ckqDs4uurzDJ+B45IE1aJ9D/nEF5YpXH2JUAqP
	 6D1Mkz5SnHcpEKJdR09b+pvFB75Bu5KEmya9VlElUM39UpTlWXEQyJ99BZdxUnWALDXt8
	 MpKhEuTs68DgpiqNyc6yn/G6/ZpByQ/GjngxkUVsitepWWLw9+2A1NNdYPDWf9Alcf5s9
	 GAuGGGzP7rbsxClPM2GfP9Bgsz8+W7bfpx0ukiuQXu0nycnhrREsirNV1VZcB9yaIUOgf
	 Y37glV7ZER+O914hT2ScIYjx4EcGcXBbMND8nBWc3n7kMMKXJF2FeTuz9ZJE5m6gDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aRQAlgc5;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AEE606A32C
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aRQAlgc5
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so312306b3a.3
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374834; x=1796979634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=aRQAlgc5vjs085YA8DDbFoCIC/1trtCric2edT9bThPQ1HTggCcLErlWriYmbkdtSE
         3K4eP2h01+knycctGfB1FxkPOzZHGzT9Up1+RwTKTIPItBZ4yRPoD0gkclmz/g/Xfq32
         m6tXAZIYU2zwylZkphIdQXjFPOI5nK3c09SXb5ZFRszEPwU9gws2bOVhLtYfIJypklQ9
         yf34ccb5IavahsF6XMl8GONlrirk3kcUtbbJSlTQ/SSq+bqQczCclzeUaWljnkKMf6c/
         cGAhUX0tWBFqMjAaeCaWRMAd/KA2mdEFG6M/kmxWHSAF6mzJZtFzjdlLkF4Y+adcD2MY
         osOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374834; x=1796979634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=qvUTRYyM3z4Qz5KV7f5w9+IYh3Z5heNwnOoDevmW7K0LbypEuoKOZtrWdr/Op9n1Qo
         hivAU9bjFeIZmhwYMEn0+myNhw+IjRVyA2Fj4CGNLChzCJEG8u0rRl5eKuVBLqEahz2q
         TkmfDmVSOnj593EY5Hr7oMULmWvD81ZLuIUS2tTlCxUJ0tcbrDgrn6yRGzYkJx+Lp6vZ
         2TodmNF3nwQiyCuyvKEwFP91lgVu6+9/hklcNevm5cIOe0xiUFqPS6+9dP9jHLt3C4lN
         8Z8GnZxfOf4qaMpombOfrWXuIC/CWrFPnVMaZ/5nIeHCArlC91VzltQVW1WQbgpf2MJ8
         nQ4g==
X-Forwarded-Encrypted: i=1; AL+hErH5DdnWf7J88T+tcpQsfmSA5e0EoAxsUqv9mQNqmvK6qgVY6UTzfGuodv5xAKSm/g6f2yaFOQ6FsLkw@vger.kernel.org
X-Gm-Message-State: APuU4Z+XRdYJMEwMEJx33abzxRfQaGUpbYpF1pDbbjmdmuV7P6mx77vl
	+1/OboOaPPp7JYFN/Vxmp/R5idjwsLWNEADAV+iTNNF1nuXnQVX5NRU1I/VI2ppmwbw=
X-Gm-Gg: AZFdTZes/gLCJ4jDOSiAVfC44DG0rc+5MhJVyg9xq5UO1sSHt/CgkkhshtMudhbaUCD
	ip7mgixKhiEI4iyMw3xevnJStagnDLTd59FxIv4WcgrQBBFF1DY3mypCQ45hR7Ho7FW+xO3GNda
	arbiuYnxie8G5atS6syUUK5LS2Poej+mf4ZK/5GhvbQeJDvVlDgE4hGKg0NzGXXKszDOw5+WPvy
	3UT+yd77WMqwmHA8uVw7MyGI4KCmcVnsTuURMqksu9ZRVKGXOJiK9Bz0+wgisOF5EY1YoBehPA+
	vZrSw9FIcE9ld3VdEXWVtLZIHjiaYS2Tuk/y3TmSBznceLhBkJoVghJbcTwwfWhc1IralKbpbrX
	BRIm4A51an5DBtVSM6FN4CqRaLB9JxJHqhOctj2XNbOu7UBNlzngA3jNCKv/Jwjr2sVB7RaBUAt
	7Il9d2gVbzu8R3+BYRWTZepZiOHoS59tL8+zMiQgHrQ7egzHP9nOM3pvz68fS/YUbuVXweYY5im
	kId3pABHxSyGNG2JYhTYoPxN9F/cuore4n3naTVBiKyo9gadm+cKfhykhSCo5g/z4FHoRvp3Zwd
	Uxj+dGYvgho1ZnoQsecQJRAcWo+RUAnS+xoH3q7PCm1Be8IGVm0cSrXPZyhvOhuC2vg=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1240358a91.15.1796374834168;
        Fri, 04 Dec 2026 01:00:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:33 -0800 (PST)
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
Subject: [PATCH v12 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:51 +0800
Message-Id: <20261204085859.42277-4-cuiyunhui@bytedance.com>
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

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 4d88c6830a7e5..6fc4cfd6b679e 100644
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
@@ -57,6 +60,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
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
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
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
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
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
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

