Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306258;
	b=tK4oaZEC6B2orBR8Ttt6SANFkZVTc+ZuarVwoV26eUI32QG5JfkX64mrzgI8TUx1IYmu
	 XwqsN1F4nhdrz1bZ8enlx3yQlimp9JluG1Fmoat1npZfh26EXhZux/VN01FpVPQNSjC/f
	 01SrOSEwDneaFQgZWOM/EtJk/xptKBWOX5+xrMRE++jIym+YkQpAIo6hGLWkjRbemE5sg
	 TJZquI6bRLiPgWMG2aQs9amfGAJbBk6isjqhPc6sx/SezLnLSeLhcpLXsB7/Mv0EZl7Vo
	 SPY4VwGeVeuo94DUwPYlBxvz9qBoOWrQorwi9Zv0DO50eq4GB9R+YIR5Iz9UofkydMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
	b=QZPjzIzb5u0v9qybgG3+DTk6lBnmQm1T3d+4Wfrpe+QIjFkfHCxNHcmEoDV4RAzcfKj1
	 93iHgp243yz8WMnLsnLsFgQImf2iMd8wD4C1/nNtiDAapvuIL58HpvhDilEfedXLkZIoE
	 g1fYpr+apfgGGOzAnoYYDbI1toSj6KjmseZU7/mlPl4ZdQ4tyFcja437BNQYfQqTZxekG
	 LUdIRMYi6mNNjZHevI3cIhSQ42xYKTewJ2YBkou5js+XOdxpv7iIGko6sDCKZzf/gB8hT
	 btDwaidI7GWgBv4W2hjvAyZ9ulLQ5nTSQxqImuH3yBt+UDEtWiR3/GNZEHFVo/chhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JOc026gy;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3519B606A32F
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3519B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JOc026gy
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7429654a12.0
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306256; x=1796911056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
        b=JOc026gyPMpoF8Qxbv5ATgUwhs84LN71i48UgJQaUGzuirj1ROm4U63RigHa7nH6GS
         QyO19PxW0OBSo4lpuIweqsC3B6UUlbEMShDF7UBGeHz4d+MXODoSzAJz/KTyCZtIOcPA
         JqkLgdbRPc91JPyA+euWl6LLa3kb/KQUG8ejRzUCcy2Wahjd1Eedrl4P5IEal0/NuomM
         n595ag4wIMlAvyUVDoqkN8+i8p4mKjOtuQd0kmNUHe4P2mhRw6AVQkrFBhPeMBV/FMk4
         +USGUOmT0HLGLCWmKi/jxh4qD/2cJ+smnx/I6htOe6dNcbgm/9Y5QSdtE/EGOgXez2ik
         WyTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306256; x=1796911056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QLTGRsjx7cudPKGT8YHGLMcdMLcT7LQw44W2sI6pdew=;
        b=Pa9hPJWFZauVWYgSHTT64a50qvEJUd2cBBkztZvSVnSPJQFDWAuCRH6YCKETNh83hb
         G9lgWZcV8ODYTPNmve2z+a92XtmSaQ03HHnXmo2LMXeKFgIktyTF94vLwlJ8QCjVwIeH
         hklRnoczKSQb49Oea16NYsBflDPucHf8j6muArxT23n1VQfhdOrG+yDIf+uewEn25m9U
         1MwCjayEF4dNEq7OKkEj0wjEdzNQJcg91c+H6Eqwkn/l1EfmjB9KMe1NBLZA0DWvRo0C
         /3fNCMKtY7Ipe9X4A84vSNRmQxgt5JYmwAh1TEq6rNXpGy0dY2s3z+fn09j2TmeardAd
         2BQw==
X-Forwarded-Encrypted: i=1; AL+hErEfK7auy23wA6JvuC8Eh/pSVbKpz91P6ZO7GXinxZcDpuqe0knal68K35NXaLK0iITmF1pRzYWzDR5V@vger.kernel.org
X-Gm-Message-State: APuU4Z8FVhMsTFNxe+iOZE4RA/KNE0+SxgQ1Y2sCy0T11nRWLRSj0cU8
	IQaQ3ums8RXzklJuYuz7YgvihQ1x2zQrVT5OkOGpXZSD6XcKxs5Qsvy1aNpwiXCh32s=
