Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701838;
	b=hkNzSyZbPYz3gRKZPmFr1/I7Ft37Jt04ZXq+zRpT7TlkUEXbeK/HZEntIeBqBuz76g/d
	 1OxjJDmYkFKOYbJXa5C4OMiaszM6qX2gMkaZi6+opoaMbTB9Fed0UDB/OeUYdVYk7y65/
	 5gebRw7jdB/Fi+t3LP1lCO085I/lJ9Ke6qd6Zfx4Y5TJSfecXTtA8V8F9pf/VFdtEQRlC
	 v1LxgpSIDZUMoSCiw+ycMxTNuahDpbc4/F+6hMQFzvNOBpoZzkhr+wMU5VwIVsNudRYEz
	 tthfVko4i+Yvm7yjGleTLCygSuxeFEgp/5j4bSSHo69ODkpWZdEUk/Uubc1AhY7xsvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
	b=SJxqbK9jGLeRtT3nB0AlBKFQSEyowZl4E2lWKWH7YgsXlkhtRcJNZPg+RnEEWNvovOMw
	 xrSSDNE/ugtTrjWgYzc/KbmOWrJ+f1l1pIWJFhPDD+z7hBuHAhzw18xgyia2BKU4wahg5
	 xblCEnS2xintbQ9LZTNPkarXZniTshF5tQ6OV1/0wpAHVofWvAdWQSvq/LGi5StfaJjVt
	 tGOaJrrTWof/AFTEWH6vhwirFMD8nqeZWUnX4TF/Lm+1GkQ6CRHiopHv1Gm7lQHa8kXKI
	 9Oz0tq3rhtg6sFSc4vQIB/8da1w2SP0LEedaReRfXcL1szb6bOuYdY8xHvxmufGcsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fhUEOsnL;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9AF606A330
	for <linux-arch@vger.kernel.org>; Tue,  8 Dec 2026 03:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9AF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fhUEOsnL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so1578288b3a.3
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 19:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701838; x=1797306638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=fhUEOsnLMuvIJegp87/j9ukbriIX4HcGmn4soojq9ClZ1L3k7VV4YXNAVtS2b586Mx
         +oWO67ZIk8s6O2MPhf1Rlnfiex3i4XWE2Y6wCqpPh9psSf/kympCJjWxAOzTvCPdt370
         SColBrcrYIX85pnVXOrx26mAbxBuR+riy9iEzOT8dxJfEdTcf7/P2960BUd1+F/pisM9
         dei6g3PrVbahdtj50x04wBQTQiMLRVn/kDyC0Kq8Fyclg06qBTvpXHOBbgzivxS5QZI1
         gGMquzvPi2ePT6ysvyWzIIBcFJM0O6a5Ogwc9IOGwiIKzxJN5KZyD0wtWxo2juzLT1Kt
         aPFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701838; x=1797306638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=VIsNmMKHIHv6EBXkfI8ygWdRpgyQ7JBDKoX2mmd5tBcQTcbGrM7taXTrGtmpHIflUo
         qmkKYee9lhxNhLiRcZakbIw6gM0KBGCyZ7OkBkJJsyryxpNcnlPbTG2RBWmV43pxhKTb
         UX/cDoYX2ChZIoxF5kFImqMCpO3nGwnTn7pRRIALXjB7Dp+KO1/miKt+ItiOwg7CfYVv
         IK/vxM20UwdYwYJmKpwbh2OgV3EIYm0hgEqAAvhfUx+EM/M7xosLhp7XJv82jHeXswcS
         Tc8appNdCSvIIAwBPzAkR//SDzPqjgsuecBi7cpZxTsXZmeEj9AeaDLCFSKmBke2vw7O
         UGHg==
X-Forwarded-Encrypted: i=1; AL+hErFORyQtQ883eIArJ4U6C9fNdaLurGwjU64Q0pj972xKOS9nEQkSVGRWKRQ/WSVtMBp6oU6T51ir3VVF@vger.kernel.org
X-Gm-Message-State: APuU4Z+armF6go+YUaURNE4xhQ/hwicegd4Q2NEuE75WybQq0OSdaStK
	Z9Resq0ByM1UeV+sbOYZQP7R+mK3P7ADYW4Vgs5UxvdAJ9wpMZ5T797UulirzFDaMyE=
X-Gm-Gg: AZFdTZdOXwN7+xNRKw9kW9tTOCeCpS6DYC0yVRePhsBJmIfEiVPUlgyfFe071CuajKn
	lxJPkJaFSJkz83qjkPygcj+Pul5aD0zlL72jZ8nNqvuQNO9ClINhkPEEYECJ7iRAYUTe8j6SSmx
	ZLnl0TCgBeKHwhQ9q/KI2121WJ+hjfMtxmUFb5+6gb333RR+5LJ3v2qTNLhlxdTi7OSHt36Oubp
	dB5Yfeenm/C4oA6ytwU3knwTwf3/x1y4RrJu3gDWWVriMdJCANX1MAr+gEpszUs++OrFWyAa2p9
	osB0fMX6YoOmArGOpqPBIUZ+4qQjChnU7XogBJKhrhdjuElcynUj511V6CUgp1596sYLIYfATBL
	H0ybJhgGkA/Wk7Lq9ATLRSyw+/Ne293e2bI4W09Vn4vJnmWBol2ZJ/iMNLKwaSwf1tjUgJuAeBz
	vgfuTyEhwGBLHE/cVioGZ841u0zWhxMhHOOSDCkSnZAv/RPhkLd9xYNDSQyMN0iOBn2xth/yvyb
	yPAvmr4MVyBgU49LKfKXT375DxCZ9S/P9XxH6/YAo0PWVouID5EbN2STEuJ7KUdtTBQxBXONyA1
	b6n2yn+rFdviy1A+4fHnldUb4Zn/c5xsFqAhia8xQ/zrJ9MdgYprOPUhBJMnButBQDA=
X-Received: by 2002:a05:6a00:2e97:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8de2e5cdf66mr11771881b3a.51.1796701837583;
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm7043838b3a.18.2026.12.07.19.50.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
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
Subject: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Date: Tue,  8 Dec 2026 11:49:23 +0800
Message-Id: <20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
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

The native-width and subword AMOCAS paths duplicate the per-CPU address
handling and operand constraints. This is a cleanup suggested in review,
with no functional change.

Factor out the shared assembly while preserving the expected-value
input/output constraint and helper interfaces.

Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
preemptible this_cpu cmpxchg operations".

 arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 275abdd1c5a76..1bb2d7e5d992d 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		".option push\n"					\
+		".option arch, +" isa "\n"				\
+		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
+		".option pop\n"						\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "+&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
+		: "memory");						\
+} while (0)
+
 #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
 static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 			   unsigned long new)				\
 {									\
-	__PCPU_OP_CONTEXT();						\
 	u##sz ret = (u##sz)old;						\
 									\
 	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas\n"			\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
 	} else {							\
+		__PCPU_OP_CONTEXT();					\
 		const long cmp = (long)(s##sz)(u##sz)old;		\
 		unsigned long rc;					\
 									\
@@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		__PCPU_OP_CONTEXT();					\
-									\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas, +zabha\n"		\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
+				(u##sz)new);				\
 	} else {							\
 		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
 		const unsigned long old_field =				\
@@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_AMOCAS
 #undef __PERCPU_CMPXCHG_CASE
 #undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT

base-commit: 3e9715c757358569d1fadd1231c04667139d0055
-- 
2.39.5

