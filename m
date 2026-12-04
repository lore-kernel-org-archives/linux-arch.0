Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374869;
	b=k/Nh/5nuqWm/6eY/+F/quZzFRhDQOgfC+CmxUpNbmP9fOQsXDIjdMdE7GzpjvvBdKnSe
	 K/9WyXEm3nSqjM3L89HPXmzgpa1XfSLrPPYLaJnytvaxw8BnGe5iLuN+pRWFL8IFqiIPA
	 HFVUnDaoaiHpRojSBmXqFbmD/dPbDiMQaJPGKgY76lf9KFHHIQ63wgO1nbQF5pv638Qq7
	 RzlERCwftpliZYCNT0ZRRP0d4c5GyeoDZyjK5YKSc13nHdV6bzD2gd7VcuIX27ZrsaraF
	 WPqtlQWO0dML36YPDxzuTUKqhWGLCkqLq6pxifIQ6+TPKpJGwDG4TtZOq2GDsRnbhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
	b=XAQatIIvWXwsyVztOe/Wq2orKbQ5sr1tWYGcRkF6Us0wfHOFrmuBD/c2DcKfsHqkhcRh
	 iCRUiskmUMVzoqaSMG5pdLmIemk/s8xEuHzr/tDot4fQ9JmUzITW4C2LsiVcTiJRlh5EM
	 TpsJKXwb3MSn/FAJU6xB60Oc0zwDgIotO8ztj4uynpfaL73GX3X/P1MOGt6l4BvSqpVZ2
	 fubBP47Y6pH4J2IUKwCIO2Hjs2y1Alcc7M+kE8+PpIwP03Jc5x4HzHygiSXzVNh8K2/p0
	 4INr5bZi6rj5OILEHL3gXc4lmsDdkkdGCWFmLYK61XktvaRtKqLQwrjwZ6R/v/TBoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flJC48y6;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D59606A32D
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D59606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flJC48y6
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so421944a91.0
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374868; x=1796979668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=flJC48y67gVKr7FY1SH4D9Ov6YQktkynUro+d31M6Pp22M4V+8GJq86nO28ssI5gOH
         fJebsNPrQO/hk8CXucUbzGfhQrljaUqRNaAXkRFVZdOcb+oXhC1OOPpS8bCy76B25gQg
         /+W4NpZozgndn8epM5pg5y8hKr5clYby2kMvNiLuk5+oiRGboErgEcT5H/vyxlUXw7pV
         kEtasRXiMJ5kjG8BD83fSzgMfA35m49zJp+MXSP99UoJ7EWBL2IZyinvTMPC01RV/hYx
         b1ffmEG0uJgBUZQUCksQJmNEQG/sWPEbnZGrncy+Oh7DoKpQtzYpcdAYjcN2vI5zDO1K
         faEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374868; x=1796979668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=P14uIZUq2e35iwwCjxmETdynil/yDmhES+lsB0SmI3uqht0c9I6hPXCoCKSWUuaUVg
         U3t8Tv50CMbYV3DdD/6aw85Wt2mcaBd6hUPYEjZyLSg+tTBV0ldcKjQiN1iqxnXxDfLc
         ffmnHqIJ5k/63fE+0dx4lfzD4PwNgl6T4TnNXsjOeUQnC5mwMUry4MV3yoz26qn6kBLx
         6qYvG9f5cd9iLMRni1BEHJ8DsB1mi2PVMex7pTMMcnMtJ+luZlNpfTT2Y3lbiI0xnnUb
         g5mQN04XN/k0V3PmNvb8InefGvIy32osOvuELJ7Uga8M7sDIJ9rtL0ECwmVpBfszD0y8
         HP0w==
X-Forwarded-Encrypted: i=1; AL+hErGS+QO0IqoKxbqlsII7MpNW7ewrxYE+9KsegR1Q3cLX/9D7CFFUEDhpRlwgi7w5VZYk1ArefPzzDc8A@vger.kernel.org
X-Gm-Message-State: APuU4Z9eRhG7ss6anvkz7If0WLRF7Ekf570/RiJCgTqi59xud5Yfzpuo
	4Bwv2RV0oXCbiiZPtKcXFstwDMigIU5UWikXcUitvEhOZba2XfIhcudaRRsIpe6VRAk=
X-Gm-Gg: AZFdTZf7hlpwa/vean0AK2gdvygPNEnqOtObxu2g9dx591Jk3X/bnlWH9sBTBTBUdNx
	3UMY1sjaSoaENCyukksVSQT2zfC0OjvIv7BgUB874l0yyS8dee9nFQd/rrg4iY1lVKkjyeSe6nI
	ECgncd96WD7hdSfDxzfkdSzgLwOGbKI13FZOhDnJ6Af/EbWBBQOe2xWKDF5vCYjf8WNR2WZLwE4
	ZSuTu45t+HYZA+LoclJgc3pRvS4VW+xdIAAIV4q1uEQtlh6xjeQTUuegFurhdDtFt/bGYGUarF9
	cA4HcwgrhVQk0pCtGdEsfZiHZ0YlTYYUZuGB+Z/nH3pU1jeOXcK3p1FalxpwNAGyGm0J84dx4mO
	8+334l2FBGvD8Qmr4OZC8jR2FtP68AM4hUm7nt9h+3iSMJnzPN2AkjLGVW6yqvlUbPGgRwWzUmH
	fp2/zie+KCexfXVtJp52x77G7VDJrxEgJRU0BwVJLXHkuD0+JzXYTdHEUOokPSQ5m7kc1bpdkSU
	+K+E632meiUQR/cYBfVJGLpqTseMWjnOQrSiGeFraoaxWvYqI2tmVFFrTuYTE/XIN3Wd1Kfudfx
	8Fz1m2IvwQLAN6PbxnwIYYiN/ToR/YcBwss9+TY2koygkNLGyzD0nNffVqK2mmgmlNM=
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1179884a91.59.1796374867285;
        Fri, 04 Dec 2026 01:01:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:06 -0800 (PST)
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
Subject: [PATCH v12 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Fri,  4 Dec 2026 16:58:53 +0800
Message-Id: <20261204085859.42277-6-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d46a32c78c5dc..6d0a11b49563f 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -223,6 +223,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -243,6 +260,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

