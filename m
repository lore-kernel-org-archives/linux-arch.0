Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025251;
	b=Q55Mid+FAmOSuKip4Thp4S69U2OMtQ8e9iRsDR8lzwBfd1xF7BKalIxdXGzOpi0R8gAn
	 TVlpm4EWmwchXrsbHwINXgZIPNUp6QLGwT/LBV9P3l0++ouZcTt/eMG3p+Q+EgFo2xkKn
	 4wHm9fZ6bMqDE3YuZLoiFfkkqbhP4gS+SDMBOdtkeACGrqn42jgRlf7gqhg4BCaSLgwE4
	 NpO40FN8AnDwo4pLMfXfRdUm18sWfUhoI7dHq3j7x4exdTnGfBs3NHxxpauGz1gOV+4W4
	 JE7iv09/F0xqYdA0MooFGsUGOeTJBZC3mq32s4pucfXFbW4vEbW2LQTRrvYonyuePZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
	b=Guws+zv9jvOX1/PbrTQszaeuKjLglj+DtHMCpx5yOWqn1uekeg5Mqqmd1U+aa1qWVZgH
	 7CUkbsJ5XrAXx3rca17APZvWZXuJrDs6yNyRDKqUknKHhcPexcGo59LHsDYmGmygv6W9T
	 XLllA1tiKT/UrBg/PpUzpl5PtEYRFfRMSYLBk/8f029+HvNwjyai0P+HqQR5A0R4t5cVO
	 KiEsLNuxuRokRSXCBxxJET/m/utd1TZijDD73PikYPmPCayPk4lKVvncUwSnMAlKzWv/p
	 f2yR0rL3xisDxvxvtzqTY73siZGUuF66GTd4VqjwnJXhUWBBSpx8A45iCkIEceyHBAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hh9LJIL3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641C1606A320
	for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 07:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hh9LJIL3
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51a14bd405so644057366b.2
        for <linux-arch@vger.kernel.org>; Sun, 29 Nov 2026 23:54:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025248; cv=none;
        d=google.com; s=arc-20260327;
        b=hflJqK56lFz8gTu6RxqecAUg4/Qy791Ad12wRF/3BFSOqCSGnDGxKv8R0YK0kq9NgN
         PGromhTPyTAyEUf+j1R/pNell/3gvbk8GqKt0a/V8tkgmhJBx9TVQCCtOrwRdvc137zy
         DbiNkuwuhEQggQEUuGzco36l4tSRNxXWt9OOBRNp2OfxlX7Rstca2xiniIVYqoXa1OQn
         Q69vZPOF8cQmMQldVTcmmjOMcEv2fOn1ueMPeUjSIViDvpGBj9wHa2YTbDGasjD8jPrV
         58wrE5S9H9MiYfggxGNV1/QmJPDu5am5C7J+tP3pkVEA3vcn40RJcNFp6Y1FxwiXgDBp
         nkjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        fh=r4+v/PbdpSjZzqdkWPJ1QSekUzuhVmUG7/opNHSsXsY=;
        b=PMG0JNBn992SUrP1y28cAG0vXSkV5lUfiyni5gNIAJjdHj/vxNDHvRsvY/WeQyWtG+
         AIxXhI2vvrFlRkldJaVyhu1jY1ujg6Y8sR2sAZpiA04g9WLyC0g3Ewi+GkQBFR5vjetQ
         m2egSYgF0RzLU3z6/obEHOdLv3GC9CpL5vLjAfhCnwzDmFXS0DBeJGD76WGuL15sQSj1
         iCgS6Ef5/kvpJOrSO1ai9p3Nj/a00p/fz9E/qC2Jp0+dNV0UZunGklqHWx9MD6Weim+d
         LQplglgX2bqzvtxHg2ex1+P2VHj0dWqBOrqFAI6zNorgglGtonm2j3VIjQ0d4NcYYYLe
         6kLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796025248; x=1796630048; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=Hh9LJIL3G1ZYtQXPttlTi8IX1/vTdnlZFKrlTxXq8klc0PgMSe73SHizDpqV0VUhUT
         YjS1t6JN7eQYWUXL95VP89ZlfHnzq9H1gfdJ8eX2twiKWD2Xqd2xYqOs0VylpKFPkzwm
         rcu//YJiV89G0ZS16Rt0WS25DQMcQtSVCo5safTIzUXo0f8UbJrJ8fjKFVmxuIbTysoL
         ODD5yq5f97m3uuGgpkyY9yQy6HZUqKaIr7mYA1J72YEKmrU9lb7sRgsZ4mdJBk+5LQt9
         h6CFMrPIZwRYevNDb32/Wwaic+esNcX8u+jSYl+nio9LUPKcWd8gB4TSw1gHx5b8v2dn
         fR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025248; x=1796630048;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEPl5XB3JJsUWBw4XqAhaXYX5Y2zI9OlgcniC/5v3PY=;
        b=H9Fvlb5ChX+C9DMr6i6mCXFuuwABDYQWh0clBrKMfey1TnHgy85Sasjbjk7KkegxBb
         F+UZOXPZMgLCvMRijKBZQft7uQNZtpqMRqHQJlhNAVO8a2jnwF7bOXQkJhfNAv48k3qp
         WCXYeF6VDtIbn4ZZb4C+kx8DSuAXusuPINviQs9F+WIrlqxDwH+5+JgAXpsC4rJJtlR1
         QkMPMDxsEzLuzVL+iBE8jqsfYSQz2cIPechvjL0pSr4sBXiFPUc1P7iipuSQtmJCMNJG
         qh0C7BSPJ/1RJScVnQlJvJPiIF8CgyhF3lpWHiL5N45oXwWw/9MJmPE67HfZ6ceyZbTr
         4XAg==
