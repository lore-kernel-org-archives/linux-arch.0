Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=ReTfew2Q6JVZQaJamyccH+YUOu/XOItRLUJBD8A42MCC7Y5+P1AR6aYc9TTDueyXmGL3
	 5cM7OrL+TzXhDE5rKVqKbtcdl6GbXmlvqtbhnUihpL+aizpOVlE6VjHLUKQrHRzn5G3P5
	 liNn0dhkMPDhLSHEwVlOWbJL3EZiM0E2ucVPJvH80HGO5byt2aVMUsmm4R4XLNjBfu1oV
	 nCuC6Ku9X/1H4w77/YLAekAN972ER1FV1hQDUi1eRu+YPt8XuLHtDVhjNeUnOUBZRuoiT
	 ZfT2htLCfFMScrTp+7r3okzNQ1LTlP0Pv+UjXw69heCF5vEqAnia71XKtLMrSuXPP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=VC/paB+rU7wqfOG27J5XGA2GmALyVXsrxzBs4aLjaqUCxQPGomWYNV3YdNOK6UUaHL66
	 glZsB6rBsMYtC2AG7yswqvdLX50ES310pj24seocmOqMM24rg2mloq3uffNJkTNpNqZQ1
	 5TUy3bd64XPJLCdFzkuRkvUZs/WtNHT5/ZOeuXht2XPDCKzdwGykyHOdKBV8y+dMG2lgc
	 LMaKaidJYkMfIIvyEgLBUgLPcot8PVOFlnenkbcLP8+GApejULm0X/n3B4o64dJv4N45x
	 vnBsB9Hvbhv7F+THvES4ncF6Uym+yO8mFbdUbKaWe4gIZjxHHyT7ItB2h19f4ID1jLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BC2606A683
	for <linux-arch@vger.kernel.org>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a89895a1dso51944566b.2
        for <linux-arch@vger.kernel.org>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=lhQbK7CHGU7BwES1ySS5ng9Yx4kkVCdrYSxyt0LkI1uYfqVGwFr6WiP72ZY2fwCPtJ
         A58TQQCZAAdULmnIqcUYbucCHJd9d8Qys3Ld3SeMQe6vI7Uww7OgSHDbmB6VMUmJXfJi
         lD2+8d0Yzdd7NEDvDjVaicrM1X8e+vsVxSofArKqVgEPklaHQnn/O3VkWaL6+/7akSW1
         IAmDoG8fpTzoES+C1oPU/Q9SPSaFLWGilOd49a4STYdT6CiIE5qfm+kZnDJUDdlGrAK1
         d/Rt3avftFr+m5cv5atAZq17XXZgjE4xN7VRCAL4s7mOd/34JvjG68O6Yy3vZeuWTxtf
         6FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=TGTZ9TCmJ2YoYAKwqDLICBHtA1M6DsqbMZ1JR35CjdsBPOVMB0PqwTDt2/ne0t7iLJ
         Ib1xwQtl4u9bgnnouxU51iVweqwWBh3+JWAPVm7iemU6wSS0InyYxtXn0NyrYgLuAdUN
         JYlYdCZU7f8T1kfrQUVHWEmQQsUug/y6qXWw3ZKlslhY0imdrdVAfQeNXIvYPnOW3u2C
         tJMJA22TlQygyd5Big0RTm/uedQOWFnRdeZB7/oYHZ9ctNJlFUR7SqmdX0yDX2TZM9cQ
         /b14ScEaX3O/WbAMYzT0miPnuEIK+rZpt35/1pvXe9eJxqmbGCEW7/EGmPea5OFvlyzp
         sVLQ==
X-Forwarded-Encrypted: i=1; AL+hErFTMh3jyd+fKiIwNCBtRnmHxY40lx+bFxhhMYhrkO15tE1mLDmXO4SnX/yh9SZyKKmhPR6xuTJxGp1e@vger.kernel.org
X-Gm-Message-State: AB4q+uH2/1M+3XGxhrpKrqciylPzvK0uj592wuOjlbKQLwfSHWjbJ1/7
	HyRW8GL4idxC4vv/clmNQZ5+KV84mSXPua3Fhc/OTZDe2nTaGMUYjH17
X-Gm-Gg: AZFdTZfoLkQNRQzYRNtoMPjQVy8y6WzxzWvR2PqEsJJGUkJ9Szo3NP0tjYyxo+zLhXl
	avWFIN7iTsSkh0g9fhlw0JtNgR5KyiDvc9yPupTvscZER6PLbwHu8qs6fTV2Y8q1jELiLlnxLKX
	CqZps0UHCID7Q182xxu0sXjcoWeOKVRKxXAm2Q01M1b0+YDFtuU9zotQ42w8RjThmrSQZJqR6HQ
	jst78XkJknX7pm4hM8SfZM9cuGwXsyKtlGC6UuCAEULpXDj2B+EEDv+EUqI0DCeKHOx5wouZkIK
	ZUk7Kkc/H7JRSaWP/tEJd86ojLyQuVKpHeFZwgvnBsmx2gyRNIr97tCZ1NGj8Se5PGxHC1Ds/wQ
	XmRWpLboQ1N3jB72ah5U7NDuyztvpXdYfunu3HxmZSNT2RDH9J0qFgLEy9y52Ur7RYO1KspxOGC
	5qTXgQSzCe7yFveNy5ST4yHKYpJCkMmcfXGk2hOK4ND4hihEbFI6h9oZarEP6u7G8y/G8snHGHD
	xRkGkEZdp0vZc9rxg+/dvSE4lNpXEj9KYVdiHz1g+uoYNZ3AeXAtHPPhFmaL38DUCeNA5+dJO7O
	cRvhdWXtlBWHxkGOLN25yLPDqAw8eCCrOcXwV2IxyrKRZMFQaP0ackbudzGseAL7TitkmmidNsr
	2N2AqUJQKHfffQ7DBQBulaqHA13he4nL7qnj6jUZFFGNK+XI26USod85AFPD30Di1+eNaZE+vv0
	x1TiZKmbYcrA39iNmCd4BHabGzuuqSW6T2OzP9lxz0
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.34.1

