Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797140747;
	b=D1PzCbm/SRIBH6LKXdl2K6F6157zoFm7RWgP7pgj49IWj1C7M1zLFOKFzKLy0+H0XOk2
	 F/ToDRnWGQkampMuP00OECfIySi0mdImyj3bhIwVrdFiesCfquA1nfKDtexIpIyeyg/16
	 hAf2W65jsw5OjgFwVJX1r6qn2UU2oy8hCOftmRBD4SQKuUAkVd9K2G3/cyqVOymh7sm1F
	 rd8+n16f0whQc29R2SnALQaK6SAzUWChvlsd5NbmrpwxB4MBGU3sqicUAXp78TQKut5Vt
	 P7q1CFNMCpGJBWtUG3cWy5eBQTd82Skk5ty/fpTbx4YVqYGcs4mqfJtAaPV9XcgGQyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
	b=yCfWfUAwJajZI12g/Am7YiBUO0ZC/YwOrNeGL0gSr/4c2dE66APK0ilO/B2IaD2AI0YT
	 j40xMVYeEhUHyQbqYi2xHMWYoeuJH6BI+ZeWpkfjO9c15t0iP/21oexG/k/baDgMaLzP9
	 sxGYY7JUjMqFM1Buce2j7l8ptz3/LOOOg31Z/ngZktRAd5Kqc5Vgfl5PjVTlKfzlr9+6/
	 8KrNj0si+mhLX4YyxYPD6ttBQdGuAZ5ScAONNPc2Aigj7485LjmtKB34OYTpc31gxy2LS
	 N+TpsGRQBHJIaU82SK5hsuedl+zVM9pL+m7E1kM4t/jZuEqujpe9xncvPtt4vh6HhMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erPyvqKU;
	arc=fail smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF05606A31D
	for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 05:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erPyvqKU
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f20b304c0so200379685a.3
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 21:45:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797140746; cv=none;
        d=google.com; s=arc-20260327;
        b=fXcBboCAED90+Ahan9yk1CEvWsXyFCiphuiDxE2EQzVggE4v4qmO2JjMtaT9RU9tvB
         GyKcvLd1iVLKjdsQlay3H1it9eS3pxsAWkAeUWwFG/y/sOQrSt52wtYWCyYu0rutzd/D
         IiOw4cjMmVyd8m0RiQGPoDwDXkQruc6ZpD7dnP05v6msyXiBV4rPvVyaxGVUmLYdlJLF
         egaqdL3N/iygXpZDwoO1QpzmFdlZYTkrJCIhIm087jjvFD/ziWTfZy5MoONM5a19jf8W
         sJx9jpkOwKkrNEShoMBHc11KRnEVSvsmKw/e4XJlDJYUbBwxQOuslJMRJZwuSxMtKr3D
         8V/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        fh=opepD49igqlZdEb89sDcz5XJhQBD68JOjGqFHkU0rTc=;
        b=dJi5eGxu8ijz9YoBx+BW6ISh+TRyMpUB0XMMiLkwbNRPZvISN1ddxCFVfRWJk+2Kb3
         7gdGEkV1Toauy1xbC1/ghsnDebB/6qyCSyX33wBMZEjAt17fCu1AaZZoQfz4/4aNDiFb
         EWxjCqXeEIRHZQ9ymqSETxHuDPkRhUjMZM4jLyzUxUhfXMgsaSbqDAKFONcD1kLmSgX6
         2lqUsfPM/OWB00zl3oFuzwOKw+HdDjKj2gwNGlNa2cM/AS/jvRrvO6qbhEv7XG2Ljig4
         IsMWFTOz7Y4ISMTgLqP/6YcO1yrPpEIJLtrUsnJryIcbAtT16Lhatw0x/hToVVxbg18A
         O10A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140746; x=1797745546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        b=erPyvqKUF8kIzJhWEdRrj+ALKzMpNxU26LzttWCumN7Nx9W2tuNP1HKrgMIkCsCuxv
         V+Rr8/shvE/9WHq6Fk4ud/RYeIfBAklwid1t9SsK9A4YZskDAdE/q0DE9oLvAx9bYLvG
         xeNiPCqu/S9APIwMKacXWOi1QsN4M8zeZJQowHnC1uSYZOtxA7+B7z+iCrr8qIoHmNSP
         GrX6htc12DGIsMkYLbk9eWrB/4D5WKkZ54xkoRIiOJBVDecGIFZrUOnw1mdOvP88SbGW
         f+FbVRfr25HBKI293lAXl6G59+ZPLDyv5WsxiQnVkxu/YK3LoQm0loMm+FTJWNVRaoId
         okhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140746; x=1797745546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        b=aPhF/w3lFhnEJpYxgSWsMTFLC3xDUDFuvNdWtKClW9hKmTcg/M4ot/QfyImMh8MwJT
         czDQ7mCxh0FfUcon9FdC+BnfekT4xexwrlOv5l9Yr6lhfkWXkukmNw2MJ1Uk3Y2u3ZXj
         vK2SyRmxrlWGtUD9u1j4mOIWeloYIxpBmDhSkGSwvk/Uk6o5/pkFwyCacKC2SyZbLSkG
         8h0kopFrYhnvzoI1isfGJNZP7LgKGYWA8yaZSeVx+4pIsZQEWHHbodkyiLWRoHl9/twI
         0xkXLPbkTbAcVfOImJTj8L5lPALpg4yHbCHeKKqKChRzO9bhJ2CVDzHRqxnOiqQMcKKs
         jxcg==
