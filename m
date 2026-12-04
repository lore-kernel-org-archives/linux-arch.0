Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374952;
	b=TftWiRYUAUwocSaxjR0eQrMrSuEkXD3kW5dm03HPSs6VrRWeDbD+aw1skFPUT7MwJlP2
	 DqtByxbUieUqlvgJ69ACaX/Fpz3nE/pcf1PA5118xAR9ALTeAwAfz1AC2+a0Q3e30IoYb
	 YP8VXzRJYdW3OQXWPcSQj+hjWkqm7i5NmvlQDAOtxfOeB5iiPGgb4IKMXCTUDCJkwwqGE
	 e9YKI6mq8Uh5nE/vdm69Y5ZKZh+rLa60/eStL8PCOlnJBBQ0C/s236wnIPhDYzE/Po97F
	 1vUwxg2EvRM6V5qODHiGWyp52rIixNQiwBV5L65InGziF7OO1l7O7gSWNH4bLqy60+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=3/MqciPNz2Ts/JqPR5AZrJIp8b+59DFy9vhF+32hxNA1e09SmhkIBqv83Frkqwx051Y6
	 zMKAIIdOl3gawSRj3iZXhdBMO2CbtcVco7bnoXahu7UE71iWzdk7XmO/yQZv0+soNP11A
	 14D1+QxxUhMUiE4QRfLveFSmgRW1hKKXxNhYQv/osmlCdp+rfgDtLJCspygxDYkrxC5Lt
	 mEdmjkWQ0Y66qeU9vzQeaUyDQkwQxpLpocdk7vGNW6r53CRA3V6nDqAfCwpMiemg97XAr
	 vBAXUwuXsXLJSD7wChjdS2YIlgXc1LbAJZPIh/qJYNwmRQRiFZm6zsWEOKPe7FXwJXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B716606A334
	for <linux-arch@vger.kernel.org>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B716606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso436379a91.0
        for <linux-arch@vger.kernel.org>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=gN9nkOCnTghuHm+J10PMOb9k57qknPW4IFskJPwbc7aQST6/j15mf6ZhP4b0FBt+xY
         KLX1Sq+pa3QyAAnm8m9rHL7J4NiW8Upw4XSfMordLNlMpy7GcsTKB+ixWMf0h6iOsWVl
         ZnLuyqviMLrkbCXneMdnVv1UTdfPSESBoMMddlFV2oyylFZlUf1ZUMPUx60ssV77jcuA
         4nhjASGUfPmn4zXZ4t9HGejhht4zoSy9V2UcOW+s6Ia5mxD2uQIG0QF/nof8soNmcDUI
         8o55sK4pvm75VriADwGcGjGKx+i+T8SjWbNm7SxFhG7fTpAtdIgXFt1Hbul21LaKVXxH
         IkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=mjdqlT2gTN82FZZhorm8KMQtNkquho546JmXf5lONoz86YstR8wiYppV5K6ljZOCbT
         yTTkmZLGSzCQGPGGMMGZZBpYwfBug3r/fIUv4QS5Hz2KRPJBGbce7Kt2Alq5/0o2vIQS
         RbMFowP8zzk8XasffUvwV7bXlLQIpnZQjw/V0EC4XztN/ZwC50qSXXBgDU+S8ry68fBR
         Ht8sxQkB45EtaDuI8WkRv4YcnlIEN9DKnPlQU51B/6KwHlVvNbpSB/nGc7Z7k6fKdghG
         xy+jPlnUZtkdJfihCrYK8J9qJm/27h8i+ROUQPvYGeWvRRXGrpt98LIDfA28J1camQFb
         4b7A==
X-Forwarded-Encrypted: i=1; AL+hErGKCmCBrVjgjqMrFazyf2wXzxy0ndn80TXJPaTrUZId6GNLI06yb0r2Ntz307MTOUSFCCegTCA9HOr+@vger.kernel.org
X-Gm-Message-State: APuU4Z8htkSKjVHBkqETRd4E3Fz/pmQYnZW2F3TWmYIKT5/J7TWlVOAp
	azLv7EzGZ9qud56i3RnNgQiBK+2fmPkj/XQ5SfhrYQ7yoj0ttrSOou9rtmscTyIAcaQ=
X-Gm-Gg: AZFdTZdPyzDZN0T9KBRicIKhoZ+wOSpRO7AJN3SuPlcht0rcWHeadtZN6VKRN8v/nq5
	joFw4ibpKYpKi3eUHFhRL/98zQs3JjePTQaa/0BsIv+ik2pZDDG8mObWbLRJKdeds/fObIVR8Oy
	mHDNeH8u+HYd2ee9Rke7wghzwmWQd4MZJKjfwlEmBGZjZLFeVf95EF1P5ppRwyyjGB79iUZ5Iky
	t9BXtooG8jtXuFfYalttTI2Kv3goV1w8uNrpnTN7ThsKOeJiVj8Z9AzaU5Lf6rqe/WAnvzvOtan
	qgWPUZY76r1WXsOcbxA3Jcae5HzAi3r8rWRc/JgYWzwSGw5s0oy+ERCWtqnjCjPgLITAzKy798A
	+J6tOpTmDhdRjIqFlffKlIsvLRZOwVgP/Zx28gV5SXgqECl7VW/ShbwdXaef1vPrccNEq5YtU2w
	ciCF1grEGX8ueSpKUzN+tzPnKbkcv8c6Na/DAIS+BsQh9pO0QOBM8Wr3nQ0/wOloXNufvuHIj+j
	OlqtjAkKDtDDOBuaiRZFNeQ3QpypNPPJQ9/ydsQ9FHxUTabNb6coPg+F/GS2Fm8paGgITURa23P
	p+GtHxBuqN/1TFIX9hICJ3wtR+HphqQRi9J/0fIBB2ahnSvZYXkNW4yFWkOXdlxRFag=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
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
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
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

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5