X-Gm-Gg: AZFdTZdJObQ21N2Pl+W1ikVkR0Ofzx+6x03yF8Z12GX4nvAbRMaZ7G0xYQ9RkmX1ORi
	D9sV8p74OOCS1RkX1bthrfNKsotCmHcuVdicRPuCgT8dVxLX+aWFiHYMHFcoHt2sHcDMi3SYJOx
	Ap1FZWqdYXDUVTXJIr5qDRNCgL1IM3d0GnidniLrVtANIyQRsiwFlOzMY9cLjuGzbUXit+SxRuZ
	HH+hl9pNX6VxWil1Tv2y1nkZhLYFGgmnAwhZOZdaMAfkArui5OAPM45hHl0JCjeVrx455zgal/t
	ttwXHeqSZIM8KHXrWt0c3KlgXf44OnPYOwhUtzjaIs/PyWrLFtdItDYsBO9OTRhLAdxnUdL1kGu
	mPVSiOWcnmaxBjau7ZROy/nQnx2blwbuAB/0X0wKSoJWwmPjmue2cJRsWiYdFKCPUK8r31oXD5M
	Xcnf8adStXQwskX6v6Nkz6VCbeVUpasMgpM4UARtfMmgMhp4dPuO0SS4/bvfHhrYIZ/rdubAknY
	EOhZNWmpNyfSw3pZPyb073yAfWh+FCgbmSPDOjoews9FwuNq/q6f1j9RxeZPoVZd3oJjHzFC+r2
	UJnKWHZOq4cXBBnP/VAv1+pxKcDdaPKhjlcs8Ietq84N4lbFR0eQVWjyWdORoJaRxX6b
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr16936320637.30.1796306256250;
        Thu, 03 Dec 2026 05:57:36 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:35 -0800 (PST)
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
Subject: [PATCH v11 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Thu,  3 Dec 2026 21:53:26 +0800
Message-Id: <20261203135328.32990-9-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 136 ++++++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index ca0b78b3e3397..5e7365044eae5 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -294,6 +295,123 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, lr_sfx, sc_sfx, cas_sfx)		\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const long cmp = (long)(s##sz)(u##sz)old;			\
+	unsigned long rc;						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #cas_sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END("%[gprs]")			\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #lr_sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sc_sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END("%[gprs]")			\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret), [rc] "=&r" (rc)		\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [old] "r" (cmp),		\
+			  [new] "r" ((u##sz)new)			\
+			: "memory");					\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_CMPXCHG_CASE(32, .w, .w, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d, .d, .d)
+#endif
+
+/*
+ * Use XLEN-wide masks to clear the upper bits of an RV64 sign-extended
+ * LR.W result before comparing a high byte or halfword.
+ */
+#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const unsigned long field_mask = PERCPU_8_16_GET_MASK(sz);	\
+	const unsigned long mask = field_mask << shift;			\
+	const unsigned long old_field = (old & field_mask) << shift;	\
+	const unsigned long new_field = (new & field_mask) << shift;	\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	unsigned long ret32, tmp, rc;					\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END("%[gprs]")			\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr.w %[ret], 0(%[addr])\n"			\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n"			\
+			"sc.w %[rc], %[tmp], 0(%[addr])\n"		\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END("%[gprs]")			\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret32), [tmp] "=&r" (tmp),	\
+			  [rc] "=&r" (rc)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp32), [mask] "r" (mask),		\
+			  [old] "r" (old_field),			\
+			  [new] "r" (new_field),			\
+			  [inv_mask] "r" (~mask)			\
+			: "memory");					\
+									\
+		ret = (ret32 & mask) >> shift;				\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_8_16_CMPXCHG_CASE(8, .b)
+__PERCPU_8_16_CMPXCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -357,6 +475,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (unsigned long)(o), (unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -365,6 +499,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
