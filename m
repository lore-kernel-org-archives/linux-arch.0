Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306240;
	b=K9Cc/40xJXbrlhbyd1XryC13h82+XxcDBEpGT/7EJOLDgwHu7nn1TXp/jV5LlzQQ7CRl
	 dO6U5bYIQe1oB38VSR0LG2PXYCCzzh04NprdHiOp+QnpZiurKueyq1GIum81IBIIYnarL
	 UHoURSZm//zCVBfj4HDl/UjL9Mxaqzd7pRuQPPCpo0Z4fWBOnaP66D4G2DILndRdK2kdX
	 +UYi491x+YmXzjdy+uQkNscTjcn/+DDtQk0ygYZCNlRMMbWdWnm1EZ1QqXm9KspB6UrQA
	 sxouVJYrNcQLo8BOWtfVjT074Bwmawtlzt1UF2lnyREsKu+XMWK6mrlRmrbugh0aUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
	b=nAdHPUYRF6Ta1YXYuRQAknWAD9AiUz/W0GFIOUMjKOQyg7AAjEQjiYC/W2kDch4isWyT
	 fkoVQnaELYfIHsyU81FZixVYyBCOY3UvQyQy9rhozwUFhyIITHtivsYNvk/hRW2uKTDzz
	 BWIfbC3c9zquTCEd5oMaVQS3Ly/7iEXED7rUZZQnJCdzGAOFHogXC6QJrtR8qZJ5jF/do
	 V5XtmpZYkJc4WMb6ij1PVLsR9UItxqv9C8txVx7E8VLSMUxtewRkfC8t6E7ucjIIrNN5Y
	 4UOMSQ/rmpGF071MBQrVygh6gzzhMui5vPNK5PO8qq/jYD146FcwfIbGVLql0VnWeMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Fl568w9t;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A46606A33C
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A46606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Fl568w9t
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so9041628b3a.3
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306239; x=1796911039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=Fl568w9tL1kFtbWYdw15bPP0x2z9sTrmNmAkuhgSyIKLE0K745yXO+TAPPyw3h4pv0
         yS4NYFmtLBLXOWxt3Uv6y/zL+nZtgxM83ZeWQOB4walyEqT9Sl/eHIw6qfjFV4I2isWQ
         qZ2ExpNVcqDIukEWW3XglZ7sK6GaHX9On0EBlcp4yIMcQvyWf6vxAZyCN1LfwoU4Uij4
         HEukJ0UaLk/zzY6V1azezQr2uodulGRDg3Iariu7fL2oXBqSW5m1NaidNy5DDNAvdp+D
         h0a2bBbq+rr/+mw1EW5T0xwKyLaXeh4L4n6/ej8dVUT5yfj/w3WarlpR3DRq3xwz/XaM
         TtiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306239; x=1796911039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=HWXmkqOUxmbE2oRnDhfPlTpo16p60fqfusiPldzC8anPcfcYZ9xFgtKN9yAGYZL3m5
         gPK/cNL0hFg18XxmGvRtQ/M6kq7zgI92S1Gt+ymyTSMV3s8fmsgUIM9ToOswSnwlHOND
         PWOxt8AcdhDuu4n4hY0dxaZsDm1JBEunqsXaVPYJbK3ffrGz3xXOiZY8SjgswFGsg8Lk
         s1aq2OgbQwmbdIyNzfjdnLK+JXAfqWLXYV5UN++ooC8wfIU4+DO9w5AY7JxCA422AYGu
         5M5QPxpnhBYuZBC6Muu1jX+ujKV1AZk3IHlPeWgJEHKOb44ijbnk7P/BcWgMqX8jh+zr
         uu5w==
X-Forwarded-Encrypted: i=1; AL+hErGLRsYdv32JoAE9XwteCULbsZvExquL+Iet2D02j4Ej/ElNnMZ4CvzdGECVZs5gLtTwdjn0qEEw2aqj@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ebtl5esrImAnA9u2vq2TfruCtZ23lDYaGsy91IYv1p77G49mt
	IE7K5nl9qzOC5Mf4tg2zTnD0qXyaZpZ7+/tIjH2+tYWgmg3d3GdwqYlx0Qum4Xp+Q8k=
X-Gm-Gg: AZFdTZfi8SbVP6IezJVb4NUE9nUwq82Kw2hXL3vo9a3dOoPjcjFGH8ilktRJnt7tyDO
	KwHL5zNgi+Wu/X6dU1mVhkL73TWGWJWsugaUEgr0EfoSdMYnOdXchMzvLGmtZ+g1JW/QmCVdo3y
	z5794VKaOtO15wk4PjpBrUmttjXOWxQgn8tU18AXQ0paLpInTKmcIvqQzO2x/dwY/T4apn0/Gvq
	jkpUuHVQ87NBm01s8cR0adTLPuAuLVCPsvYctgi6/MqdolrtXxThuYauRto0gKAnj3YA9Tpf7Vy
	0R9W9djiWbDr3ukNeXGyy7Idz2ZEw3AklnogvH+/rbfyGUeu1zIpdHf3kS7KqhLWnTcPnlaucgr
	ny8OKo5gpu1yHKI6HlwqCqS/+zJrZ33+jogWco9Y8Xg+O2CcULiyvwjFh6MeGI8FH9m+Q2yzxuV
	zm86LhYN/8FsSfu/w8WJKfH9zAdg2QfiJ+NSkOroWdueOvQy/3S0IlUJ5E2udIHa6drlJVugeva
	0NJWHlRfJsL5YM6FUkFFgwd+Q8xaacv6mxQ6iQBpiKvFqwgWd799dYhHWNkvx8OrLc4GDy5VTHS
	i4oOirRldIzcBLCZZGTa6Sw0Rcj+9tsoUSXoYemDty6yeGPxPlUq+x9/fHyHe8fYmtto
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46707836b3a.51.1796306239144;
        Thu, 03 Dec 2026 05:57:19 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:18 -0800 (PST)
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
Subject: [PATCH v11 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Thu,  3 Dec 2026 21:53:25 +0800
Message-Id: <20261203135328.32990-8-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 69 +++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 939a0fef7246c..ca0b78b3e3397 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -238,6 +238,62 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sfx, sz)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(.w, 32)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(.d, 64)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new), [rc] "=&r" (rc)	\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [inv_mask] "r" (~mask),		\
+		  [new_field] "r" (new_field)				\
+		: "memory");						\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -290,12 +346,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
