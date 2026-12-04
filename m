Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374885;
	b=O1GcWv+qusf+TlNm39mHfU15IPfDypY12ouhN1ZI7+B8KKL6mQiX3zbFocOxXUalkQi2
	 Q7FSUJWbd6ltcvBYV5NuwFCoSEugfDhTY6GbPLW+YqajcDvqzgf4GyFl38/wRHjoH2IF1
	 cdcQOiXaHVyZT9Xk9GuXsD2tdUKJ6xf4ovX46cvLLSnE187DVdwdTll3c0+5At+mnGcKG
	 YO8jSkSx5Cp2/MY/W98wkX30BUo6Qayu73xDYJLJkWJhH4TsJYYTpof3ZqLXNi7/m59++
	 PFIj1KjTE65CJKdXnNbR0+cNCVKBvjEQgQIXKa8dIS5AWw4RLAEjgeGoMyk5bHjSw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
	b=kFOQy2tGA6nuS2Xd6KscQ3nDxWcEInyUmnAK07rJfJuTjbcEpmFWEUH+dzL6JvWRn7Fq
	 uIZNNzeeiV83TLv5tXEgrfdnTY+BSUhz/+d3kYJSN9oGBH0il4r2wm9aOBeLdkpvX7vwQ
	 F0JohButFw3wSbOtkKupzjMjlJj4RVJgBh6AANvXJLUwwkHy8LGCM+FVmtM7iQxQJkZh6
	 TMJT2eZgrShMNH2QcKJSzrqJwFDcydive6/PIZ+iF4/ivr+AI2IxLNpkjT/Gfpf56KAjO
	 hBAaOSnfmcHFNxip34gc5hXxHPP0OQ2+qgywwXKFQPZHZtMv0leCiDyIq8BUA6/uhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7678A606A685
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7678A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso291309b3a.2
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=hdQkZfyND+PDJaHqJ3d3HXM73RD+igN5822uf3ZLxeZHa8ywMQXxR7do2bDCxqh3Lg
         eV7O3my8ABPT4Ylm0ksHayEzFRgysVtEcup6yt8TtvxeCOHOX/waNJ1e6ci0xNe/ILsz
         sCUjGB9IZobV/ZisyKirXX8LYYHtlrN1+y4dZTxSwkmP00bNHxGm0uogXZtgEccNfro/
         BDSjFqgFkyzBcR3oIj7GHat0272fLly5wH7NM5g33jfZTtWsh0Lwg0AnWjHiQ3T5HQ/+
         njUejTsZiNkYy+EJS+nM7eS5aRi7P40wc3pHdS+f0On4DaQUNprCiWWJqX03KZfHlnGB
         rBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=VU9cqDRwqo/+F+eVC2PjoOUxSMDOHF3Wq2P4h+Kw0/nJKTS8U9YrVOSpN9fLVb3WHR
         wL88MBadWUiQkmKM4QBdV/1oPwPWzmQ6P3+hnnMKi4m/lNvBWsAA7D+3t7pWf5ia+2sm
         zIgcNIxyXGFIoQ+MeqlCclPOzOUf4/3X3zSMcYyRBHahWC2TyLv0Jnx704bMINJxebn+
         intBxrNvuqKa+J6nnlA6DB5srJbYwud5weBeVLYK//qlhgKh9vvJTtj2xJBkM4EeSwfa
         mAqLo+9bS8rKR5zvoSVwSxho+FcIHEzRJRVKX5P+zHxDXL4okOj43WeIkYiWTMimIf6j
         jOIQ==
X-Forwarded-Encrypted: i=1; AL+hErFSQpRDZJFefiN0NIwWzN2lTi/iWdhR+94x9oV54tSqL6E5yBvh/4gX1gU6+liI47YoYHp0BI2mT/q8@vger.kernel.org
X-Gm-Message-State: APuU4Z9FaauZirMW1lT1ose/mhqlibzdEU9ZE6t60fxcrbn/KiqUhGRE
	pjQJiaKh8+BsUzXTvlmpFy9nuhjcvuijV/D7fF2/94u/3GNDBKha02xn1iYLsP2zNMU=
X-Gm-Gg: AZFdTZcvpCa9OADbqCOaoVAdGR2FH9BJrWrldM58p1Njl7d9QpTVpvadWJ2mM8JYT9c
	Stcl8KH+AjvF9PtSSXmSALZEF5lZWLr8+UjY/7hlDonSi7CJsjDa8uAR5nRVKNwW32rAhBENYTQ
	KUqP+3p/oqc5dXL9rgBxJEKRekiiwqFKqObObbreqNNRrvQdkdZ+YD33QEJ61QnwP2Z+W5AyUsG
	WxPtqUOYDc9KeMp42XvV4XXigXc6pSKO4xNvp0Mw1b5DD9hdRulyihlINBYbmew10hiMOL+V+++
	NAwp9+dnqYFvpi7iYRMPPWe7OPuR8864fIGbSzSgz/da8cifeIY4O1TGSwJ4mQyAeFdDXrQL1As
	y6mFuc7c9s1M1ABeo7Bw64LmhnlJLVFS5Ui6m4OyHq7fd3KpZvozIJ53/ulNQqchxs5D5ghW2n7
	cU0+E3OLMjgaSv7eipJnZrKqs5CGu1yIQ9MQDQ2TL2H27lIczPJhqIRVUx0Py+D9ijbNvzIxMai
	0O3tmAGLybgWHO/tdfNxApD68etQN2p9GfTAZCUZ6nP9YezHu5alYFyctiPBqr3QfcEJW7ay51H
	QrKYT5+XPZJem/6UIzb/MSy+s9BrlpUqb/05K8Au8XcRQrcKLZbB6EkSkAjyPYBMlSQ=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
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
-- 
2.39.5

