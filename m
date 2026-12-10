Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942982;
	b=ch4sIiiQXxbAl8jgeqpkbLYB6+FIlzH7WQX/yxAXVLZUeeyxoez9ya22cMe0iBpDyydJ
	 QmVuQ81UQKrtuMH0he+l/Hih0KBLEBzq25N5m98ygZGjAF+r3TCbYeOlBOWvrtExhCO+T
	 YzjA7LXMA72AHt4Aoig7DHSW4njTCA+JOPQWNQR1fPfPnEKX7ul8ehTTIIuRyoYzgso5j
	 kLyDjv9Yx6hT0C4Vp076TWwqbFkwdVySpq1NeipwHtQ9PgvbOD1f01odNfSwU6xM453rc
	 MZx7I6eGis7Zzv3hLngUFRsm3x4TKiFgYzMMmBNML7nVwBnfcb0K3AwN6kKg37MryEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
	b=2CKxsuIZi2xX+ZRtCC/hcrwpVcUTRVJ+fpY4RQpeolOUUXdfWa0uhBpCGldYlwpmYU+O
	 ji6zLZMflwPyk6fZm4rp3GiveeNqZkARkSijipH69t8LespKrR6V55fNwe5OlPTXMcuG0
	 pAGUN5GG2sHFKQZLBu9eaQjyp/Ttwvj1mPK2FLYki3EqHtAgj2v1BWJBLXHQq9VcmKxY3
	 jLtfpZMDmKrQPOJjZ+Dev4eLc9d9VyNyZSQr6xsB+bRRWRlINudyocQ8TwL2xju5ppD4u
	 dZN2bIDmEaxo5s+ThdHgtryjPAsLxmatqo7rWyr4DYRMWzk7dCEtwZ7FosEY+GoOF3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5CE606A32D
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 22:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8ApKH2y
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so15778266b.2
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 14:49:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942980; cv=none;
        d=google.com; s=arc-20260327;
        b=rD35YHd0N7OlKvXNln4CEU34j13J4A/Wg9m56znxipoHFJYLG4nBaxLKocAyx156EP
         LTfqy4/720AGl6doKLjRJLLvjFS6r2fDXn4kvTIKvg15cuwz3HaguqzD4+t6YHSijXBO
         StIYOh9YJVyr9LVyvBMInSj6pPuZG+rLV7/TiyEmxfxQu9Pmh4N1PYA/fMMUrOIAr1IO
         j5H3dJqSLge6B6e1GLdolePkYR+D7FBPvbrV/n11GZkNAcVO44PeQB3nQDRvxRLPObuP
         YPP9DaJ1ZxknCgmet9hKM340cJ5ySf2/Pd6l+3oViOJocQ4IpBkNMcPB2nIey61naztP
         7LEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        fh=lWHCymQpAHRjbi3zX7ADzBnqaxL/foe8VWmyr65LxTo=;
        b=H1c+91N0a7i0wL3mOm7xfX7yit5R0+yCj6g+sXQfX+L8FZbY+AoPcGDqfO1dweRHnQ
         dKFc3gAStwiTy0zr7mSxO4EwAuSeKa+XtgXiQXFNnwzrnIX3rZIwLrAH3YBy+aeeTdVb
         0kKSnEhslAF7XVitugr3s5YX/5+UCDPWWCyYlZhx2DwLCHRHc0PZKhl1zOJuR9gho65c
         RUZrj+BPfCVZw5HEgPEGWc9rFvN5k5WRLkeOLpF/QBBwZP6NsBZ0j9q1H/01Ne5Kf3BP
         qjkcIcyfJbfW4O0/qnMwxaP0OtlfvP1FsnNHwkUUpFZ8iJyuhOIOGPLXlil04DIzDrQo
         Oj5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942980; x=1797547780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=l8ApKH2ys2BmlbjAZtey/TGmfFS1wrKAGe1w6JrgdIvWr2vhmc5TwDk/AjtvabwSgp
         +vk+NBjBW15uSv0EZlkbGmx4HP6ABOPUD9dj609PrHikkJJ7cVN9FwUZLleh05wR9+FY
         R2zInqPiWfNdOA/H8txr/Dp2fi7gx+8gJeizoIP1XZSrFrgGW8DKH5r3GIQ22aAaxffI
         jZQ7wX4Oe/B3j8K1iL4jUIXGSNaP+4wyFn/sHroFNQnRXGeNSMToZr0NtEvwud4yQlDC
         lsF+mKniNupoLCIeD4nilzzHfCAwXilLS/obQY3deN2bxCsLCtIMBL5arCTsS/L0qDdO
         YIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942980; x=1797547780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFpXO8qNGxTb/Vui62LjL9nUED35hK4ihcTJs27T2Jc=;
        b=nFPmwNSgCbSw2ZPzv3aqLr8pCSd1r06ecmmo8Tymyh5cI3WG+Fgt9HQZC866VYbOaw
         77QjyM51Vv7W6R1vYNSvgKisAnH0vhEUdEuUftcboGIc82ucjCLAxRY2ziN4kEXVUJyy
         /Jp2tK56IqnJ29UqbX+sT6j/5waeFVEjWIDg7H6AGjXU3bcqRkj76vD4zBQQpGlKRrLS
         oTJIx0oJOvomocFO6OhvweoaZDmLGzV+TodX/l3DN/lCO4Go9DN1FfFVfsm3rbc9Zgt1
         gDMWeUDnCInJX9Xa6YrAClkhqFNoBwpDef6zKflGe/MecvTQrH/sPwLcAny7tvXwPGGK
         BApg==