X-Forwarded-Encrypted: i=1; AL+hErGucl84GMhfAb77LxSFC62CfksRNXtmbygzH+//+fbtEmXxsT3UALinydd6Rb+77MQmAoOqKh+tohhj@vger.kernel.org
X-Gm-Message-State: APuU4Z9yx3UAr7qwOvONcNV9lbyPtVKcL5ryYOn/F91B6tAkYEVjT8xu
	+hmPppfhWoK3frO6jgxT9NwFdaDsLvdQIG6L6SEvtPCV/VlQplkhw7V2BidC1eVMYOQ13jR6hrI
	SfC7cFh7s1DAnPc+2PZSQRhrs71DCvP5eGpCGxX7o1g==
X-Gm-Gg: AZFdTZerNJmcNcT2KpDYrt7H8MBJA/3Zt7HnPUNu0TJZvr96xz50Ri2Ua8RQhn4GSw6
	NYMgR8T/zydSjNr2X2+Go3GXQj3N+kf3qoyMcthvpq/gcDZnkaaJ+YT1K1GNYpDW9di4nPLgEsv
	mU7SX5ftV4pgdwJbvRkYa7fGdiRWDDr29IhUiI7Y1fCgoEujJrnkOxtILZ14gCkdv/LkaIf6Ox7
	RlOfFWooWDSy8mModNH+fpKg4X5MD1fvEttTnoTCcQGiKwrAyuL12FwH4AKpQ4b/E1wT8veepgi
	RIzGr6nseliLic/gnLgmKr76g6xvBQ/6AUH4egcfsYJbWn9rTo5mFUQM8c3BxzCaMkxxNJiYhke
	J5kErFYo8PM0hPD4/ZIcKz5kd0XtK/AFT/w==
X-Received: by 2002:a17:907:a805:b0:c52:1547:76ae with SMTP id
 a640c23a62f3a-c521547775cmr56793866b.33.1796025248385; Sun, 29 Nov 2026
 23:54:08 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 07:54:07 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261123131101.639643-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 07:54:07 +0000
X-Gm-Features: Aa3M54qRSobt0xopZZKDEdEYQgOnBb7LwRHB71SOhTS1FwALwrmM7_CMQutbmDY
Message-ID: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

it works on mcf54415/stanmrk2 board.

Tested-by: Angelo Dureghello <adureghello@baylibre.com>

With your patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3117512 bytes read in 528 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:36:30 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3117448 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK


Without the patch
Loading Environment from SPIFlash... SF: Detected is25lp128 with page
size 256 Bytes, erase size 4 KiB, total 16 MiB
OK
In:    uart@fc060000
Out:   uart@fc060000
Err:   uart@fc060000
Hit any key to stop autoboot: 0
3125704 bytes read in 530 ms (5.6 MiB/s)
789901 bytes read in 140 ms (5.4 MiB/s)
## Booting kernel from Legacy Image at 42000000 ...
   Image Name:   mainline kernel
   Created:      2026-11-30   7:38:38 UTC
   Image Type:   M68K Linux Kernel Image (uncompressed)
   Data Size:    3125640 Bytes = 3 MiB
   Load Address: 40001000
   Entry Point:  40001000
   Verifying Checksum ... OK

@Greg:

i am currently working on:
- dma global pool on mcf54415 + MMU, right now seems working,
- edma and dspi changes to be tested depending on global pool.

Working all over your last readX/writeX changes (including your edma
and dspi changes).
So got some patches ready, but still have the dspi tx timeout issue
to solve.

Regards,
angelo

