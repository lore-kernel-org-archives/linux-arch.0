Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611208;
	b=vrq4clZXl8z1TPhOYSbHzn06hEqn0EgIqcD19TZGUpexX6kZ8UC9ohXtLKoQYhA/wuLg
	 0g49wI28v6Z+fWiLn9UEQ+wjKQ4shylPY0pTfsFSmMPjQBdoh3ZHNKNFq//4EAkfrHwkq
	 nCtXYt4J6X9f/vmvmSwSeXtJ00DW9P0OVH+BKlwlWa9qwQWRX7f+aRpgkxoP5+z2LjuXA
	 eHuTjYvtmTny6FJum1pe9foebfNE3cnxSCaP7JFPfb3nq/3WAy2JZpVDsQ2zR+abNx47m
	 vCulNlCu/CdK7ZFeS9GxowzmqVcxrjmwqQzfSODrcDLuVr7ZV/azRYDGNGhh0SAljlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
	b=DoJqYR8/wRqhojHi9bEt78OwciNgbitzDqzN8TyNAIxD90quRM9fJG5dm1U5ZhmQNoMA
	 37EFOjfo+lJ+jJHsiPvFph6XY75KIFD2yYVAgIFt+qugPymcl2/ks66keAZtl8YMyRfYJ
	 SKl5xcg8xjLLXV1sTvQ5j0ZJhd9YV7Xpj3M9rSwWLsFIWV2ordIKOQt0CJy4gpHW4ldhh
	 QpAKXcVEKoaOiq3wIaID2PQZORLfoDOSZGLfV2IvA3mAWhW6lWTUqRy5YnIBOpuwAYdsF
	 oIzxbf2fSyAi22iE+yPvWfr4KISl+d3/xqsNt3vVNMVeI+91pe4ZKT5LwtdiFw0YaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k10VbsHe;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1A5606A6A7
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1A5606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k10VbsHe
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3082679c88.1
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611207; x=1797216007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=k10VbsHe+iGK7UKaBSW7felW0v8gvSkB7TWArT9PoyFV7743WkVj68LSsXSJm3HA6w
         N98LRZTblIHwC3ZkwSZnGBM8bSwFdiRs+yGgWQTP5/F1t8fLJ8jVZyM65hvDkVjbdldV
         XYXPg7yHA0O+TCu1xEwlQ7D6LlSRmy9lRRDz9UROiL6veONqCzKLA0V7SlA43EpMenv1
         rH7l7d/8vCdo9gu0bepUEuU7wmJfFCNW/eAkbQFyFHMERXuad1XZ5JDuTyn0VM6xK/wR
         Tl24Uv9W7HhEijASu4A6KG4mX/4WN3L5H19OR9syHKxYCvCJ1SIVS4xevAKT1MKXZlrB
         8pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611207; x=1797216007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=h0paKmE9ktebVM0XTARlzgDiD6YwGrdDGiO6kIhhIMFCva1ED377VCFvYkZyMmJkev
         MwgCvu8W19mpDdx7aMMCv+witfAVR8Jn5W1T2MTO2xoiUWh4oKyhpSIpeccYYBzvai4p
         FbZ2jtj/2045dINcGQ2KduHqsiI5p+GGrlhERT42EcbhDUSsGVu3AbH6ShMNNczSq0Cx
         PHiltEcct230MBvtRmqzGRzj6sEWBM1cxse6W6bz1YfBGDE4XFAnWK92+8vqmOPimyha
         O/Vw8iNXlVWHXkNappBYxTGtFwMuYF9uj13ym1EQ6VGh6pY4FKflu1rLbQ2L11luKCMJ
         x1DQ==
X-Forwarded-Encrypted: i=1; AL+hErFncQbHpUCdc59oOasvbLmgiazN06rSQ6+WeBYEpqZpfPw/+Ywk3oefCWfnvVlmLBBlXjz3gkKk9pj8@vger.kernel.org
X-Gm-Message-State: AB4q+uGMarz1Ij6SNLfLZijRzgD13y9AzgUuSW6kixoNvkfKVuoCvXsM
	J9+CksJMWaVOumJ15/xwTZi+tR0YK45zf5oAdZ6VOdme1Cic1OSGZvcmn8rCHzcwCdw=
X-Gm-Gg: AZFdTZcMBqeNhFj/fdArV6Y2/Wd4hUGycvjc13/I2Kfo+yyDSoXCJ4BDKKaLa6AESMo
	KbPuS+SJ4Bo9W+jiOTxf1AlFCfTfYgW8HyLquT9jIrf14/Zt/hABQDKOkYvzAReHl4OuI6wy85p
	sg7758mEOYsd0tFhxbt2mI762PcojxzN8ylvvXXedpPZxeZlESGGbXraQ1iHhSm5gEF43GsQdIG
	FciMDu0loEm71drbUQVWKjTLdtMKBaKcMPTRXx6hZBryY1i7Ow/w+wVJjIUth+Lu4vJKgJ8tqJN
	P++k7WceOsJShmYe+DcaffxSYiCpg/AZF6R7sNA9/88nbUq5HbUxlUhxPIojNtlLsdvcZrK57Cw
	swDFgix47aDQgDFUE8y5QiTZfSpwLOnSd5ENeJFW/cgBs0i/g6ZieNolp82HOJSW0+2Cdj5zD7y
	quu5CklLzDaVV8BEb6LapH4JDIyw6FzKQyfglbD5AOdWj2iEIl2JE9Y/7TbFgaGIjtMz6dkbOJA
	PJMEkLvxl3cO5fdpNk1QJsDS0JzzxeeKzXs0sf7Wq5qzJ9ZpDoppxf0EPQPsHB7yT1yIi0mdW/o
	kBSM5JLQE3QWl7kANSmS/sxz8rZDm/kjSBwXKj23SVOTXhYQF/PDFhgutbuTJ5jPVyqR
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr10308143eec.37.1796611206390;
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v13 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Mon,  7 Dec 2026 10:35:52 +0800
Message-Id: <20261207023553.4591-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index fc8b0c69e13f4..275abdd1c5a76 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -397,6 +397,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
@@ -476,6 +508,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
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

