Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611191;
	b=riTNXUAIa2Bq7Eb6W/+cCDdKrK14Mheshe5AF4veu7As9k/tEP1aqWCbtTM+DC6fv92H
	 +iWALSNmYo/xcgVudEQ95JGY6/T563FjO5NVN+d4FThI9B+83HJLwEDfpmG6oXdaRLBa0
	 LoA8dqZBdSIIcU0BIgbiq4S21NS2XCx8U2L5jU4bvZuIu0osj7tpTOP9P97p4H8CYGlEC
	 R7f0IaBwzmN/cRUgSzqPzmn13aH4g1bbs6Y12J3xRq6NloGKH34GqE3LtSSsJOHt0gnDR
	 CqZtWMA8c3k0Wo2xMLZJUCpAv1Vq+kvAo6NzjC1sycrZTpD68h1Pfnq/HT2E8X6wX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
	b=hCGF1eopYRWwqdth4+yHLd07SJmwIZYFVXXLBO6ozi3zGuPfdCdvv4Lio1lH0hcXrHTi
	 BSdSIQUbeU6aManomHjO8645b60dmYH2b+VDz29wg8clORxaQz23PMy6iVm8+QY88CAJn
	 78Et0D3sCquY2M0v+dAMug18atu4qYE6nDK4JvUG1RbrbZkSfXNjDfyCklbn+Lt0WhYRP
	 +xdXL5qjURb/8GaN4+EGe3f8Vu9+WshUs0v61wfAhLCTNEscdLC9fqOPNH0bN+6/8vVgc
	 UCG+3fuVWcB9XET+SirFNmRZe4IegSXYR+ai4dpEKDLDfzbOk7nBuNBpvc3w6bclg2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NUqzpHNG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1091A606A322
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1091A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NUqzpHNG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e1934so3000543eec.1
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611190; x=1797215990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=NUqzpHNGmElyJz1ydpR24+SRQgTbQWfKy62MsXkgVXUcKiLWcrDiJUtnGtT/m13o71
         VS3QOduAUvarBsobfPUDdLdIy2WETH09zfoHThF+lOaFnqo9xSdbYrS6DeNMEeE1WWCk
         TUrPbX2wgJ97eW+TiOJ83/iFxUPnMXQ9KjlK+9Lu1R2O/05d4PFXy91iDMCEz7ZVvcj0
         Sp2kY5Nh5ctO1glfYiUiSpR/23XV74iMvp9h2fL2sswksd+jJW9GDZ5IJNDKFLrGkhjV
         xfTS3ZILLWaFURg2pqZ0+IB8sm4YgHaJq0QA0fiodE7bARqNKbv3nujNck/Cph4luf1b
         T0rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611190; x=1797215990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=S4oCvgOLO9YGIyazDZ44RRefykaEQRAmcZ4SQ6k+4qwKqh09MCTMJYNFfBKsfR9gVY
         Jvn8KfjX1pgv4zdWKXFbZNNOFW4Hcj5bn2YXhBrpaeuxmDo+BK1jxx5qox2SK8eMI3AY
         pwnmlXvry9/QDkyVnAu76shX2dA9F9Yr7I4Ki56nwrkMKaxfT/nTKpgUzNU60VTKDbJS
         1HzJnGdXC5FAfP03aarT7eAprYZTmFU4BXJB+3JjiQspj1L8vmwVcHdJEPKHsHmSDd4Q
         5OwIJfFh6bj1CjE9of17PBt9p6jm19E3tm/NBR7dBTFWelAmqu8VEDdaROkkYMHstlR0
         MKdA==
X-Forwarded-Encrypted: i=1; AL+hErGTJ+OQGd1xrv++27wJlSPfrz5aArtKXkcXfBIWI0qG5Vx7p7VjUtOi2vtXS8LUIo/ocZWvMsgnrFZ/@vger.kernel.org
X-Gm-Message-State: AB4q+uHIymijouuGoXh9drEdsJYdxQ+uL462+0nz0Gj9tbhnwrbakIfs
	2ISKKTENMMZDGLCfeAtrCkxFnWdCbo+t08nPW3UpcTXBQoxcmWYD/xc5vlMMnQywKCo=
X-Gm-Gg: AZFdTZe8NvqhLBdfqkjbahYBvAXod4ViGN6yaD07gWCiLiBqb42eRRldqOO/yzsk0+G
	DWDl2tzILfbYiee4d/u5ya7EdnQd64ImmKMirFDKFDO8Y4aGRFtk0TMrcBvrxhqEbgC8pvOXQXU
	a/Mm0JngX9qZXknne7QnHWDhToEkbYPRNJ3slw3AbhjrKbWFMjDfipPW3b/T+wCFCTxR75WXy62
	T+0u8/ON1nxIJrmXEal8/nYjkDnb81fRNau+jrPT/OxqOsJliLEEDX4X4uE52WViouFujQ5octa
	TS2qh5LvnR2T96KJR38hzqRY1ojjUB1viL+5oxOWJT0fT8f0b7Czl+CG/RLSqrm9EA5gnA3sfT1
	P3L2CTgptcmPzkzcGtHsMnESFMaF/cBLPPEs8ukersBZ/wVeLgcQunuQ/RJdDcifmnbAQiQxBwK
	pTtS9YrjRmn/DC8KX4xv5u3EsAmuMGTP9x0SbgHoJcYDfgqgztZYKbMx0xqftqvppj9b+E3jd4+
	EgpKIdFb0J2WdTyA9HOLoPhwMRj2SRTzpn5HVE9+fJSBEHoRyno61FIAUX0vgSqcdFhxYhF+OUq
	Di6jarK7shMllmt3pBwnV+mqF1xK6K5Sfs7yN54Eh0TQmw/WqC4YhdcpLPDMiUYJ94Zk+Q==
X-Received: by 2002:a05:693c:88c4:10b0:389:9f1e:2354 with SMTP id 5a478bee46e88-3899f1e4bdfmr1352254eec.34.1796611190011;
        Sun, 06 Dec 2026 18:39:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:49 -0800 (PST)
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
Subject: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Mon,  7 Dec 2026 10:35:51 +0800
Message-Id: <20261207023553.4591-9-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 18dcf921814cf..fc8b0c69e13f4 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		const long cmp = (long)(s##sz)(u##sz)old;		\
+		unsigned long rc;					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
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
+__PERCPU_CMPXCHG_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d)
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
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		__PCPU_OP_CONTEXT();					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
+		const unsigned long old_field =				\
+			(old & field_mask) << shift;			\
+		const unsigned long new_field =				\
+			(new & field_mask) << shift;			\
+		unsigned long ret32, tmp;				\
+									\
+		__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"		\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n",			\
+			ret32, tmp, pcp32,				\
+			[mask] "r" (mask), [old] "r" (old_field),	\
+			[new] "r" (new_field), [inv_mask] "r" (~mask));	\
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
@@ -352,6 +460,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -359,6 +483,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5