On Mon, Nov 23, 2026 at 09:11:01PM +0800, Tzu-Ching Yang wrote:
> Let fls() and __fls() use the ff1 instruction on ColdFire ISA_A+ and
> ISA_C cores instead of the generic binary search in C, as __ffs() and
> ffs() already do. GCC emits ff1 for __builtin_clz() on exactly the cores
> for which it defines __mcfisaaplus__ or __mcfisac__, the macros that
> already select the ff1 versions of __ffs() and ffs(), so no new
> condition is needed. Commit a6260ef84103 ("m68knommu: add ffs and __ffs
> plattform which support ISA A+ or ISA C") added the ff1 versions of
> __ffs() and ffs() in 2008 and kept the generic fls(); the generic
> __fls() followed in 2009.
>
> Use the asm-generic builtin versions of fls() and __fls() when
> __mcfisaaplus__ or __mcfisac__ is defined, and keep the generic C
> versions for ISA_A, ISA_B and 68000. The bitrev/ff1 asm of __ffs() and
> ffs() stays, as this asm is shorter than the code GCC generates for
> the builtin versions of __ffs() and ffs().
>
> With GCC 12 to 16, fls() shrinks from 28 instructions to 8 or 9 and
> __fls() from 24 to 6. With GCC 8 to 16, the functions of each ISA_A+ or
> ISA_C defconfig kernel shrink in total by at least 8676 and at most
> 13266 bytes (scripts/bloat-o-meter -t), depending on the defconfig and
> the compiler. In lib/find_bit.c, only _find_last_bit() changes, from 55
> to 35 instructions for m5208evb with GCC 16.
>
> fls(0) still returns 0, and __fls() still returns unsigned int.
> __fls(0), which is undefined, now returns ~0 instead of 0. For other
> CPUs, the preprocessed source changes only in its line numbers.
>
> Suggested-by: Arnd Bergmann <arnd@arndb.de>
> Link: https://lore.kernel.org/all/dbb44e92-0bc5-449d-9e43-1f93362aa6c3@app.fastmail.com/
> Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
> ---
> I have no ColdFire hardware. On QEMU mcf5208evb (ISA_A+), the ffs and
> bitops KUnit tests pass before and after with GCC 8.3 to 16.2. In
> find_bit_benchmark on that machine, with the bitmaps drawn from a fixed
> seed so that the kernels before and after use the same bitmaps, and the
> executed instructions counted by a TCG plugin, find_last_bit goes from
> 52.3 to 38.3 instructions per iteration on the random bitmap with GCC
> 16, and bitmap_find_next_zero_area_off, which calls find_last_bit(),
> from 3302 to 2864; the tests of the other helpers do not change. The
> ISA_C kernels were only built, as QEMU has no ISA_C machine.
>
> Under QEMU user mode, with the kernel's flags for -mcpu=5208, 532x and
> 54455 and each GCC at -O2 and -Os, old and new fls(), __fls() and
> fls64() agree on all 2^32 inputs (fls64() in either 32-bit half)
> except the undefined __fls(0).
>
> The seven ISA_A+ and ISA_C defconfigs (m5208evb, m5235evb, m5275evb,
> m5282evb, m5329evb, m54418evb and stmark2) were built with GCC 8.3 to
> 16.2 before and after, with the same .config before and after. A W=1
> build of these seven and of twenty other ColdFire and m68k defconfigs,
> each with at least GCC 8.3, 12.5 and 16.2, has no new warning.
>
> The new out-of-line fls() for m5208evb with GCC 16.2:
>
> 	movel %sp@(4),%d0
> 	tstl %d0
> 	beqs 1f
> 	movel %d0,%d1
> 	ff1 %d1
> 	moveq #32,%d0
> 	subl %d1,%d0
> 1:	rts
>
> Against v7.4-rc1; also applies to the m68knommu and m68k for-next
> branches and to next-20261113.
>
>  arch/m68k/include/asm/bitops.h | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/arch/m68k/include/asm/bitops.h b/arch/m68k/include/asm/bitops.h
> index e9639e48c6c3c..81923a9fa4494 100644
> --- a/arch/m68k/include/asm/bitops.h
> +++ b/arch/m68k/include/asm/bitops.h
> @@ -506,13 +506,14 @@ static inline __attribute_const__ int ffs(int x)
>  	return __ffs(x) + 1;
>  }
>
> +#include <asm-generic/bitops/builtin-fls.h>
> +#include <asm-generic/bitops/builtin-__fls.h>
>  #else
>  #include <asm-generic/bitops/ffs.h>
>  #include <asm-generic/bitops/__ffs.h>
> -#endif
> -
>  #include <asm-generic/bitops/fls.h>
>  #include <asm-generic/bitops/__fls.h>
> +#endif
>
>  #else
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.34.1
>
