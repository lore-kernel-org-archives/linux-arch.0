Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374935;
	b=DwUFg9YWtp75X7qFUXZ6C2ODFzrn8Au7I99v0cDesskMpPHMgWiHRWQQz7Z/rxi++c+D
	 rHXDZO3dnVNAdEI/LkRE5U/YbHWZ05CVQz8Uxss4eyMdciBPaNjctrRpucX40H+z7eYpd
	 7h/37vFj42YQSD3VBQu8AVBGE2bmIY60eO55CCg4T0cnKTBfwjzyqjuozH2tr7BwVeVfb
	 WxHCuLmfy8BtchACwEQhHNEui/LH/jh125qVAOBBtd/UR0Ej9xeBIghhZNULnjVeT2FCH
	 Lqgi2KJLn21xU1Nv1NMW+ip0WvJI5nB/JVp6UNMK5YzK20NGowiXa2HBhACI7s04gzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
	b=4L3cNbPQUGVKCPL+K4ykDSN4Zkstbvu4GL4F7Jm5woM/tHRknTpJGtc5krvPrbMo3OQ8
	 t/p/QzTQLKDUGcs4MGKDnQsmgFWY53AAy0mfwQ6TvcFn/tmrrYwGR+u1hifofnJA/i6sb
	 mDzZqxWC5PgbL8n1nVQymmfIxxzXiGT6c8TwwqOcDFndcDWVxjXdEYEFiavc7fkIL7jC9
	 55LVI9u9azlo4H450L6rypMh5wLQqyHcOtXjpCHo0wdgAjdk3yqBxCCManYLVgoVkSxJT
	 lvdaUHHTFtl/leGiDjUSj2wpDaDAJZitYNvufvPTH3TCEUNICyOOUmMSb16TpnYmnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="icwRM/Mp";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6BA606A322
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=icwRM/Mp
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so362081b3a.3
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374934; x=1796979734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=icwRM/MpJHaoQMQxsB/Y/P66lZjgMC2WdtLaZ41zOSN2MXYTAG8pjQKEO2hevRhB19
         aVytLSyfBibxGh/AO9WCVUwkrYpGScHdl2Jk86Zq6RELMo4Vs4QwZnuyI+HP5d8XghBE
         sHJIjT16UzXPGr8e8NAQ32xgrzA1ZlJH+RRLv2kS/z4+mVuVV7c47YYIOvZLZbqjAq7v
         FHA3G8MqVMSieSWpZ1W6kgrFPsk4b8XhcaZ6q3t2NCFruPDCUZYx9FoM5gfjGvyk5dcB
         lBbxyuH20n/ECxUqh3TcSjw58aKTBK1bEhnBPr8B/6Qvf6CfIEKKfKgUXvZhPWyeldZU
         j2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374934; x=1796979734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=j2jU8HfB+ZyfR5NGs/6z0A2E6Xo6R0UoOPFE0lQjhPI9lzEZmAzYyHX+DExKkCabD8
         U2e3aWtAP5n7I6LMcJ4+JcOJtBSnVBwtvs84LwA/VK3JdMbc/aSIZ4XJE1F8k9XbtoYB
         xMj3MNg7FR7t3fLmBOE8EGxVyADkx2E6mXUSPmqYQCM9HDEz1ZrZz/oVc0MjaEzIyaRv
         YSsm9u1muLPwhp3ZJY/6iOfSUM+ljIxoS5cahGzcfhB6nQi2EunC8eKM55iedwzWkpuR
         AZ+s0Q2ji6jGl/uoDGUlsEU2twanT6od1rkAbu1IngKv3rPfpn9XEYagyhJH7u8SYg96
         XoLg==
X-Forwarded-Encrypted: i=1; AL+hErH5tIhrgtT6LeakcNGdUmPA+SKOLnkYTrHFwzFQESxByBu9PXiqCWleJ4nrWOtg+4Lf9ZWzdo9Yi7qa@vger.kernel.org
X-Gm-Message-State: APuU4Z+1foGZImfuaCX43JmJMIToUJfR7YB4STSHQaPoomw1cN+ht3zE
	keDN6rjR/R+Buovcv4HstPChNFd5I61IcLXgLegvEXxc5foE0tgvwPBDeXRNWzrycCY=
X-Gm-Gg: AZFdTZcgYO6EuQwydh18TPlf32sxa0Q2pqBkTWpXPj5CTsPQBfirE5b7mi+zWDaAEHF
	waPYpZxAUFsydFGfg0wK0EdHy2qgOxmP0DF/QRtxtzKEa0P05gkxUorlDf5ZnM8X/amGY8SOCwm
	gU11i+rUMxXL7RzP2VkHkYY0WKRk/Kf9hS6uGfbq/0+XU+J8TQ/ub0iRtqOCV+E5OOlOtlb4SvI
	GyiZ3y/EbVn69Fqeni96Yr/EHEwu7I7/dUeRoNdQ6W/MUkuXwuVsIYE51jLhiMq+V0fH0AmxSlE
	gUN/OyiEOOtybCF+UzhEIMmB19TjGwQv79CxCTRUMYkkLnUZJKJf4+LuFY55gXCRcfnyV2wWJZX
	y7vPg/cnFXibbZMo/jfgvs97iHX9HES/J/RQYtPjhZoBhbQi/ymlZ9mijUGj12RYOYvhPKKwF7d
	Xd++bGHhPh9djnU6MDAokCag+cf2xKSxt8EfL1RQ4abgQzLRX9OlmQkOysvmwzkZ2SoINHgLHDL
	hY6fmW243h/ORkbocyRAT0QqZOCEx9L+LmCpxc4y1m7EcZ5fSiSA/HErH/QE6Ao/iTCH1aC9VVV
	kgiKDCuDIqFKUOnPGFQLsz1tNt3VUd5nMhk+lQ0fErl9yKF5zo9hZax02LiyBoNMnY9P
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr964006a91.59.1796374934174;
        Fri, 04 Dec 2026 01:02:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:13 -0800 (PST)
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
Subject: [PATCH v12 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Fri,  4 Dec 2026 16:58:57 +0800
Message-Id: <20261204085859.42277-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d669adf3530d2..f8d174a5cafe1 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -415,6 +415,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END(gprs)
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -494,6 +526,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

