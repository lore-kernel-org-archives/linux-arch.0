Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611226;
	b=olLGj0MLSQOr33PCP2tSclmPpG9lkJp3rlRFvbrA9Cz0p5/ZwfLYFBEj4mYWw4nu80hF
	 zzExBUWpX16ffatxkQ1WJei8S748cKbOa8AHuECFu1MFPTVvgmUJgkYnELjUyMbfThZuy
	 8jG8GS7uKSqYrL44rqav+2RyNlW5inIj2ex14y7DiumIQimQ0omdWvUFmRQooGLFaZw5y
	 cRP9o23k5UcfgdGSriZaAKn14WVc3vBMjAPcsA0TcprpW0POt2+NHiOqc0Pk/k++9o0eJ
	 kgY09J1cwMP91PmU2eEPMPkuxAyB4vLc2A0YAHILBcn3KToqcrquTCkpEpDAjDaAhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=JAgKQUB688ekq/7RqXtZKK+e6mUGv35X9SyxIuI4ZqNeMLHKHvB1LBpLmvXfMUo6H8lr
	 FLNgU4fwwWxUWBJaZFvwxZDltvn6IUAz5sbMUMaxBu4cPQntDPxEwXo36DmwWhEAjIPjX
	 2l+pWfpNYn6mh8cwSefn+77JaSIK9e+sdpvGZ10U+B8pd75BC2CgW6h3G6/EugKXnDAUy
	 OumwpgQRB6l1OuxiOZmW4kJeWSZArneQvblgESHXUxD0xI6WnOHgE4BCkciSBddS2DkH0
	 xUpvDioiZQd0ohPmdkDX7NxrVzfpikynd1ictkfqzJLcKe1Pg5AVOQFSQUS9FIdM8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B41606A692
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B41606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387504e1934so3000896eec.1
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=aTrwdyrTt75JW4ZoM5fDowB/nI+rFHb1+Y4euBL0756l4KfMK2EumIBHBdUoOU+zV2
         cy00aV1i6jZO8itBYs4avfOPLwjIYBDYZKCfKO6haWQL2rOGHnW1SUum+hFkICMW2K6x
         lHmFqTVtCCVwN0YVXpkJtqylKfoEd3IRCbdIWXqOlcd4HwRmSINXDaOiRdd1lbUeFoDq
         HScIyWPku1m0sTdTjORcAqwnas46FzBWGZdOb+rhqOTjzHXzHeiRyAMqJbOj2++mgRuY
         1jdNQidPvdfojZvusw3tVWUGi7xbfyvVaC8Vgwbx6UuBxXYci7bDWNmPU3JrECEKUvfp
         e6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=TpbIvMcMFmeT9Z0PQCljiZC0BV34HwmIqgs3qIC7uLQUKoR3pNrXbKLOQ+4tW7i1i+
         7Z0CkUYic35ARGzYF2Tpg8oW9SbpdpQNe6o0V6rtVimtnULgw7aD5DuLY2GYbLlvGcF8
         ctgQP3lczc2nDyxYHrZXPTU8hjWBFcrKtiTSgMNa14VmTT/NmcARwFs8zemaVwaXCeC+
         d9tv76P24WUKtxHwSSD2I4Lq2g8GoHUBRntVrAUr89RqtH5J+dVY0U3OOt/G5/dlnUOn
         JHYl2/p3iqb48KpP9fc8xN+8oqiMqrAPSdcg422bP1Lh0pNBNUstWSzXSMY3auDdk9IF
         cCYQ==
X-Forwarded-Encrypted: i=1; AL+hErGQliROsPJEcuE9Sc7vj06/bklbQuAA6qkFX/z46zAAT4/GLyjfFhTVVa/Uzq7MP91SeXw4WYPqSX+S@vger.kernel.org
X-Gm-Message-State: AB4q+uF0IxkISA1Qd7Jzr0yZdnOJeqpzzcvIsvJKmz+JZc/e1Rig9HCC
	cPu14B3lDsBBQhpRChDIIl+ZFR17UBQQv+i3M0xdw0tvZx+h8czqxZHPvteHYQdi3Mk=
X-Gm-Gg: AZFdTZf3LSelagIqdjv5Ob2JTfpfr23G0y6X8o6ye1usdxfWwpkmVkpyHKXjeYMB0UO
	lkT9svys48V7kjVdC3IfRQo7Uqe3YtF+ESPk2TbmCTdmCWXRlQixynIoW5NoV7Y9ca7Pw5JLlBM
	zlYrcjTMTcYEpgfjxHhPz6dHkRN3HTkhh0ZE4j6NaD+SyCbTuIw7GxXKEjdU9ZC/wQNJFzg19Sx
	n5ZXmadKXiq0/E72+VsupsCTbvdGBv114TfKxeqTI6XaLpUzVUSqnyxeK497YF/5R0JVVrxuc6F
	tZXIm/Ua2p8pDBvO4I42C1zlJHJ6j7du/yLyb+aCy2Zuk0i77BnLcfac4zZ4VkzpwHH8nzP2y7i
	OYl0N4LaOCz9L1tmfc8MlcCRGlgUOKbeohOCuoAGSVdKOG425a/WjhR1EYgTPz9rzTg3uJDzb6Q
	YeZUvi5nq7HPTgKE95ssMU94HjWNMqN9ow62yD7d7YPOoTCkMbZPyK3V0J6M0H11dVcJW+2gSaS
	92phyiU6ztcQi/gM1p7fC8qbXkvK6r+ECJt4IwlXfVQDQPxPeK51iwuXNtRnQo0rZz7CbYsxVrv
	v7pzUNfyqi2Udh9V4GBKiZrtZsp3mdy5SGrCbz5bbqaAOqwmGY/bJ+wHeYddMuejp1Ttjg==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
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
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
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

