Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204374;
	b=Se+dGe3r7JxF7MrO+CT2snXj3ikemnHFlN0ywt8DYwPDVHVnxXlxTlHjQh1E60uZMth1
	 0knYVZlFJPqb/Ex42VZ+Y6LLnIG0r15vPHdpQFNdBidErrropMUrroCrfnnzUPMwUkPPa
	 Rqf9QRx4jM06qG4yqVLb4g8qaDxg8Pn0ByA2MZNhZLCOOZNKg4hPBiosk95WpWmqT3zF2
	 TGzBgpx/ldAQs1wwxOE7EPseSYiGHkq4yxOTSkvtdBwcx5wAjk4YezSjMD4toKeapX5PR
	 A3o21ezcXG+REWWakI4CRTV48uZTGuYoKoOXtoBercN6l1Dpq2a/u3QIopcWP0H04hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
	b=sZWssqqssCGv8X85C6emRAwzeMeFmznzq5/8MjsBjJ7fkcrhyTyfS1v7LE7TO7SN9+xq
	 aVJxdRj0h+cYwLWrRPrJ5n6sjKCMBqV8SlF0c7KpSLyGFJShVlKFJ97URYz3JNy4pXWOk
	 bwE0SWKfvuqEIC57Tu6WW9cCU5U9gnDaih0fOJa6Av6P2S1ohjWFUKhlie10jeqtQ0hOi
	 gYVjp+1aH+ukwxKH/ez+9bFotR7xMeL/igE7f6zJelSgjXbUaJz8eaqIoNKnZmcWrn076
	 w2OXj9oimwhWIWyESOIBBgxUO0BUqCstbldIttvq0FtOYf7LzrBUzgrp8uo2c4NXvmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uojymVo4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68279606A334
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 09:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68279606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uojymVo4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso67839935e9.0
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 01:39:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204373; cv=none;
        d=google.com; s=arc-20260327;
        b=lUv+rPDe/Q+WclOov/ktc1ssXWtMaHQWCUR4bOyPzN2K7pYmaOiPPS1n+X6wPlJxzT
         xRzbxUjfFK554BgyK9YiTKKHI05aIeUuUVTPOdDorhLScYs092qz9g3C0UdtBU/eZGGA
         h3eVJgkWVy64WvFuQxQKY4W2QjzXKTaNZqSN6KLEiesFXyDA5ZXEvUxi4zDfVnls1qZN
         hhUGjDvt08P9yhdk/vFehL+7lMOPm2m6V30XqOAhZlNTKhZ4v/8viDP3m6CkyHjlqyQy
         EjZ9uERYXvZqasMEXqXcYLpaifAwoB/hEBwuAhjzFpWBHMm4b9cpVlGM9tmYvyCEtPUT
         j6WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        fh=bX2stTtVJzYd5yo0bGlkI/kmmsRF8ruygnKIqmC/dE8=;
        b=gMNqIwe3umOhDPJ1i3zDJEJR/zxdMaB19I8FBNACYPQMEHf62eYYo4F5By/qecbTXE
         BVXv2DVZEZ67nPNAKeN15W9s1Jqu9DHp7n/NxPr5xdk/jesQuKKqd6CfOupZK+I4qrQo
         137WJm3tOCoLdYArs3QIgoghwh/7v19byvvvEzQLE5UBZAOcXd0T19WDjAAN95PWOpLf
         GoekIAn9E9IFJWdKqUFhXiesHWQKl5F3+7lnVAVdMPMlkEpUmdP9NOS/iBjtJVo/liCl
         MleQ5tU6P1dodIxqO1llo58NPErXN131bdZOCGnPJ8QOwUlOQzbihf2SqghW/BB2wXR5
         Q5hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204373; x=1796809173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        b=uojymVo4Kt66LnFTG1N6/HgtFRK7az7y2RzQgJFTnedufoXciau1ef9QHXwoKPaJ3z
         rC3wMeEIFjnA6TKsYrt3EUhzN44cPnNbnKjPeJwZjLT8njWLTQ5AhRCjGdA+m3bQm/BE
         ZN1gEPEC+kn22St2+HLYLHv4TwX2gzkx9+XKa0uB0BWyqiHG0zhsGbmuJAx+UH4m9xTO
         fceddR+2g2VKaHG9VguffNlTSW1mwk4tpI997YvFx9Nmc9WKRKGfpzZVyYY/7W2hGR0i
         YkoNcS6jRZSmSVSbmJ6zs1GJLGLJ7r/X6K/opTcFAi+7Qrky6ESIXJT0zeFlaIxmh8eY
         Ksmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204373; x=1796809173;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VjPPw4IyWGqgy8gfpKMOWNS4K9CpVwkSaJ1JImxiOow=;
        b=hzE8jX/tQk5GPbza+k2Pah0t8a76Z00pNxhwiGPr66NxRNf1yiP8OapzDMkBg83/AJ
         Sfh0max2vVBLpgk5wKPh/UBECilCPbSQqn2LoY8VR1nFyZxx0+IpUIAB/mbJeQeQ1t6/
         R9LTy6xKhK+vY5NoAph0Xv8QbYGXS+D0oxOx6bm+8JeofuIN2z/Ht4Kh6y/fjhUQVkIB
         WW/kn8tRBGIu5/529h9gC+wvvg+3EMN7Jls55UBiX/VPYpJjqVFu9ccvnb0ouuAlyvJh
         FNfngoC6Evi/hiQGGHFM0MtOCbayX5ZLx5pD88vKZO/r/qhSSV1w5nFg0aDpCX5cwF44
         0fFw==
