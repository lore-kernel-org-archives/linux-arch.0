Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611176;
	b=4XX7IQbTb9AOc9k2pGXaTkMybBuxV+O24a4wT4u292NLMaDCCFlIWJXSMhzo4FEA+2Ux
	 L2Tu82KNvtknB+fticJAVEL7R1raGTtPSiX8WLYvI7rlmuT0OFCZo+9+dvwC37KdYX2xe
	 xXukgWXzcXCN+u2faFAGpjSwDW7egIIxXldOUhWC0L23YdI92BnkPJkFUiKx23o/3FEHg
	 8eA85ImMzvlbStDIsqoirTXCM1xy21v/TSx7KuWYwDaIicxYV+sq44Dg8wsVca08iFORf
	 8nGLFFMe4j+ps3P6GOUCVqdSnDw/K2TUednKeFAlZgy4CLzaU6ozvfpIotaCw2qJ95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
	b=JPk9NICt+MZUgCYdr6X08H2OQGobqNiNI5fMuAzPQJMjKos5jRHLNW4vJD9umnXvvcC3
	 3iv8P73HW9uXBl4fngd/vqb3Nb91cDtjKH82bcjO94llTTg527hnhfcQ/zeVjcH4Mmthu
	 QI2Jec/yblurgdxv+8AHAfvESBOji3FaJ6aPTc9gZfhpZZwufOtNeSBDB8TQAfGC7Lgwe
	 nUcOEYaSdMRu3JdHb4ez4g5Gy9s5sCUyE17Tv37Xfugp6hGA0JLK0Kk+DTnrMPuZSAsq5
	 oj5BhKpD/pPZznTZtSIsNsNf0iv9s6L5NaE2+dWCqkBEfSRf9dOFb6m6F37EB0Cwx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IqA+i3Gp;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FD2606A322
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FD2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IqA+i3Gp
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so4630012eec.0
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611174; x=1797215974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=IqA+i3GpuXXO6x2j9qeMSsXAYLP2lcaOx8Dh1+6gllVfJ4OyO9zRU0ITAMe3ZjmBHy
         AHYaAdWi07uOgmBE7uV4QYFoyx88gQpRzCveRt+tw+4VCfRB61kPSmB3Hz2HgS3DXROv
         wmNM/HhXHY/D5uaALS21htg3eOyc0jzZr7Ol2pUlTKKRTRBPVcMj3Nsff9abaA5jqtBt
         iFIFETtvb3uKfN5znvQ1yCdByjzuqOrtmF/qUD8Be4xgMtnT8eJ2oV9G2D8NB2D2IH9a
         6NVCup4rPckfOTMamaN/Vn3DjqGlEIAIKhNeAT9kGCBNI6hewUxoZ9fBUQUqeYfMn/eO
         85Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611174; x=1797215974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=W2+HfuXgFJJGqNz3/sNcC/cFFwu9USTa2YZja2ifqcaADoOXXYiw9ihkXvuJ4eaUy3
         fzeM5Gkrbm7edQofdDOGXphMTR62GRde/n7YZHAifE5IngHwj8UkU1fL8qZB2BUubh1+
         bovjFeaAxbYViP/lbMXZ5yyfFyrGaW06Zmkos6D7kxTemdw+6x3poLQYf1cIyCgtlF5E
         tYFDwcnxir/Wm6CsRpreBlAQdtwKdgwbdOkiCrLS0eTsXecmYS6mB+5IMf2P4dpc4YBS
         UM0fnduJY/rN1JH7c1OfDM4ESVZzavFcupeOdFvVoh1NzjQ+S/56Io4iCRCTmsyBDwTv
         nAZw==
X-Forwarded-Encrypted: i=1; AL+hErF1UNdWJLh8LM4M7RC3OarSarDE+PpySyUq4SgtcaxuX/2/8XNPzgnpLK9mOCNcQkWgobNzhBSBUyEd@vger.kernel.org
X-Gm-Message-State: AB4q+uFj6YrF1zvD4+vXvbs2XjfAzpu0EIwnV9iwsiyk0G5VR+cMHOxB
	g6cITX7/2ivS8x/BVNRwcUOBOAE3Rigsr1NhM3Ca9gst/C2rKRlNqGNAFYz06pW+3Rg=
X-Gm-Gg: AZFdTZfl18+tvGnrrwbEBuVrSz3dvtK1hCZeQTqNqp/Dh0HCi90SXtChPdoO7EROf90
	PNlwTON2f6gBEOszBGZlGBq6s2jv1piAJuaBLNX7/hPU5ntxaUpkfNPPM9uzc0tNHnW9Aon2Nv1
	+SrKNb7RZiVqVcEyjrwVQpYXGuRotDDBbEK5IROCot9X/robQy9yVpmbMxeqB1Dq7bzBlzWKz6S
	p+GKMoCgqmNsEK5cfd6MY0VQ/KZkqBmP2sFOVgqg67cp/kHSu7OqmEsy0WJkxjHYQcb41dDcjlq
	9lUnJCW40l60FYbvCNZ6T0pHWO7bUKIg4vKZX7fk0fUUFbo9KRiipcdazZ+ZPRNlZiGENt9NhS7
	3M5UhE4cgTrg0um4NeLoXslKGjKXiK7cs4aSoZceuXiekZBLKjfnI5NA4/2Zgm2ZaNjY7l1M1Ww
	atXDNcH6QuCArg+cp5YLbPH78hKW4CHc4MOEVU8MEO+uQ5rIv1B2tjloCbu8P8gZE3v9Ix94Q2+
	Of/MjSf6bu7oQFz8sFB6NbqnSKhgmYDSOWnDOVU8FiEQT48+Mz0DzMtOevl1nrSFpiw1g7kfs/V
	6LHx9DuzjyPfPCcxhLklGWCgEFBJgzloD2oko3DwrrDArRC9kyy1bbWz+s6kZ+sgQL4=
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr8082101eec.6.1796611173751;
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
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
Subject: [PATCH v13 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Mon,  7 Dec 2026 10:35:50 +0800
Message-Id: <20261207023553.4591-8-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cda5c143a7cdc..18dcf921814cf 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -245,6 +245,50 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(64, .d)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	u32 old, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"			\
+		"and %[tmp], %[ret], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[new_field]\n",			\
+		old, tmp, pcp32,					\
+		[inv_mask] "r" (~mask), [new_field] "r" (new_field));	\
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
@@ -297,11 +341,24 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5

