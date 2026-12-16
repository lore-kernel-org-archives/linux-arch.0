Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423013;
	b=KQYvmj3q5o+VZW7LXx3xGMz4zw4uPc9rafLY0AB5M6rpxMsG9CkkV0cuP5tXZALTMHtr
	 WNHXVj8EtpUK7f65c+3kAH/5I4SW1awvuBLE52OUtD4MVZaM+WPmKPk1cDAlaz8HurOKJ
	 HCW7yI3F19hFawBw5SlGukjtlrIpog/ZoNGg5Vy6y/v608KkNoYUS4zngbfLedemn+iHz
	 PRc/xSZlrCOSYnGamivDoc/kYfNkaXkOHUlDWprjR63EHD18xTV2PD/7C6A975HFoPpW4
	 BcynmjnQ9Jz4WnPdwSlUAeyOY5vDsZ6C2CrX/rFoKSSJI0SeCh4BuK8XS5gf6hoI8Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
	b=qC5pdCyVpRmDY7U+bbDIP1mtWHoUVqseNdcGGX0pLuPjafcHidxWZIAIJhJeap8K2RBF
	 wQrCUG9+56hkz+4kOfB86/IkC+75dVcKHQ7EBLsbgOk7hEhnt1NH95G0hIjMXpTy3RLfR
	 yAv5NyXVaJyZ0GOZPDU6Paxu00bA/UaxRCDRn2sa0YYt8XoM20w3dF0JyhD0VssCagGeJ
	 SDZ0T+7Viq8bYSZ8RipMMjfJdDfJEtZ73utfCaon6MsISpOMreAGM61wO0Q1cy82qShWb
	 kBy5MZwd/njOo9LOGKKYPWctox0c+GGWFbWRRx2C4WA1imU3FOHz2ixH4fhXQfXewMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=s+JlQZxW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DC8606A31D
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 12:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=s+JlQZxW
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2828070c88.0
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 04:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423011; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3+ZEaLDvsHEFDnUjQ+Fca7U8D25UgipCUyGX2lIYT2Csb+CwKDNT+BRGnC5mk5jF+
         jsQ2BRB5XdWpLkNR4gLTjD6b0xzcv3aTUKtCjBxH4iD3VWyhBQ0/GqMYVDgliPP/WMtp
         hYvXTDpgNjiO0FgSxqRSiXRbJurqJI+BUY33/z1TOCLMQB4VNoIZtq6owG19FhtX6bI5
         1qBxvUk7EexzlQG1XGU80qOrqrylMGKh5CTZeTR43tD3vUCiSrBJGoAhARust7VEml40
         q2rM0zNk8aCj3AzC/OWzIZh3jezl1v6FTCXhUnDO16fYjbVQkoO6hyigWZOdE0qjniuQ
         gLnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        fh=xz2fKEGZ+u2U1uQXddJubqA7niAHsltzSFNjvKIq+dw=;
        b=cxKzr+Z7+xzvcOIAsexECuY4gdIqxZUkFrvvod+PALgN4zdaDZbiIf46pKrLf9NkCT
         EgCww+nGhK23HJV5gzg6HTqNSfUuKMGb08qwH/Ak2frBchAGzAdjQ935oKN+MvYhRx3E
         axksOBYJO5kI1KnfBpvqJ47Fln+3iLG1Nc6C7G66X+Ubfe5fKnu4Z3l+j2NoJ+ChaeEh
         80DqPMNTP0Sq9GSDUOumzsyOVQPeLhhfe7FDKSnG7tJRDJSs0Z/VA7WHqJFOBfUIQTG7
         ela18hfCw/TVDbNvYRwsA0/mZhsYc5j+zH50FrBP1hxwQVvgRLR4rUvbhDktVsDUv1Il
         kQPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797423011; x=1798027811; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=s+JlQZxW5va7VcjDOO9BaM6o/GMobKcqBQEOf4xiRAtTXriPYxSApwJ2GP5GjE3WsF
         SY0gThXkM9l6nnq8/r9+dvz4ngYZke863sxQSfkSlLmIpiOgx7mRtSqWm7AbcJeGPWKD
         iTR0UpnkHHzD5tx0KMzk0Nb/oExh+Jcj4c144=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423011; x=1798027811;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mR6r5M8IVB3cPW+kxvxXjAnEGvVtdrPVNq6VHo/JpoY=;
        b=GJpd8mKXgFkrak4VEsGpILl/WdWD8jw9I7OXQTi6pHK7cyzs61Oy+8M7naAmr0cI/3
         VmDqkvAJKmuJyUZBYutssfp+WRIfDWguh9j4qUesCGF3FOXoKG+JbAWtGqprPBk80eam
         qfWCE6mA5u/00+OC+Zllk6/ydOjN/RvAKakg/dThHoBr/TLN9+A+CTyn9RICv5f4U4EZ
         Thod7pe1DHidXcgESRbADZp+zHW3PFYWTqWwLDxAsHTTCiMV01PlatZhJ+uB9lNgpsJf
         +gIae2M6Bv5TFbt2ULjhTaCTPjpVAIOGQtvLwhkFRK76hLza75n/msEBRA3nsWWwVsr/
         trdA==
