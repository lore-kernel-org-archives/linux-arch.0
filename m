Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138424;
	b=nZfBxRVxydnllEG2K1l0GWeIGnR+0or+4A14LP9s6izv+pQWaEnMeJzw5B7kuHlKSJHd
	 uYkwr9iAH050DLr7jbkv4MTM02uEAtyYJCqbyJYXMevk6BWKuRlGEzNk4iLM9cP5Hd+jZ
	 gajk+M5YH+XfHgA4naoEcZRK+MIdAPpyQNk5SqtPgInf8wIbI1xPfcHlR5VpUia/spBhs
	 REOe2Y7LoNMDyYeE41rJ0zSTyWdbWeVWCIUVc689gtShBmn0CC+W/1KVgP5n+xqu4KkQA
	 lD1wze0nZdMs1CDdjv5N7m8OU02C+KS+biTM67OFGfspR3Xmcr1qAwQVMiJPzYoafMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
	b=dXnZeo+unmhNT/aBXylxEeHdlGQePIueiHI6XpjtOG3f64hYVEsI9PMXKBP0I9E9gHkn
	 yzY+rGqajqL6UtDqoYD0lNnhMs7y4lQigS90sxNsvjHmC5Ad9rAeU8+wJqj94x+gvn/74
	 Q6OR614dIrtnQEJ35u5rlSJ36cIjnYAvJH1dUYLmcuafvz1gJcmFx6ogPzhIh5N+HSWqx
	 91E/Qf9LZ8qAAw3T6AneNI42dUjueBfCrou26dVxAqeadwY+SHkD7Fa6dt+sw/RO427Gc
	 a7uexPIcc/CaLIrKTEhshZxZPZwmROHFcYxoQT5VGNvCAxG2pvuP03dv5xJsGGT8umQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvFscR08;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EF5606A31D
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 05:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvFscR08
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so925617b3a.2
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 21:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138423; x=1797743223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
        b=TvFscR080HZH7NsHb1XK7qYLx6ytz5BhiCt1akvTTUDwb2YqiVsQMfHTtwVwFd1WQq
         NZFkPDbkOltqkZsTf+LZ2PGJ3+zizMnerX82N7JeJboEzZkhutmIKqdgUbt6VbhtYkjW
         eQwGBsHhl0SaSs10wyfmukGf7KDjaywpBgIF06vn1VUibzMBVPPlSQz000cuLzt/ss6H
         msqAYIxLySyN6bukfeJHvHiC9rqG/aSGao8YAvspJyMdc+joC+pnYcq/Et2wFnAEMw+a
         l61lv8zmUeJqAPEqmameAET7/Ug/zdQL6q5pjNV4CfWeTGnJTTS23UeJSQiKMymwUjcb
         8BjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138423; x=1797743223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yxEtAUGHHYYogFzHdPxQqEEGS1tjn2OuJRsE8U/dvVM=;
        b=UjmX5GcRQWAhdWp56zEKKO8Na697ND70KgkBEbsHh/mnqdLHqsZwlUab7baqC+Nye8
         JoUkT+cqIfMk2F52KUGHKTbGIj/zkKS9njWTY1liQYE3P9B6XsvFcSbgpFwXBGde5/gn
         ti72YPMyWTg9fVGajb5DyhecHgkgYUXt0gjdgZPvXWIxws1trBb+ZgK+h0FCsUreBsrc
         TQlmQGxvyWQyhZ9uuul5y0R0xNDtxvkAameTVrPA/DkbyEY+Q2+ewIzWhI5pSVt769x/
         rm5tYZBKaGm9kDLKNgezKDmHT1QqtKcqnalZ9v9GxVf9pPxy6ioZI6RCc1CvgBPTVitA
         2U1Q==
X-Forwarded-Encrypted: i=1; AL+hErEsgmyv7busxGN4syADoAMLeQ3bOkCehgdXL4TBV+uGdl4gSepG4jfD6eC/GAFQ28lQIjmiKO3SUjnv@vger.kernel.org
X-Gm-Message-State: AB4q+uE2SMG2uR8+3ESqlw3L3kzRUBnSFI6tELH5TUQsHHKTidrg2unB
	AT+8pn/wWs8NbflnhnbUdPmNkoHXg40m3PFSU6A/vX90wboV8FMijhHg