X-Forwarded-Encrypted: i=1; AL+hErGbVl7/gB3L1ZZXFg7yoL429Sg3Lz4qOz3H4z8yF8eT+aw1xQ5UfbPtv0GieB3mwd5ZJ7pXSGP+m9nf@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hu+O5eByu+WTbvXzCgQySGTqFS7jqtE5Ek27hCZN+64U53HWE
	SW5KCET5XnkXmYBbZfwYx51sIAQiamlJuqqk3djXsjIwciVl8kKDO7GAP4EN7U03UprgrBN0t18
	qZLg+w0td6VvWd0EaehNb8475xoc0f3U=
X-Gm-Gg: AZFdTZfdUk09/gHn0K2jy6OMEqr2/a40GFstpTJpPx+mbGtRJpe+a8zHbwIQUZN+zYq
	f50HKoRtYZl05+62YKRSMPIZj/Ax0n9epiFkMrF0GQGlIWB5Lr+s0BQdoipvnuuuGmAK2H+1rhQ
	6Mic/IDdPUmgraJvuCvhMclkuswOfC/0TevuBN2yPTiTpm3VSjjS5L1kOUhzDR1JbFdeSD/adSP
	zNZ/qJfB81MN7EjhvwsCm62ORIBwNlf0oWduha8PXRTNvf0WPT2txS/Kk/ZzkCBnFsFMNk1XynD
	V+0UexY5cyv8Ko7wRsiZgTuFPbX+Uau52rofViYsOgtdxL9xsb6i0fTTjzloL2ZWoElTsbMVQFf
	f7jzgF6ko4cAakKLEVZ7tcgwTbaU0X//rXFsgKeSyi4AvJyVPTb20ZNGyalMNklokRbau2LL4Cp
	kbulrBXN7bFnzo7ThgSg==
X-Received: by 2002:a05:600c:674f:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bb8880fb9bmr758072075e9.23.1796204371714; Wed, 02 Dec 2026
 01:39:31 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123135148.1146372-1-elver@google.com> <CAN_Opa_TKjDAWz8EQaw6ro=joymwurpcy-k_x=q4E6TLt6ZpUQ@mail.gmail.com>
 <CANpmjNNOVD3KVrau5KD4WzqxoMkZZoJCfdPzvjLmZsGy9zXBug@mail.gmail.com>
 <CAN_Opa9zKzSptpNOnCzaW_EK0oT=HDDVoJxy5Q0crM+6b9bR_g@mail.gmail.com>
 <awdlqAbyRyJdSVeG@elver.google.com> <CAN_Opa-Oa1-NiR9bHLkT-Z1pb+JDTj+oTKv_phVitVtwsV1EDA@mail.gmail.com>
 <CANpmjNPdrfXokReaOubYZB9+Q9tgemirCikP068Spn3rj1ACrw@mail.gmail.com>
In-Reply-To: <CANpmjNPdrfXokReaOubYZB9+Q9tgemirCikP068Spn3rj1ACrw@mail.gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 2 Dec 2026 17:39:19 +0800
X-Gm-Features: Aa3M54qv8cqgxJtDEjbWBfhh-1u-1X8VinkSu9ml8ojUTrPwo9e6NtgaSbpoJSY
Message-ID: <CAN_Opa8chz9BJS7zDAWkfFvqVLesSYS8zTzUpP6rtJrQa2nLQQ@mail.gmail.com>
Subject: Re: [PATCH] kcsan: Detect cross-CPU races on {READ,WRITE}_ONCE_THIS_CPU()
To: Marco Elver <elver@google.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, Alexander Potapenko <glider@google.com>, 
	Boqun Feng <boqun.feng@gmail.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	Dmitry Vyukov <dvyukov@google.com>, linux-arch@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 9:09=E2=80=AFPM Marco Elver <elver@google.com> wrot=
