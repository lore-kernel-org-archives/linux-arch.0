Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374852;
	b=C6j1HExiijhGAOboXruhNYPwSIbRo6RgHHVaxLocJ+hZsjDtb2ortEkh268KCqTPykme
	 HKQg08oewENadYsVi2rNmSFv4eSQjBoVA7ZmooJHdWwB2cENH4V7cMZXUFsJ5uDjTZAAr
	 xGvkmywmDOcPKihNJGXxekvt6Ab1/9U2+1RQIPFRlOlzheOOxTZexbAyKnil17nzFNBPg
	 T+eXxyJJ+yo+WPAmwJhc6Z5kXH5v7O577V2hnjsrU2DdYfjYKmCA1HT1wSFdOxzx6zki7
	 q1aWunN9TC4/efHH/0t8wt3hc0u2g7KCvIFV348EOMwexQoVx0okaRn51OHdAalxJwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
	b=NNU4Jfm5T4sr4KWZyxItMEIjXBHUe18Ds/h4UzQcBzOnEjQavMvLGeACjcNNhw+MS+40
	 Cr02uCKfUkcQ8sNWrTgHxaoNXuDDQIiwsCBMTlT0Mtdpxo+VzvYsMd7T5pJRPew1uxUi2
	 msZgocJvRh1XWFyoufOe9BaBamH/79e0VCXYD66ODK3vPK5uB7PX6fBK0l2fDMB/6nwcw
	 kJrJU8LyQZIm/5gIuXuegYviFyU+Ra3VBDeJmKRiPoxZL8MHd3O5wqvPCobcrH257gteb
	 LlJbAbTWL90iq01ytbPcv1P1nuyWyrvCeEDWtk1bflDLulqUd+1Ktptn28zsnmFpZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hnveNEnt;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7C8606A32C
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hnveNEnt
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso330237b3a.3
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374851; x=1796979651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=hnveNEnt9a5M9221zSURLvTZoVTV+fCjd74SB0Q6tbNy1Fnwo7TIcrnPKQ0Xc+mGL8
         U1xNYVFjA+EbUz/y0W/swHHkB8c4qTP9Xsr3VRXJlN1KdASHNwZr+m4yzXtkKJm6O+/w
         KyMgl//H5m2Ovm4sCWalE1ZsOBszpQJIJEA4jlrb9AGyM4ZeeZ7FtpN+7HF7H+n1YFzf
         tVYGaioO5BjziqTUdhBoAQVKqV2q3kw1inrnS3bmuUybJWOPk2oH2wyJdx9x0Rqm6Oi7
         lwzMvfV6CaU5QyXHcq+cAWCSfk+x7JFHFsa0QqCEKuAqFgsoi+Vl2XKG/mJ6zsP6F41q
         Wt1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374851; x=1796979651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=koNDIWKnhnUGqYVcxeDOuMk4wo4ev92T4Q6j8y1IPhUi+VZkx0bKtyyvkjXoUwoOPE
         q7DfZiQlAVGwPAvPSPxdT8mu8nnohx8zCt+xz6e3Kqm5sdMAmRMQnRXEZ48bCaTyTe13
         ss87UZ4CiDHj22ZZvltOy+daO/pSrTGZCasVqwSZVnPmfPRLAhh2oRsRz6uas2htNLvK
         ny1Ju6nUrOj9mXxJ9rHhVVJHPTQs29UmdrCP5ZZRKu7iaGUp+5Fa3kPtzKrxpN/6haHi
         2t3oSnlNrMnA2bxU98PRGmrhpIShY29Z5IXbIjY84k9tOiw+92S2ashS+zBC8fejVGoc
         yDMg==
X-Forwarded-Encrypted: i=1; AL+hErHqje1jgBMk3BK5FaHSLY5CrfxR4D4sDy/LoqVF2KIjDetSrdGmIF/xjr8Po09WpSd6JDPv09wUyQwm@vger.kernel.org
X-Gm-Message-State: APuU4Z+9JsZiM/5xD/bfA6qDDfqCfZ4+W8RdEj4B/qG69Y1WXr9eAi6I
	2FwlZekoNkKfrgzNqbVlAmESsAY/EAhFQ/K560W5XJSr8o43IXggVXWVugk9Icr3jQM=
X-Gm-Gg: AZFdTZecqIJYXSFRJVzgNDp1+XznVT+DkuD+aHouSJb7XkvEnaS/i5ncTo3b4PzlS1e
	tWw+dOoB8t1yUqiTSgfxes9RzpC40RRMe00UPRy4EfvF+6JVyY7LJBhOogfNc7uMXb7+Kcmi7eT
	3T1RrWU+LA+Gx0XALOFgTE7Cf1kEE6dOLb93oUckos3cxGHuOeKmoDFI9jUCOQ8EGw+zokcA7UC
	RvjTnYf289kVNMByfDSPZLdeUD/RDSu/eZAOEx62Po53JOUWnHlKObHpekeBbNqRkIkJGlqtnun
	GH/Jbjp6hVwweoOwURydi8sqsk3eM5whSQ2rxQcUh+7sxbxPGdFt5xckxLtj2WAw9f1j/i4Yam5
	RAaoUjGFodYHyClL2OfHmVQQyK6Bvv59rmWbyCdhHKdNDCVSK132+Ch3TV55FpRmL+iiBzZFfRj
	aFjMi11/pDrWTyFtVK0zflOOAiJdek4k/P9XGlg8+d4yFBXycVDH6MdMX9ipDwJvuTBlZ8vWTuM
	yoMGUDst8iOYtFdYAdb2BDkHWTIRH92oewfk3iahnWRetolXnDXLo2PuT6E25CCDMTpktklMeOv
	LHaXPj6wN5eD4Yl1fJq2UM2ffOR1xBZj8BkGOFMYy2KryMMCfscqTMsJVJtOtw5oUFw7kN1uW4f
	dOh54zFFxYUjL
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr1076050a91.14.1796374850731;
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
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
Subject: [PATCH v12 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Fri,  4 Dec 2026 16:58:52 +0800
Message-Id: <20261204085859.42277-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6fc4cfd6b679e..d46a32c78c5dc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -178,7 +178,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (__force unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (__force unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (__force unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
-- 
2.39.5