X-Gm-Gg: AZFdTZdM0JizFjW+MGDuVbb5KCWRJEaVdOms5Epzh7W7S3TArTl+1xUxX74bHvVpVNt
	UlZF/N9vT6I/bF8RJxwwwVLXwjaSFnkSGByebpm8qCOuCUTwxwkZ0bxR9cxdNVFtAOYdO71Atad
	E031fXhEaVySCrLgyRXz/G55RWElQvUbxHgVRXCwGGRGh4Y/NY9yFOHpYWuJ/M5drbNQ7ag+xCc
	1DCXWMOP17Zg9fXmmBL0l4iZHD2PcHt/UlVZW+L7wlCxNuSk6KElRz6wwZ7vPBcGJseL4KeK+TH
	w3j0+M14S/Zt5pbUmzZ/zFQ7QOhY1v6BACCxahwoj7fsktMN4bE7QG902dEPrHMyuOEjHVE6hdG
	2pGpwh+jhVC5Ni0F76/Y1JMZeYyxVmRumvC9otDnAS+rcvoinB87NJVMzpM9EG9IXKzTKNGlDDH
	I5Jww8p1Ko+TkDXL6ZjnwQJgkVeGDT6XRzOgS1mWufm764szBF2VnpVZm8UI17C9J1TjrGdwSJ+
	XQue2zJqb/HsnIEmf2GBzSfQmXQLt7gf/QvK0MlgO7V9r0ikJdVnny8f0MxxQPg9Vqq+E/A0iLj
	BHQ9TaHm2xhOXweIwXUqBjtNSR5DmNWaCQ==
X-Received: by 2002:a05:6a00:3cd1:b0:88d:20ff:15c9 with SMTP id d2e1a72fcca58-8e983576d07mr2380626b3a.17.1797138422977;
        Sat, 12 Dec 2026 21:07:02 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535dff6sm965755b3a.38.2026.12.12.21.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:07:02 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Max Filippov <jcmvbkbc@gmail.com>
Cc: Chris Zankel <chris@zankel.net>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(), ffz() and __fls()
Date: Sun, 13 Dec 2026 13:06:54 +0800
Message-Id: <20261213050654.2617916-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
References: <20261201142253.1986402-1-shingekinocore@gmail.com> <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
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

On Sat, 12 Dec 2026, Max Filippov wrote:
> > The builtins need a GCC built for a core with NSA, as the rest of
> > such a kernel already does (entry.S uses nsau);
>
> This statement is not correct, currently the kernel builds
> successfully for cores without nsa/nsau. All uses of nsa/nsau in
> assembly code are under the #if XCHAL_HAVE_NSA.

You are right, I worded it badly: by "such a kernel" I meant a kernel
configured for a core with NSA. For a core without NSA the patch
changes nothing: the builtins are only used under #if XCHAL_HAVE_NSA,
and the generated code is the same with and without the patch.

> > with a GCC built
> > without NSA, this patch fails to link (undefined __ffssi2).
>
> This would be a regression. Implementation of __ffssi2 can be ported
> from libgcc.

It is not a regression, and I should not have put that sentence in
the notes. Sorry for the confusion. It comes from a test of one worry:
with a GCC that has no NSA, __builtin_ctzl() becomes a call to
__ctzsi2(), which lib/clz_ctz.c implements with __ffs(), so it would
call itself. I checked that the patch cannot produce an image that
does that. With generic_kc705_defconfig and GCC 16.2:

  kernel  GCC     assembler  before  with the patch
  NSA     NSA     NSA        builds  builds
  no NSA  no NSA  no NSA     builds  builds, same code
  no NSA  NSA     NSA        builds  builds, same code
  NSA     no NSA  no NSA     fails   fails (unknown opcode nsau)
  NSA     no NSA  NSA        builds  fails to link

A toolchain without NSA cannot build a kernel for a core with NSA,
with or without the patch (fourth row). Only the last row changes. To
get it I turned NSA off for GCC only in the dc233c configuration, so
that GCC and the assembler disagree about the core. There the link
fails, so no such image is produced.

With __ffssi2 added, the kernel of the last row would link and then
recurse.

Thanks,
Tzu-Ching
