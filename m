Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306223;
	b=Sqiuijg4AaQlFucwEM3OrR3j7jtx+oKA1gkV0HpjogSGuaDvAYYGv4Bwb6+syj8fPCuK
	 u+CHhk8h82SJh38xXou2FFTzHWKAt04Vwx1c+QXgLANWCrn2Qam0/Km92oMrrYPizg/sx
	 k+rWwx3n7VBSBlTV/jAxAQwgPm+ES31ZOX3VgXILG9gdExWytMdh+v1HaD62drqCno501
	 PhiF4K5BVJVWM3QakG693bcwFsbApkyZTvQ4c5xnyZmDe8fZD3YtoMygyb78xN12j4lwJ
	 30TvIkStvW+TYwnpAmBjW9R1Ip4pisViKpWFbpDzK/dVBhkN7WLe/QJ0vzKrp7vIQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
	b=TFkH9xIFB0BjNGReqTHKKhFUfWb/yCCNHdjOC1JXUsGKPq1zELrFN8IuGt53GvnGQFBw
	 54BngCOcA0Zd5Us4gedCKsV9WHADCJ/JETogwmX1O6o9KzCL4CkOMq3bo/J1OqKX9vKBP
	 z9WtmelPWDcZ4RT8LU3e+FY5vKMZye487iVQdT580TJAv0JgAU4LZstodXP52s4kusUgZ
	 61+Xc5LNGJ7tmDrV6QlL3Dd9/goWfG9Nnhfdqv5n36NNcvdIa7UX2gSik7jU/TEt8mfDw
	 4PV8yvMBZsZWt3fVeYeDqbes5wmIEt8C+NvGDcG0ft8xIK9qrMSBsyvC8nw/JGEwgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C093606A32C
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C093606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so7697606b3a.1
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=cFCgYJywIBsuIKB8GEcC3Z4wNk9NiRtAz4vwF2Vy7i//G8+IvozkUAIvbyOsRSgWFV
         qd9DfZQCAc36xpTosLSO6zfCHid9oU9EsFugPM/LsoUULdYZ36/FMhehbFpnUKaQjE0P
         UtbKMQ4jyN5SwiKf5pfuc9A6lc9beU8SOuSSv4z9ezv2BFWiB7qc4OzVztBoG1DSN59C
         W2cvYAUXJp2f+ovZVaoNR6Zzwmqdb6+eBMU+UbfegiSDgXMAGE/yBFEgqQM+VCQhNU13
         3+RiSkBUnwRLHwj6hoM/MDi+ToPq9mLWY6NtRJ2m+9ndbg/FPeEt0nw+OZ+A/6S3L77r
         JiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=2OJQYVtqnGazD8aavHe0a6ZWMl+SQQkkpFXZ1nVvqCf0RmsGetuzRlVD/QfbsqJnpC
         qGKUUYBVwF46xxGDMCfSb3/NndWbeY9NYzNWtIHLpG0f5NJkrijBs9r2cng3vrKshp5Z
         7mRPUUzMCtAndSBZNHvyGqOgAH815RjH0bKOYyAstfVswaKOY2WRSJJXfALf6NpKSkvq
         oLpvHMHCihBMVbg+ATshUjVjDJQs1z3WqS/LpqQuehVSwwaFfhrNm3Xy8T1ZT/FqEpUa
         DNC2v0SV1Hj1TGx+Zv5g9/eSLZUHyI8vjDn93f5LbjOJvhPbvkNeB/Opsl9DbwRZU9k+
         mtdw==
X-Forwarded-Encrypted: i=1; AL+hErF6/La8ZLdZYEyGOmxl/rqxKgUlwsfQElBRWuim+gnUrIj9tLcaVuDiAIqLWBwxoIlDxJs+jtfbgIE+@vger.kernel.org
X-Gm-Message-State: APuU4Z9FiTgDU9IVCjIySD9a8D+2xnfZZagpmkSoaOOwPjPZtqQtxDSl
	apnS5Tp9Q/wKrjEX8JEvMMIG3Ws3pispBTs6c7IgsdAW4OlVMTnkStIr26l0b7jLOks=
X-Gm-Gg: AZFdTZfBCKMvZaNVLUJlzYSDOsKylvwYDY9l520JO6Wmk3DLjGoZsTy5orckfBK0/yf
	covsdvDIZmryB2PtcebrWOEFUHQHe2JWZKyxxUg5scPrMX2m8OVxCUF33Fiw++sMgS0xlI7xRfr
	+1ykzsWXEDFfJ/63F9K+PG4+/hqjxoKbWd5n7exXmiib45IXHvD9j7USRaRR7uKaIpUWIKMBLCJ
	Rt9r1N/24npwT6jcVFbuqXixj4cMjySSLno23BNENkBJhQwcI0UdhODwkE8xvZINvuhQs3LmdcR
	5tkQAsmS1+Dg7a33+3bIvLLbNbSkOmlaHs6glWM1LatSTB+4ppI6jl0PQLVzOhmTnQCdRYiiq/r
	mDwfr4nxp+pQ95NAxJEVOMr52gkpDpJk5d/PmCikl/gUcq44eoVHBjAk/0z/9E/rcFDqV5+0hfu
	IenAN9qbczI6MmBiMTUM3E2duaU4j+qaE40GSsZ6yXdrL122eEmu1QeoQiafwyFJmQc2p7qgbDb
	eHsYqsgaAMZ6skB4/Qv8aM/9tLF7nejRWwdSx73OKrqjrV22R1K/Dk0nPh2LthVncJZ4QlsleNR
	YaG4+v7mZwBT48HNrovPsthJqtz5yEgCWbmEJBINKC9v1YP9Ln5vWO55glILFsL3LdA9
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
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
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