X-Forwarded-Encrypted: i=1; AL+hErHC3eTV85P66E3g0kcocCYoRtPw5OW/EAfU7gtsFZ3WKlct2H293JdwmUDlpQapdG6Np0TAnLpPQthQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8d6yidRBezJVR/2R4Runq/Or+4PDwKsm2MVzhIxYOL8jyhJ0By
	SXfi9/RB4uVPOgqZY9TXij1cSckePy/PuCpoc8SIuXUAEd8EQNbGlMj+Yqx8xmXb3I69v323sCy
	/Oqabapdmq6EWq2cnwBwURNkcJT9YGlA=
X-Gm-Gg: AZFdTZf2UyIbYTz5A1zMtJ8bwKT+0VIwoNj16AI9wQqMWK53idA6aNi1Ons0Z4gPJHa
	+ALbcI2Y2HBY67wWljOPD0DrUjTBBupEaaIG66ltkr2x8R8UniIEzimzHSgzB8GMgPXKPl7AFOr
	pA+qOmSoHKVay4nSY19oL+JQTjrpYAf/BocE26BKEXxgmwQx7mIjRQ4Xq91hYDWOOC6SLb2w5Eq
	/moXaSs4AxeXgcOHwaG/N2yTb9dIMjn12RrgOZsfCD/IuhP9Sn2PrdzNt2eydLox7ijIp0VgFgL
	8wYDzAbfG8t5wY05BPTMHlAZ5U/0q0q8dFfF45LmhWv4gYn1+9dw9R3eUdZ0P2wgWQfteNWhXXR
	g1n/kWkmTqXdyEDBSHb9Q/PgI8nUsKZgwDC8i1Jxx8Odh3He3kL+/R/U5y8b8IGzRpfZ6jGDIpN
	zb54C+WwviypKlA6hh5m0isF30zzVpLdgWZrEThxubyFAyYuHgBSFngnUL
X-Received: by 2002:a05:620a:40c9:b0:949:73f3:840 with SMTP id
 af79cd13be357-94afde49f27mr608126985a.27.1797140746112; Sat, 12 Dec 2026
 21:45:46 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201142253.1986402-1-shingekinocore@gmail.com>
 <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com> <20261213050654.2617916-1-shingekinocore@gmail.com>
In-Reply-To: <20261213050654.2617916-1-shingekinocore@gmail.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Sat, 12 Dec 2026 21:45:35 -0800
X-Gm-Features: Aa3M54oOP1J4YX_NBE8-xzd0nFwMfl3Z9XOWoLSO_zAas1C7nY4Lff1EiEx4TMM
Message-ID: <CAMo8BfLm6gEjC=7GpR37vd9QV2gm8Y83Xt_DedXDb4f66SjsHw@mail.gmail.com>
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(),
 ffz() and __fls()
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Chris Zankel <chris@zankel.net>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 9:07=E2=80=AFPM Tzu-Ching Yang <shingekinocore@gmai=
l.com> wrote:
> On Sat, 12 Dec 2026, Max Filippov wrote:
> > > The builtins need a GCC built for a core with NSA, as the rest of
> > > such a kernel already does (entry.S uses nsau);
> >
> > This statement is not correct, currently the kernel builds
> > successfully for cores without nsa/nsau. All uses of nsa/nsau in
> > assembly code are under the #if XCHAL_HAVE_NSA.
>
> You are right, I worded it badly: by "such a kernel" I meant a kernel
> configured for a core with NSA.

I see. The configuration of the kernel is supposed to match the
configuration of the toolchain. This is the only supported combination,
there's no point investigating errors if that's not the case.

--=20
Thanks.
-- Max
