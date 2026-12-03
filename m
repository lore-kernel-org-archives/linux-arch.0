Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306275;
	b=4xL/hVF4I0u1X/mt3V7kpQ24v0vfrLkk8cbUNTozeLkJXluU5RI6v9v1hmBer7Q+NLuZ
	 d05nRULT79LEOka6By4KF7Ynezgm3+GgpRqcF7A37iCTS823Z3S3vyFEoanT+10HC/6f8
	 2kwVlxVsUwDJM4o/A1hcVGHiXDtZg+Tot+WjV+NeQvluU79Zu1BX4xQ5h+8JiwEhq6Vdc
	 dK5SlJwdGpH45Q6xuZlqwV26DMXkxhcO3gX6tF+eDTGsDEibFkkRIm+/9cwalI+B+X3j8
	 itjGgWHrhVGx2F1xsxtp6LjmeFVFNEWZFoVtHhZr8e1wGXwJ1d5t81l2/KfbM+Vgmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
	b=4HN0d97Y1l0KVO2/jchRlgmMVh9AyydetpF5ejb43Kqt3wT052v1DIDwAiqx3Puq2GbC
	 u+OYKhjKq8sAqunc8vYBS041vq8k49V8xe0aoFReN/4VWyn1ohuiRMnEW75IhxfdX0QVA
	 2QESpiyD44eFEM1fRKu7AndXMa+VC7UwQAz+OcqZZAlL87C7Dtz1FSia09E36icEsX4bR
	 znMVekza5IrGgmf1oBWGUBhcQ70T2C5vz4r9A6esE2ZuyzzQlxVTejdF368zuQ3+2vpNA
	 UEuxhlXy46CWrgTOvAbonqj1w+EuyojowNPxL1Ezu9PA2HcjY/FmyDC6N3+Ibo110vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XjokMcNn;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9172606A32C
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9172606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XjokMcNn
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2f59de176so10143033b3a.2
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306274; x=1796911074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=XjokMcNnjn1a+rlYiz+XpY92R3hcUo4ph6o3G6KKHDfSvyeoVPcvpmWSQCroVJWmRp
         +7BhKig3frGuPKHU8EDRMzJeVh6/8ulooQ2ceXGnnvo+spMRZvJjmpzqwBfh0lQHaiTn
         KmIg12FB1nLYmZI20fLm7A5SRucq3e8VTB5QQhhUaHMkA7hOXNxnHOZDPF4SA9v/uU/b
         rggYafqoeYeXW92gp93re6s8f+XkmSKvUMi4exEB3OMegfUg2wjBSXjiGv6g1EkdXa4y
         hHD6l5XCpXE3dqEpaVoB6wPCpFLE7kr+uU1KD4MUhfAAksC0hJM1wOfwHgOgRI7PjVjz
         WtOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306274; x=1796911074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=C53tP6hM9WjyLiCHtNjKHuhLZ1H+Buk1cucA3sRiJW0CmccTbgmCkZsES+a8+P2mSk
         vZ/8xOTmM3nbLNuzp+0g2Wis78dsSaFiZ64uOkKybvvQyKOwKOY774Borr5+NvJqwLAP
         mtlgCVj1/F79FJxvtAiWhclVk7q3HcpOhwfowtc0cy0nC4MaKemIn1z8tB063u4ZKMs6
         gxRNMHy7JGjKdGnBGMfgeP38DEYWGDjj4LRMe43dsn/3SymtohtSR8BZCxIAheoqtN5G
         08US9utEYewz793lNeWt17b8qEoVL07oo5Cho8yBfaAIVWPeoLrDgIcDQhChGF01jmDG
         Fv7Q==
X-Forwarded-Encrypted: i=1; AL+hErHhRpzJ4iBtKVwylbZUwNSeTiJfaGBaxtO1JQhAU/41a4ApSBEPfKzWpaETPqJPHVr2rltvPtTpPsxS@vger.kernel.org
X-Gm-Message-State: APuU4Z8APm1jMcnIjIVIhGS2GuXzUnznEghj64TKFgjtT4hiYukW10Sb
	yR5D+DmmRNzKaLOya3uoEtiMZnltHeQkgIZZXSfLQQNreX1qMzboH3c7/C4zY9i48VI=
X-Gm-Gg: AZFdTZeM/w0vHkEpYBq6VB83Jhkso0tNMZP8dv/4/cNt7DZkN0VBdfU0hfIdGlWgUwW
	kkkAvUUS1/5ZEUPtuHKV7tlFNzEvfvKwRtm9eR/LYUUUJWkmT1kd43BXAX7QfIVOBlojRfRegDT
	RUoZQVNo7z+ZlTf/I01C6zalj53LdFcL2fFnPwjFISL5w3CXRSWJJtlOyq+iljWBSRb95KIwpZk
	Ja4K4HTCsRkTE3mbZPYkymGUx5E9H0fs/Wi6BOVnsPEuzf99BlwRUDkOH2yJkbDEILxYEmUhqVT
	nTpHdaL89g31N6rZtP6LZst7P6726st/hPgAQQpzHcwIlImA1xD+5WQYHjxYkUzpJTsFQWikPRe
	c1d+ILw+0gJvT23qnozxJX+QoiQ613PUyDnuezkFFw2r45J9kqYaVdAC1P+6tJj9oPbWawFgcoY
	ZzFTQKhDOg07yuJQEEG6joFegZtcs+AnW+0lPEGRmtPM5Ds24HeKlo9p2b04fXAwdDBrM7bKiEJ
	rLLHyP1a2qRxOaqD+BvUsNnD+ZI9CVEQkqEuIPUgTcLXnJ2bdGICbjJn33F1q1MPq6j3XnB4n96
	509BWQIXRFiOMU4Mwp89NpTUeH0cyUvvMSuG2hhE2YMnd9T0fmDSSpsTrazYwwAWiVCw
X-Received: by 2002:a05:6a00:4fcc:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8c87cb4bbc5mr41685200b3a.44.1796306273774;
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v11 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Thu,  3 Dec 2026 21:53:27 +0800
Message-Id: <20261203135328.32990-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5e7365044eae5..a9d8620417e1b 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/gpr-num.h>
 #include <asm/hwcap.h>
+#include <asm/irqflags.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -412,6 +413,64 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
+		__PCPU_GPRS_END("%[gprs]")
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
+static __always_inline u128
+__percpu_generic_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	unsigned long flags;
+	u128 *ptr;
+	u128 ret;
+
+	flags = arch_local_irq_save();
+	ptr = (u128 *)((__force unsigned long)pcp +
+			 __my_cpu_offset);
+	ret = *ptr;
+	if (ret == old)
+		*ptr = new;
+	arch_local_irq_restore(flags);
+
+	return ret;
+}
+
+static __always_inline u128
+__percpu_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	if (system_has_cmpxchg128())
+		return __percpu_cmpxchg128_case(pcp, old, new);
+
+	return __percpu_generic_cmpxchg128(pcp, old, new);
+}
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -491,6 +550,11 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg128, pcp, (u128)(o), (u128)(n))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
