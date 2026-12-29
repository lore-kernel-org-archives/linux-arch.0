Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509619;
	b=LxoH7WbH1mbyOR6VAP9I+Yd7D+UdwpyeKi44Y48YBJTm9oxIVlzWWyHkjdqnQ3fLcajG
	 dUp5R7uo31VEfFEJwNQcikc68DHIkC60O10PwjjV3H9hDvDZm4kRwne30D8JCfpwQ7f+w
	 pa4cn924k+Z7sn2+YGxF9DzCqQ2FSFzB0GG5EoReOqwfZaXnbI2006bX68brE641jN65i
	 WX3IpHlK4SAZZohIeQcqIvy7MmH5CGHr8A4McimkLSORJbp8UKlbkJTVkjodSmdib1TUf
	 /2u+YvM/iqGEottTIneh/UzdfGd1V/peXRfB8I9hBdXy1BrYFRjx0iK2GPNDEjOuthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
	b=0Y7HG+cGJjwdklC+3VgJscrL2S8mkpfJREut8i6PH57fOB/zV+ohz55lIg46KE/Zd1Ev
	 Wlo63p2nkM00dp+PRKK59c5jsRCKIFYEzzTYKf1+HIPEG9fg0EWHDZ9PqAFT1mFjE1lEw
	 SjP4qWtnMqV6pFwnCObXuu1b1ngyQx+UjNu/hVJDZCwX1ye5BXlify447ycKAW3uVAEgH
	 VTDWkju7HghDpH+eOAV1x6FSiKYrt8Ge+4XEwLvpQ04F3P6FQwLRiJYrIQxgTz/OgsTmz
	 ZEs/Z8RHtU925093qvN7Iw+27As1kaWWUq8Wd7YpW2sZ56mN3994tCrGszt23K4eq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atIqOukg;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50625606A335
	for <linux-arch@vger.kernel.org>; Tue, 29 Dec 2026 02:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50625606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atIqOukg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3620058a91.2
        for <linux-arch@vger.kernel.org>; Mon, 28 Dec 2026 18:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509619; x=1799114419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=atIqOukg4YUxLDf9JefG9XIl+VCJ6lRcOQ4+2WgHBYyDiQ/2298yu2IIzl1ENxvKYe
         AuyL2llcLAlquwjpdlrqFHe8GexLTujqtn7e7OTDZwJSJ7kojw1H5n66rFJZKqsD1ikn
         SAcPf576TuB9UPwud8gieVSRlgc+0GwbhgEaotcQqN/AW7a0h8GaJ9HN784Pc42hRpwD
         +1rkM6mb5+y4Hg6eyeLEgqCTWxxXSiA6iS37OjDfn0yDtvU7mSvUzuZkKia5sJQTKYZq
         lHBEQeYwpZBfCZ0DCsJzBTc9KK1wE+cxxPG1OcpHq0D8SXIFDDZNKgLR7MYSnRS9p1oE
         6Jyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509619; x=1799114419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct1caEkEBAedfIWkbb8x+cBkrs0CXD5IngSA0YmOzf4=;
        b=x0IwWw4hFdibdlsdVlroMfzcSfl/2RNgjOie0D4RZxYhKyQIbnlPEyLr3uwUhq110A
         jBSYADKc0G1q9xO+fkhY+xWpF7Pb18kRQp16k24/zmoFUrmH+zHZEYeOEy8EQLO41D3q
         wIxDeIOlDjJmoJQdKeXR11HvcsWckl1YH00TQJLQQXTSNaenpc0ZVippU9lRgkMbVwmO
         r95O7Cj+HBa1KldLHQw35ugmV/Soi8xp1oxCC4+6CXMKtwIuMnPGhVtaXnii9yP5egHH
         9c5muK9rpboUjXlOInEdQVrq/wpYTG2Lp+Hp0i67fpboQvAvepQWuErd9jhSQSQAEd5Q
         WfTw==
X-Forwarded-Encrypted: i=1; AL+hErG/LQjcKl2BCOK5bbyHOd9ndP50TaLxcLtpnH433kaXgXOGwm14fuRwX8605V85XLhKLw53dzOK5+Am@vger.kernel.org
X-Gm-Message-State: AB4q+uHDJ/BmsaFgLkxZHmSJj9UTedcNr6OaygwWdGmXkiDm4iHh8gJt
	1aJKtbnsj701vjQT/q+nN63wWzJB3dUeScxvSZfrMRqRFwO8yG4llGqulD8wbjYacUM=
