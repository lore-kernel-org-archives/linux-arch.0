Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611127;
	b=Ci8CBqmVvPK7HCCtrm2ZtcCe1qwDnJI7iLRD4R5sGtZFF2MaVK00aPFWQxiy3sJWhFvy
	 RlJbr/Q6C5fwwANRgt3yBBnewupDZb6zc1QGfL3l5ND48GSFlUaFQIwHTVgtK4+hhctST
	 GWRX+FE8EKgHNDdqMgRdJtS9/K0rJnuDUACP7KmQHG4i8yHnCaP3Rh/qJMmTzOMXcSleT
	 9z7klv6yT/FPYo4ivztWtKL4NLr9nYZCHuWdDcjQuUYH/2WiXb+c0I/RslhhYkrgianJd
	 Rl5k6YZB+0pA96uU3qvVdIRD0kL9UCYREuIytvV76LWs8VT9YBgYnf3AbiZIVMHzR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
	b=dK7XRB3NMg8Zgt2c4LjQ7UymcQjzVMkNtnfKZMk0QyJBofS6A6mYo/KZKGes+jDwCQcH
	 fLuwImSLxduA5xp974UBaywIGYjeX+Ltp6c3+aQGzcSY5fCB3CTNhEHjAfAIVDzlp9hit
	 sCjDl8X3WJoezWCnAfnJZYCD9eugglGakdEuRKTuvthY8MkKO7AhgZ5Koe4JlBIyFdgQ0
	 /OlmpTyqDJP2+hxysTtInjF403o5yZkVzqqv9lYuIRekaUQF3xHs27Pu3zVAk1MdsaaNb
	 DYHyjFIopgwlpkwJBQMcnIDYexmgJQSbNCSH0vtGlATX6/qtanRRWuPKDwmIdTRCvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="iXCD6d/5";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0360606A321
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0360606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=iXCD6d/5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38190551625so3601973eec.1
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611126; x=1797215926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=iXCD6d/53+Pfo5r8kbiLXsSbjEeb6VKtSv3JePqrqVNtRT33aNmLfEUWjWA/mEVNN2
         hldA4OFpVHJl04n3R+jlLCP0/Xgf/Z8l0tYUDfcnQ4KAntrCh5ihcCowPJTXvsQ15xIe
         EllFYEdo0iaS5UCbV8GTWKuLUv/dt8MQXUzrllBi5UL3/dqB445Ln1Mt7CK+qMdZGCHd
         T5hilMI3D6G4As/4fQbTt5/iHbuFjWsvmH5MDL2p43SAr9EGLs1lpnwBdmodS9DqSCmS
         ULEevLNqWV/yHC8PsdAwkWm2HeOScy7EzLNQTZLBWrGJQe7sNFEKqVenm/YHQg9N+lAT
         azbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611126; x=1797215926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=IVeeZXB3kb3gkTSpPkbtCxqWc+RMMzQrqTGAsbWVbtgkwINAF0t1huJCt1+UaODddy
         hzAhZsh/SAF8Ye/w8+mplAs9PVayC7m8Uvf6t2W4myECIoSz1loNXPKcen4HLqMh0AUX
         aaDO1hgJtAP4snpUN87whoy4JKJ6UXsQATRmPCoAlScggY8RSsifWBtvMcY+ZW2EY+V1
         NktOwCEOZ6i0zcFkfmdOT7MVO5xRmUAAU3s9ouFWfuRNLX6MCZKwPs7PE8Ey/uZ6Jp7Z
         rgii4x1IS3JH7jy7mL6Pis+4fG+eoOVrSwnYe4RKXTwIkYLooOHZEPEOpuzUfBr2vm6R
         H2gw==
X-Forwarded-Encrypted: i=1; AL+hErETbapyuFeqrXs7eqpWu/lLqobibXqs8Ny6SAmyDgYj0wwxn1tCpWR0NbfPVe6MtCQjPsjoiKjSQiwd@vger.kernel.org
X-Gm-Message-State: AB4q+uHCVcHvE+zK3msmLcRySuR2Vdr3cwJ8BsnzBusKUKUwT6U/5yTX
	OR/sMhqW582LDS/opnnuL/GO4cOKeLrv/5hNQAROvIHXRVUAPCvWOnAE6yMIQbowYWU=
X-Gm-Gg: AZFdTZex4YPwGWIrwAaih1oRwS+nm+Ys+YoNjpVd2UtTaMURhwn7w+ec4u6gj3wY8Eh
	A94rHSueARiXdyjX+FEJGK7Uf6sMkd7mX4J5R5yMkaJC7ECOTjkNJBnNhQmi3ncInYCUJ9YMz3r
	m4a6oorVQNh0CoezqK8ck0bKSaTEoD0riJM9Nli7Kyf+WQMpVmLZ4MFCeDuAjlrLOMmg8raIPDX
	3CRVJ9ptMZ2WisP5o5CZ8fU95CQYx1I2Aw9XVj0ZQwEg7hMGpHEQmX/4t/B6sxTE2LSuhrnNv8A
	88rBSSCQaScadOL73UX9jwGGSZ+jOcb0okm9vYGGSC2YHFyCQJgdLsa+a0IMs/LpAMNxJgzIw7/
	YvuPiro/LCsJ/BxOvLrCKcD7MkvnawxiPhlp55RAxWzPv5B/SWbk0lMLLxQDaPcGiUM3fHoCDMD
	XnAT2F66jeCIEnVpo6lgm8saSvQU5WubfGvwkO1nn7X1UkOYqjR76Xmyt6n2Fv+BhIDm3A92hkz
	b0ZTecaHqA+6kKfU1vfMIsw7kky4sJ19g0NXo2LmgAsUSpsjXHRpAS8fC500d/Cf7ORqCmULeIY
	iDYafpTi5nKpjJ17gTE7Qj2r+oNN7yBcMkhmqwqF8q6cxTNdrYUYFIdYGaqmilFXQwqn
X-Received: by 2002:a05:7301:424c:b0:386:b801:cd06 with SMTP id 5a478bee46e88-3875223ac41mr8125813eec.40.1796611125967;
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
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
Subject: [PATCH v13 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Mon,  7 Dec 2026 10:35:47 +0800
Message-Id: <20261207023553.4591-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5f5ea62566350..b1ae9dd7f8b27 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -183,7 +183,73 @@ __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	_pcp_wrap(__percpu_write_8, pcp, val)
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, val)
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, val)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
-- 
2.39.5