e:
>
> On Thu, 26 Nov 2026 at 03:58, KunWu Chan <kunwu.chan@gmail.com> wrote:
> > On Thu, Nov 26, 2026 at 6:48=E2=80=AFAM Marco Elver <elver@google.com> =
wrote:
> > > On Wed, Nov 25, 2026 at 05:40PM +0800, KunWu Chan wrote:
> > > [...]
> > > > Makes sense to keep the test in both configurations.
> > > >
> > > > I reran the three new KUnit cases on next-20261123 with rcutorture
> > > > disabled, using the same image with interruptible watchers on and
> > > > off.  Both runs passed all three cases at all seven thread counts
> > > > (21/21 per run, no skips).
> > > >
> > > > With watchers on, I checked the console reports for both remote
> > > > cases.  The two accesses were on different CPUs in each report.
> > > > The earlier -EBUSY and remote_read failures did not reproduce.
> > > > The separate 60-second rcutorture run also completed without any
> > > > reports involving got_idle_tick or tick_nohz_handler.
> > > >
> > > > One question about the IRQ-off path.  A local NMI can still write
> > > > to the watched address while its KCSAN checks are disabled.  If
> > > > that changes the sampled value and no other access hits the
> > > > watchpoint, is an unknown-origin report expected for THIS_CPU?
> > >
> > > Yeah, but we can suppress it:
> >
> > Thanks, that addresses my NMI concern. The trade-off makes sense
> > to me.
> >
> > >
> > > diff --git a/kernel/kcsan/core.c b/kernel/kcsan/core.c
> > > index 51340bf1d4a3..b3e0c2627712 100644
> > > --- a/kernel/kcsan/core.c
> > > +++ b/kernel/kcsan/core.c
> > > @@ -689,7 +689,9 @@ kcsan_setup_watchpoint(const volatile void *ptr, =
size_t size, int type, unsigned
> > >                 kcsan_report_known_origin(ptr, size, type, ip,
> > >                                           value_change, watchpoint - =
watchpoints,
> > >                                           old, new, access_mask);
> > > -       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE) {
> > > +       } else if (value_change =3D=3D KCSAN_VALUE_CHANGE_TRUE &&
> > > +                  /* May be due to a permitted write from NMI on thi=
s CPU. */
> > > +                  !(type & KCSAN_ACCESS_THIS_CPU)) {
> > >                 /* Inferring a race, since the value should not have =
changed. */
> > >
> > >                 atomic_long_inc(&kcsan_counters[KCSAN_COUNTER_RACES_U=
NKNOWN_ORIGIN]);
> > >
> > >
> > > The downside is not detecting races with uninstrumented code, but usa=
ge
> > > of *_ONCE_THIS_CPU() is still rare, and if someone wants that coverag=
e
> > > back, we can think of something better. In general, I find the unknow=
n-
> > > origin reports not all that helpful in many cases, so my preference i=
s
> > > to just ignore those.
> > >
> > > > Tested-by: Kunwu Chan <kunwu.chan@gmail.com>
> > >
> > > Below is the complete v2 patch with the unknown-origin suppression.
> >
> > I tested v2 on next-20261123. A 60-second rcutorture run with
> > strict KCSAN completed without any reports involving got_idle_tick
> > or tick_nohz_handler.
> >
> > With rcutorture disabled, I ran the three new KUnit cases twice
> > with interruptible watchers on and twice with them off.
> > remote_write and local_noreport passed at all seven thread counts
> > in all four runs. The remote_read results were:
> >
> >   watchers on:  one run passed; threads=3D5 failed in the other
> >   watchers off: threads=3D4 failed in one run; threads=3D5 and 8
> >                 failed in the other
> >
> > I also saw intermittent remote_read failures on v1 with
> > rcutorture enabled. Have you seen this in your runs?
>
> I haven't. I suspect it's a flaky test because writers are also racing
> among each other.
>
> > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>
> I'll send a final v2 with the fixes incl. to make test more robust.


Hi Marco,

The writer-vs-writer explanation matches what I saw in the console
logs -- the old test had all writers on the same global test_var,
so write/write assert reports dominated.

I ran the reworked test with rcutorture disabled, three times with
interruptible watchers on and once with them off: all three cases
passed all seven thread counts in every run, no flakes.  The
reports now pair the writer and the remote reader on the same
instance from different CPUs, with no writer-vs-writer noise.

Thanks,
Kunwu

>
> Thanks,
> -- Marco