X-Forwarded-Encrypted: i=1; AL+hErFhhbc0DZsJ2dVkPcjsOQN/u6+PQtyw2hVkI5LTOivSor07x6Hin6wnGn5H991lv+fVCNgeUO5Touq8@vger.kernel.org
X-Gm-Message-State: AB4q+uFF+exojIdv9G/jb/MI6DhdZQogQWD21cZQQ0keBHGamvP94gG6
	5JcstjGiKqM6FnShxmvc7ndleO2Mv/fvH5X5ZNOnx8ar0ldEpagG/J/574i/M5Q/1H5ZvHoH5Q9
	CWT5oM3DiMqh6KWUUOX4+Xgt+ELqDFvk=
X-Gm-Gg: AZFdTZdTCt9gHM+WATl8UpfIA8ETFdHIvpdBDJdFDnLHCWq1XjqlE1BvmuFagTiG8J8
	z/J/nOUeUcOXoH6LkfSFgNbbdqDV8FnuisshB7kG7NXhGsAdT0ahZSM6v9Eer2MYpY+k36lq8l6
	S8sjU+PijyyOheBdHJa26c/bny35I7leRcpL4LxMq3nklJ2nx+rphlQ7nOYLKvGZ1ORm5Eo7U32
	EeJ+BfjMzYo15fBCoDJ5Yjt8kcDqitpAWKax/68Vqyq33VLsgRGZkWMqDB7p0RywKFO31j6pO4n
	2Hdyfus28ZSON8l46BpU8fHKMQb6rQGuBeA0qvY0Uw466qO4RjU5emlRfxt6RDK00a/jT9TF6vq
	d4UfCPxslVgIMl9e6woDifEflNZuVX6t0L4pd2wVt0XkawQwQvEL98qF3vc4W5vjR1NUuq+e+Pd
	BVPRkdlpHrt1edHwBw99Hb03k=
X-Received: by 2002:a17:907:1c82:b0:c55:46b8:c9d1 with SMTP id
 a640c23a62f3a-c55d10f85bemr47532066b.10.1796942980061; Thu, 10 Dec 2026
 14:49:40 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org> <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
 <e0db8b8d-5407-4c5d-8364-9860ed7f4612@app.fastmail.com> <axfcBLWiTMcctQod@kernel.org>
In-Reply-To: <axfcBLWiTMcctQod@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Thu, 10 Dec 2026 23:49:28 +0100
X-Gm-Features: Aa3M54o1TzYEUGlOVPHsqRQDM4rBSetWt9oeCU_J9o6G3PpKS4ArjIGHfdrs-mI
Message-ID: <CA+=Fv5RwQ-F4DH5p=f+tKvoRoXGCZhGXkzxQ3ONbqaNAqzEyQQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd,

On Tue, Dec 8, 2026 at 11:29=E2=80=AFAM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 10:31:15AM +0100, Arnd Bergmann wrote:
>
> > Could we keep the constants out of asm-generic/serial.h though?
>
> The constants can be used in many other places, I just left them out for
> now to keep the series manageable:
>
>   arch/arm/mach-footbridge/isa.c
>   arch/mips/loongson2ef/common/uart_base.c
>   arch/mips/mti-malta/malta-init.c
>   arch/mips/mti-malta/malta-platform.c
>   arch/mips/sni/a20r.c
>   arch/mips/sni/pcimt.c
>   arch/mips/sni/pcit.c
>   arch/sh/include/asm/smc37c93x.h
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>   drivers/tty/serial/8250/8250_aspeed_vuart.c
>   drivers/tty/serial/8250/8250_pnp.c
>   drivers/tty/serial/8250/serial_cs.c
>   drivers/bus/hisi_lpc.c
>   drivers/media/rc/serial_ir.c
>
> Best,
> Thorsten

I think my last reply to this thread misfired, it never made it to the list=
s,
sorry about that, here it is again:

I see your point about other platforms using the same port addresses.
For Alpha, the two Super I/O files already call them COM1_BASE and
COM2_BASE. They also share the IRQ assignments and parallel port base,
so I think Arnd's suggestion of a local header fits those two users.

If Arnd moves the table into the 8250 driver, that takes care of 2/5.
My preference would be to leave both Alpha patches out of this series.
I'd be happy to take the Super I/O cleanup separately through the
Alpha tree. That also leaves the rest of the series independent of
my for-next.

Regards,
Magnus