X-Forwarded-Encrypted: i=1; AL+hErH2XY4ry1dVqiXGvDgKlL5EIaUAVjxgr8W59zJio95sfgTzE0Y4D+tM+O29BXjipeaDpYolctwykok5@vger.kernel.org
X-Gm-Message-State: AB4q+uGhjvduS3M+vHMO0ovYDiunVTfbdtcp+pSRpjtLOaritzx92Aez
	8Po3kx2kZ2pBgplB3+r2a7ePwb8z7WCTCyI5of0EGJzdpB/nUBN4Im1q7sx7a2bI9NdeiYMO7+/
	CuePklIG7szWTdVJVlsKOd6FYI1PuH5pjEKmIcwWibg==
X-Gm-Gg: AZFdTZcvFzKK5vGdUXhn9GGoit9rhVPEH4aXbn4JVDFmw1+2HSSGJaxDmTlc5NpdPoa
	zh43egiHHEsEdTafp5EPVr+Hq9H/LhMLX0c+yPTP3PqknecryTMSGyB89F2ZKuYfNqkvptZsUES
	P1klS+NnGL3t5nwPGjm0b8kiOxoQbyvVbRpmeT6pfBLbthaCIi7PqpJZj2O8ApIdU3peu1RY1xF
	QKgsJmKracTFUofoC8JJA2ke2SQTDJ9WRY8r0J1/xGYJYqGsHmxhAhksjFp4lBmUkqY+b1VjcZd
	r1Ohjfc6CUijQM78McE1zvjr2X57riRFv9D3ivz1L1TqTviGa9kk6j7Tt1mCbs8edd3FJlIZCQI
	4JarfTCMilyG2qGZfeATmkgcR9y61COwARu8j+qXpKt4YsV6/2FXGluzqwTk=
X-Received: by 2002:a05:701a:ccc4:20b0:1b7:7a81:7a22 with SMTP id
 a92af1059eb24-1b852b0c871mr2375426c88.2.1797423011048; Wed, 16 Dec 2026
 04:10:11 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury>
In-Reply-To: <ayAqXTAhftCy0MPm@yury>
From: Daniel Palmer <daniel@0x0f.com>
Date: Wed, 16 Dec 2026 21:09:59 +0900
X-Gm-Features: Aa3M54r21qQ5M4ndd3R0zCAWzjVQoDxudZFLUhNFC8u9E4cge_9Oo5Ahfa7gWd0
Message-ID: <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Yury Norov <ynorov@nvidia.com>
Cc: Tzu-Ching Yang <shingekinocore@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, Finn Thain <fthain@linux-m68k.org>, 
	Yury Norov <yury.norov@gmail.com>, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yury,

On Tue, 15 Dec 2026 at 02:43, Yury Norov <ynorov@nvidia.com> wrote:
> So, 2% sounds like a noise for this test, in my past experience...
> Can you please share raw numbers here, or ask your AI to calculate
> t-statistics?

Sorry for the delay. I wired up my AI (claude fable 5.2) up to the
Amiga 4000 and asked it to measure before and after 10 times with
reboots in-between and do the calculations,
it was really verbose so I have tried to cut this down to just the
parts that seem relevant:

<clanker>
  find_last_bit, random-filled bitmap, A4000 (68060), mean ns/call per boot
  (two benchmark passes per boot), Debian GCC 16.2.0-3

  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | kernel                     | boot 1 | boot 2 | boot 3 | boot 4 |
boot 5 | boot 6 | boot 7 | boot 8 | boot 9 | boot 10 |  mean |  sd |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
  | before (#13, track)        |  788.3 |  788.8 |  790.7 |  788.6 |
788.4 |  788.9 |  789.0 |  785.8 |  787.8 |   788.1 | 788.4 | 1.2 |
  | after (#12, track + patch) |  804.9 |  803.2 |  806.1 |  806.8 |
806.6 |  806.6 |  807.4 |  803.5 |  804.5 |   805.1 | 805.5 | 1.4 |
  +----------------------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+

  after vs before: +2.16%, Welch t = 28.5 (df 17.4), n = 10 boots each;
  every "after" boot is slower than every "before" boot.
</clanker>

> Can you share your compiler version as Tzu-Ching mentioned that GCC14
> generates worse code, and if possible, retest with the GCC 16?

Sorry, I should have mentioned that. It's GCC16. I also asked if it
could fix GCC to fix the code generation and it came up with a patch
and the result is apparently better than before:

<clanker>
  To confirm the slowdown is the compiler and not the patch, GCC 16.2.0
  was patched so that A + ((prec - 1) - clz (X)) is emitted as
  A + (clz (X) ^ (prec - 1)). An XOR cannot be reassociated, so the
  constant no longer ends up in a register of its own. The same tree,
  with the builtin __fls, then ends _find_last_bit() with:

    bfffo; lsll #5; eoriw #31,%d1; addl %d1,%d0

    after, patched GCC:
      772.5 771.9 772.6 768.7 776.9 776.3  mean 773.2 sd 3.0
      -1.98% vs before (Welch t = -8.5, df 9.9),
      -4.15% vs after with unpatched GCC (Welch t = -21.1, df 9.5)
</clanker> (This "before" is from a different run so it might be slightly off)

The GCC patch isn't a trivial one liner unfortunately.

Cheers,

Daniel
