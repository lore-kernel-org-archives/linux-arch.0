Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306292;
	b=MP9F1tVK43rCHPeAu8gCXq7ouJ7n6fph1tlC84ftBIU/IvB8SGd09RFzqOL08HgO9JFN
	 0RDuMTGsvSskyzZEnt7oHtwLdkCEY9WQDgz2m8us7D9eX0xDZjSiPIAMbH+7/LFfSKJCB
	 UqvtESVprOJuAFa+vjK7A791DqRhmffIvJAmlNFrsywWJE5kYWiORSEBxlu+a4On6KJ8e
	 kf7LjC9s7O/QV8sJIoOUOjW+6vf2oUt8+bgpMUoqeLh1ZWH7eHcnTpYToDh4PM3WSnncT
	 xBY1WbyrXhxWNtSmZcIfk68luBgwIcNGbqQh1IT+ZeEU+xORSTxXxTXJ3kZOwHvMymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
	b=DAGDlhwTtJdGCDndfUKu4Ga5F7uqvWWvM+sal1k4st+uHtn5g5pM3SJ7o0c4Ih3j7vks
	 drwgmBeD0fz5UMWvhuP6sDAwJnck4uloKdJL7J0M/Oyj3isz4EYOxriumWukgAI0gMH3Y
	 dTG6uRwbwiV4+uTT4KJ+knXVjCLWm0OLtoHAkwe4q2JS5xIqznX8n9yleX42+x+rLLs6j
	 C6qqneYz1a3vVZbS4pbbZWiDhBwDoObmiUfueY/uoYbw9s9SctQFmlSKa2N/daRHUVRsv
	 aDSxNhKSwXaAJj82bsJLSlgLrf/+tcCDlVbh0+GmDq6GBvDI8ZRwmzRSE9K19LBcuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC952606A32C
	for <linux-arch@vger.kernel.org>; Thu,  3 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC952606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so418052b3a.0
        for <linux-arch@vger.kernel.org>; Thu, 03 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=bsTKOtX6L70YyBL1VDx7M0GBfgGX3b2ebuZ+JJ4/Dn3zHqksJjXmV1N6DHxnjkopY/
         h0DXNDiXzCzqy5u4adKB21MXn/QcWvudYVZDmBTXEseel1SmV8REFprPlyoJbJApK7Xv
         irDLoZkqtIbmoGDgd3BQrZQGgi8NWo0o6Ou+I34J3Gyb+WknBhW/g205Xgyij/x6+Qax
         Rp342uNWFoae5KSZljTwPuL9zizb5JkhbLbPycQpWcSXpBXMS/+dPcKhUOE8YFYJB+7y
         BeyjMVVffFLQ4hM0qIZNf+II7zwPp+tpRtOmJ/kEb+NaDVofL4mlWk4KFjc6MkB4v3ro
         vilA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=stj2I8849/CvzeAJP781Q9SA+S3tx3HO5rmY2LFJZesXnXl906xTdjVuCw5joPLrgI
         uC4ZJONw6MyZYmlpFRM8ce5FQj9QWxUabxiAkPXbmHTM70N1Kpfb9Xnl5cBEy4SH3VNi
         0Bzjw/905pmpgioScQINSO+ff0id039WGj2ej2HuBG6S8/dQk+5mnb8EKVtSJpQpVc30
         7/cZOswfeQbetCAVcjcMV18ygvbqm7nVhukBdB0sONAIsXRLQ4eSiP05LlCI9KC9SA4c
         9tmkOMk9c326ac4gNaSnaOARzVwmeyXY1ezUYQJlJzU2aOwGUtK3ou3cKsbC3hvgtV9a
         32VA==
X-Forwarded-Encrypted: i=1; AL+hErFKahTlfNXirQZCz4ToI68lt1akMkzh8N9hF40A87z1QUMuXxQlP4568pkk+OcAiy3QfEM1Hdp/xxSE@vger.kernel.org
X-Gm-Message-State: APuU4Z+z0qIn7xBXQoF/2Y4ZiZvAWIXchG/SUir4T5Elq3pkLCb5Bau4
	JJAgQFA8S4AkmBUXss7VlIrZ+Ch2WDUxb8cCXuAph9IFMRRmoqK+9hzDDALror4+BQM=
X-Gm-Gg: AZFdTZetE+XvijmzRwvNeGgxy5llqNj8QDEPQaUn5vNuBPJ47Y7UxkjkY5JFCJ9cyp6
	j+knt8b+Rb50CHY99JOuxM091izN9cu9l1zvMJAWtZey+LMbTw8j8uRx9W1PvfjhRf5Dp6byc1T
	3OGDElOiGnqDf/B+aUkIx9yCwJKmVcRBSj8U0fg44xAkeTbi218Z4xlQfMZjGuBlr/5Ji0DpAAm
	PpEnlQOvPaXH3XpGZYH05n6ErgVtfnsrpcXjnUQ4vkMYLFxGwfN/WtQNa0SnnPDYdoNMgeex6EJ
	bxOE2nQc3qu3/sMadNgvzCfwcUiKVZ87ec7WlMD/ihUWO4H2Zf5yHOfIoxxaKjnlIkLu62Tfx3h
	B9/BKoyX/UZ6TUKCQtgfImh5TCtcvHN70GmNM0DJLA6xhEuqPEOERtOC8+dq1BtDLrD8bAmoSe5
	zoDd71kDnNJD79+GoS4Mh07jj+SfcYS96As6zZk4PWWjWXAsTL1eXHbyTp8GZWOFDCxTs4+phMs
	OO/Ipqm8aSVUUt8ClfGWRGYE3SZdaQ53hDb5U4QYEDyJxSpO7b/XZA+9AkVZO8UZCaEa+q9gB3M
	FPGh07EEnnBiQsl8hTDJ9x3yJ144mIqAUY42QZWuaWZqTcJH9wPfclnMpOYGM8/sicTA
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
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
