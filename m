Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146914;
	b=w7w31qAkx3hdUr5osbp/zPAuJct8KBHPje770FV4GlROEqEITFxWM26qBIEju8NhoMbO
	 AOjFbae5g9CF4NDt76bSHQUeEPIYArUiWaxclpDbZxF4ZpE4VxPw+UCN9uqRpgMTh2YS4
	 fQXMoTaLGlesvysVPu2kUOKwklBYnasRWFdjk6pRQZOKtMZ+6ci2Wl7tQdCv1GGfUy+8V
	 sfj5RkmxVNjuzks0m8YEGloX3Js/TELd5/gmrH8ZXge/9cMwjx0ScJCKjR4diYM9uS4he
	 U18dJvpGr+QVOUhaJsL+Xqkf4oSnvQJ6FszwLNp2fOKNW2q67G3VdDQtJH4mCfYswUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
	b=GuBRxsSGMgDqDaSOl+Vydc+PooUbQvn78/1Rlfx7bBXy61DVogP8X6Tse0CbXyyruu8T
	 KnT+S+xhE+56slrd1ZF+R3XCLz9k/mdNovf1yWQoz0nV4BrrhcjHckKc/twSyQTDrFdhr
	 qiAdNe2bioPpRmL3837obRIBtld8K1rQTPe5S79pjJV1d4iN8a+SwZJuGmrHduT4rYGGP
	 oCSr9GR+MaGotF4KPNHPA/Ozv2C7CrvYOZH5TGNadZKvxM/NImhlaNhHJ33L3pCaFMDX+
	 yim0u0bTs9vEmAaX7hXZPEY0+sy084UpNDfxLdPNx6D8Q2yM49RM9UW3hgbg59g/ngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54tesow;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A75F606A33B
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 07:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A75F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b54tesow
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49818eabfso13100485ad.0
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 23:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797146913; x=1797751713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=b54tesowFJhnz04jLqbcKgdRmrcfS7YEpcguN6SUhp0AetlkzIB8sU26qpTS6gKw+n
         kpReSySZ6Z8RnEPLFKFpiLFcPvggQGlUtqvWilhKlqNr8E+FIOv38qAwHfwuOs/JCeDQ
         fcnFjshptG8cwRknClxBo+iRvOA7l3t21ogUPr3wvHHEoNXSZHef/DD//T/N9U0GMHWu
         JX7zHeET2+ckhGB4v4+nZ+W8ZACtlzdbncg/TsXjC6/ezWK6MlNkYrr3bbuEuKKpARV1
         rz8NTNVyS2E6SnPTgqrTWO+jHR+GaMXLoi+CVZqDSxDRDExMEx/Mrby2tEF6az4arHkE
         SQlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797146913; x=1797751713;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/ut7xaOdDPpfL7l/gjdXrl5N3CAyUJeB+n6QU+Dcjw=;
        b=wKhjcgYpiaICmC1v+vHwljTpcvB6S7Vn4AegJMjZcNh2GlE4/2Su7xKXh04y/gBmSX
         7KlD/XQdyz8p5BGMNaNs57oseMSawZCtTnJbhP3Cr5AmlZs9CKNIE1R4f170vY9W3yx+
         5MN9ISj2/oEDNEMZhRcBCSViSoG9FTaqXxYFpaABPbo1X0yZL7+kbH49sSCx3tiygxq3
         CAr4S1KphF/SCWRK3wVN0nL4Mm/Q4j9A7/iLX0IJ5iIy5ZMlf0nSQCtPekRUqAYf5LEg
         dhOIMoBVhkpTc1ZO6EMNWd0i9oYXyGFUAjR9HBgXinT0NoHkKWkK/dkov6/0J9FR0IaE
         7RNg==
X-Forwarded-Encrypted: i=1; AL+hErEItFsOBkomFhiS1+v7VDeZV5A+KJnylF68BjFkZmZgZJjUoxfF+LtiEiajAMFPgpQhm4Go/kcTORoq@vger.kernel.org
X-Gm-Message-State: AB4q+uFolSkMw/TKDhcJ52ren3vMk34USVEhL4C8QX34kt41ITuQ5hn2
	BH14Jk5Ty6s20Z9RbY293HOGzfYDtZ0qgoJeYoTqjK86YMqvIfbDN9p4
X-Gm-Gg: AZFdTZc5zQlToAfyuvNYII0j5w0lnaUv6Au9P/v3P4H5K83sGRUkefoIKFJDZUKBnsD
	dsD0sankbnhAuutmgETK6O/4FGbz7nfEvO/ymPgRtVrxc6p0wVTA4wqNIOA/rBJhBRimshOrMhA
	yw9Ze2MlrDQyC6AGjMVk86WLKIWLGKB7HjpgTYnIyZP2LLS3T5c1aJkZ3jnKECo3gjsfuokuC5V
	5KhLCbX7cVl50d7tAf/gwXP1AL/+qotIIsr98uXQdJUxjTsULxF3siJaMfSVJ63UwD4fzlrsZN+
	cjrqCogW+N8mAH9l375jPaKwVgREgIfQd0f9ZSHCHD4BpY0Qk6teXft30pcJnac+wENUnX+NmWj
	N9rZdWZIHvgmTgNkBphhYqF5lzXj7VNbHvRZP4CVCmYh94WVqtdclTTFRbg5Q2zo1ngGX0oFKsA
	n9ru57AFdBUo4phMdeEt81dB1Il7sthMUygxYqIAptEP3hFF95AOw7uaby6fNArc9uPFO0Ei8kZ
	pj1KdRNwZ8gOj0xSZ18dXDGqRCNFZF4TIs/VsbAljk8yFdN8b3FQuyhrhr0YTNMq+vUFJbIBl4Q
	JsAQcRlhOh/y1JVqc1ljQcazSX4OoElsg5Y3na20JDyvF3Y2htSqfH0=
X-Received: by 2002:a17:903:2b0f:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f4a9516860mr20546245ad.25.1797146913278;
        Sat, 12 Dec 2026 23:28:33 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b70e23sm13864485ad.42.2026.12.12.23.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:28:31 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Sun, 13 Dec 2026 15:28:19 +0800
Message-Id: <20261213072819.2694518-1-shingekinocore@gmail.com>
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

On 68020 and later CPUs, __fls() wraps the bfffo asm of fls(), which
GCC cannot evaluate at compile time.

Use the asm-generic builtin __fls() instead. For a run-time argument
GCC emits the same bfffo sequence as before, and a constant argument
is now computed at compile time. The kernel gets up to 3.9K smaller.
ffs(), fls() and __ffs() stay as they are: for them the builtins
generate longer or slower code.

Suggested-by: Arnd Bergmann <arnd@arndb.de>
Link: https://lore.kernel.org/all/affe7da1-41aa-4710-bee0-5e3c2b8a8dfc@app.fastmail.com/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
One small cost, from a missed optimization in GCC [1]: _find_last_bit()
in lib/find_bit.c executes at most one instruction more per call.

I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
before and after on one of your Macs?

Against v7.4-rc1. This patch also applies on top of the ColdFire
counterpart in Greg's for-next branch.

[1] https://gcc.gnu.org/PR129143

 arch/m68k/include/asm/bitops.h | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..861d6878eb929 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,10 +549,7 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
-{
-	return fls(x) - 1;
-}
+#include <asm-generic/bitops/builtin-__fls.h>
 
 #endif
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