X-Gm-Gg: AZFdTZd6x4jHwzgKEtXUPQUKNLYeCxpI8jE8MkiMyFK4FAhxwfSVmvlh3aVnZDqyPdB
	f1L/N+HyYD2Nt4zIoar148EbQD9M7HcBAC8KisBZu95c+SPJlrf8PFFYn4eRm4q8aLX/1M8Qdrd
	gEJm+9FKoVPf1F5t5xOG79Xozyz97m3c2yoc0jjrHulcCwDkXYAbFI8ExBJQjqzFkUoMUt2UjWP
	kwbidVuTi75rxiK0cfscaB9oX1Tatrk85qCZcjL4jups9TxW9k6pABhnJzgAdZZR+28rUN4P2BD
	r8WsGvWoA5sg+OYSnC8NTLVVY7MCzIEPj4HWPSHRnmAtV02K/dwEmSKxepiFcLa5Bs9UGNGLEtU
	JF9AO7VwTbJ5bC1fxt5DqcSrMZzz6dSy0ADLGp/5xy7o9aA+uq0ddpSam00ZCQLnm2OW5cwNgjY
	Cf5CR0AlHwgTT+AFcfFzy3KxYKhCFPFXcUq9ezavqD72eQvSJBQy8R0KJErCMeH0c3LZWwcV91n
	jatROAfaOz/6S0OVKrPr5sTgC5o6qkokV4t4xDOsnf1vVFa1o4Vn0+ZznAgCKCDDF8USdPpDdli
	p3sVRZAxnB8ZRtYB75/9wtKEph+0QN3J4MJBmjpae0+B53/U3qe19nit
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr17173717a91.51.1798509618606;
        Mon, 28 Dec 2026 18:00:18 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm10626436a91.2.2026.12.28.18.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:00:17 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	Daniel Palmer <daniel@0x0f.com>,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] m68k: bitops: Use the builtin __fls() for constants on 68020+
Date: Tue, 29 Dec 2026 10:00:08 +0800
Message-Id: <20261229020008.1283396-1-shingekinocore@gmail.com>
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
GCC cannot evaluate at compile time. Even a constant such as
PP_DMA_INDEX_SHIFT is computed at run time.

Use the builtin for constant arguments, with __always_inline so that
GCC sees the constant. Keep the asm for run-time arguments, where the
builtin can make _find_last_bit() slower. A multi_defconfig kernel
built with GCC 16 gets 1.2K smaller.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Link: https://lore.kernel.org/all/ayLAE2gDYMPNG-i3@yury/
Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
---
v2: Use the builtin only for constants. v1 made find_last_bit about 2%
slower on Daniel's 68060; now lib/find_bit.o is unchanged by the patch
with GCC 8 to 16.
v1: https://lore.kernel.org/all/20261213072819.2694518-1-shingekinocore@gmail.com/

Yury, I dropped both my __builtin_clzl(x) ^ 31 and the xor in your asm.
The xor saves an instruction per call in most builds, but with GCC 15
and 16 at -Os it makes _find_last_bit() slower on sparse bitmaps: the
loop runs one more instruction for every all-zero word.

Daniel, I dropped your Tested-by because the code has changed. Could
you test v2 as well?

The ffs and bitops KUnit tests pass under QEMU with GCC 8 to 16.

 arch/m68k/include/asm/bitops.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
index e9639e48c6c3c..8536caf2fbcb8 100644
--- a/arch/m68k/include/asm/bitops.h
+++ b/arch/m68k/include/asm/bitops.h
@@ -549,8 +549,10 @@ static inline __attribute_const__ int fls(unsigned int x)
 	return 32 - cnt;
 }
 
-static inline __attribute_const__ unsigned long __fls(unsigned long x)
+static __always_inline __attribute_const__ unsigned long __fls(unsigned long x)
 {
+	if (__builtin_constant_p(x))
+		return __builtin_clzl(x) ^ 31;
 	return fls(x) - 1;
 }
 
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.34.1

