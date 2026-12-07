Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636659;
	b=njJ22Nga1bLDixTTkXpnbc6X/0pas1G+pi/23fCHukSl8cnoPa16EdzJfTF7bEATDbLI
	 kSVqzu6hWx4cs1bqGH6iJUbVkmjyn0XN/R/Bx3euI592+UuLRi5AjxYJSX0crlwS2WkZk
	 BWtsddLvCz9yQeQ3XfXa1TRxHfohAQhkEnex7P/tUxlH0aToJoSUtBID7yITdG9Hfaj4w
	 mlsUBWILTWukkjP3Fs++k0Mu42Inj4mNqDcgdqY1WM/2FyC2FeOs75M5PaCW1NnndZTrE
	 p7YamdCRYmSm+x8ddm+zSypx1sa2yLXjtonMnrKCZf9j7P1AKgYYQQ8XcQVf0pH2kUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
	b=CHazIEfMR7WnhGuwpg+Ayn6vAbkIoSw08fpTBv6TvcW/UcIqWDyCwPchbadJSgdAfszs
	 QanO1Xzzr/7xOq/7ZMWhtondZtGNykKORqevyV7XNAb40f0npsnUSHMFyVtwpPoy7fi1k
	 WfuBfEf1/kxSPb3nTmDuKBKym1ksOAao5soJJ/+Mx/xpEaXT6PWHtGzttilq4J7t1eLWO
	 3lXmVKhm7pzj/01qL9QdpOiDbKsyuzVZr23IHlvB+SNuLyzgJDqpUYqX3rPkpynYbY/An
	 5iq8vjtw2j0n65qMABjDxlWgDlsojsqbFrqr6LkgjpuwDMTONA4sf64ew8obCW+vyWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jjb6PA/C";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837DE606A31F
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 09:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jjb6PA/C
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4264484a12.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 01:44:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796636658; cv=none;
        d=google.com; s=arc-20260327;
        b=rYQbPwGCTViYu+NKJGqSHrK5Jl8sg62psxU3IQZzj0BU2M/4yn/KCc5qAAauhxIWOJ
         c+f3LOFQ49QKxfbVMIiUHIFxSad5aSsh7gwusdsrmEyQ2a0HiLq8gDERsEqQqpeBXlcw
         OIC8sr3Sv6VuoZV9OzeWE4t+E+E1KoL1Sjl3/F139PX6+UKRCcPEKMb9TpVhRBDSXeq+
         G/taOj+7w7wW6VPvbhR4UcnQrBNt80tKnHeO0hT6/nHxlnM601wSChwor011pn0/7Xl8
         cfFJtOMrz87gMuCno7fjJiiBhBIZFqK2F+7bmX9cewY7Qwp91tn1G26atgypz2tDoMw3
         cTaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        fh=V8Ovmu9oxyh9RDdYcFPVxWwb1bpBL53up6+W4Rdv9nk=;
        b=ot3N39I6LcYlYPLBi3/egbjxwKWKrOy6dR5b9TEngj1+A5COarX9XH456bzkJykuZO
         T0t6tC+QVI+S04BAO4pxATwtyNjhQ1Mk79D41MNoocI0++g8EwY8OIlZR4y7yBhOwdhD
         1VoJo8M5oYPpiRifpK23XYw1PPJvJ6qo9atEaGwUdiJlX+WFEHNGfDT1YX9oPOKmloX+
         mrwKurP0jx2HGkNzabVrvAfDn0Ppn+V65WP51Iv+Uuut7tVY4yvl/3jJhCZuoMbO7tvu
         7zjwZRQ+RSWywwHV4jC37k/WLzpsG6Arh/QJXYhobHayzPgbtVmLw8Ep6ujgxvPnU5CK
         TqJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636658; x=1797241458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=Jjb6PA/CIVvZCZApzHQNRWjoT1OVNaKp8Twu3PRrKw7Bz6GJeOtnlBBxOUg+F17Jri
         TZtIuKPw9CPNEvR8pUd+Pa8w63y3j9IJI7I5OqIUbbYBX0XlIXgKNAt1hlEKBMk9zAQl
         lWalWWzO7D3vFU/2YtyYwprgj14s1DQnUKS3OvCnlSOAyN7GXn9LSaNrJE87h9IIqlqA
         R7pRuHtvoWz/Pj14MRsv3hgnI0ZlYn+rNamGwGIVWKhSf6Ak3cYOLu6En67gvs6H/syh
         8mxaOJxZBsFxVUMFKYTI9P9eSFlY3BXbVHVk0IC38Gqx0LpJEkLPt3PhRurryUI0XTQd
         1fNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636658; x=1797241458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcVzpzKOyj4LTVrhOIx5sJa5Hy4pXWZlyygI/r6SNzo=;
        b=FdTonT+vncz7N32rhivJocr4z7j2WRJi/5qIEOw6OKOgfVw+N0BaV/RcYULOcKRMMu
         69+mwfy+a3L9bSFYv0DE+9G+Cot8CxibUQJPtRzP3Cb+EbijQt7qFRB9HrLCXJwgi7YY
         4npTSiml3eS8CKyvdHFA6zNIJCVx72Mc36/paK1pSPQAYtKrjTBMJBk/+9UUHKfeLyA9
         C1DoQzqEB4q68RTMqr9tRuDJ+jOwCccVG1f3H+4aUB7bOTMwZ0sfKD/0SIcuEBOWebEu
         cH7q8s3gfkR47umMrUfxfTjY3aKgBLRS/9l2S6D/5vA/jUiqBRJFBUGWB0wrCZgwk9to
         HIFA==
X-Forwarded-Encrypted: i=1; AL+hErFcagdq47M2lvO9YJDlFlv84NiP+AH+Ct+WJ/bk77VtmefjJMyXStKDStC0N8vTQl0GlrMlgpJCrw/B@vger.kernel.org
X-Gm-Message-State: APuU4Z8iUWlzQ0vIWj6DQSvuEYCjhVHwtvz31QVoU/lwq/lQoapyXrV5
	uRJT4AX55bw0kSyf4b4gEKWZp61vqHpwwtMan/M63Hq6NUnwFINAQvMg0gdZ2j1rlK8zOTzJSWR
	btXM+Tvs3shJCIOmIIQPw9L7S4ETzID8=
X-Gm-Gg: AZFdTZf1vP6YwqZ7whkNBTnECCeMS4yhflRMTbLblEiDhCDYd9HRPPCrSEj117ivqNs
	Vjxc3QfK3U9qfWdQ0OTLhhX/LXKC7gSz8z/CJtSxQF8N/hD4jwVQz2FKbv5Pd4hBlSRKQjxa6Lt
	afga0CczKf/byqQjNi875WGIV3F9149bnqG45j/qBMv6jKH3rlTniZhgfTcbLjVRtRmk9AOZhT2
	rf4x7uGNwdPiuHnjAeR0MJnhZu9y/CRRURbwad4GU4ou1H51JTCI9Ut+WklWWnDuYIHgop955UE
	KLshTqNFLJzhSYu/R/xNKHdVlk53TFSByolPx3s8IQDg5PfhV8Lfnh4+A9ENOfJe9Ao+znKypbj
	1dl8I4tYej1R2WCdy4ye4d5p0GkXyN9SDfs0UsnkSDFdQ+mZU6gOie9tGERXR2n0wKdZfns5+5h
	sdZBmasKmnpgEKwpKzeXJWr9i6u1mSX+8lWUxf0GRuN+RA
X-Received: by 2002:a17:907:926:b0:c54:e214:d303 with SMTP id
 a640c23a62f3a-c54e214d470mr273494166b.31.1796636657770; Mon, 07 Dec 2026
 01:44:17 -0800 (PST)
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
 <CA+=Fv5RN-LnnAbR74dHLc+htqiM37RnhV6Qsfp8cZW08Cb4YsQ@mail.gmail.com> <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
In-Reply-To: <1bc856e1-2970-4ed9-ac15-bc87fbf33214@app.fastmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 10:44:05 +0100
X-Gm-Features: Aa3M54rBWqGu8SHir7yTTxWZvauPbmKsBo6eC9ey4cU2Yef1o83a9woKyHX91Xg
Message-ID: <CA+=Fv5RYvo-QYc5i=nhyiJ3j_6Hpa8SiyE7pz6AcZ4rzyOWcOQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Thorsten Blum <blum@kernel.org>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	linux-alpha@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert, Arnd, Thorsten,

On Mon, Dec 7, 2026 at 10:36=E2=80=AFAM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Magnus,
>
> On Mon, Dec 7, 2026, at 00:27, Magnus Lindholm wrote:
> > I found two things to fix:
> >
> > - SERIAL_8250_DETECT_IRQ depends on SERIAL_8250_LEGACY, but the new
> >   symbol is SERIAL_8250_ISA. After correcting that, I also built the
> >   full Alpha kernel and modules with IRQ autodetection enabled.
>
> Indeed.
>
> > - I'd make SERIAL_8250_ISA depend on SERIAL_8250 and keep the existing
> >   #ifdef CONFIG_SERIAL_8250 in jailhouse.c. With the posted patch,
> >   built-in jailhouse.o references serial8250_set_isa_configurator()
> >   even when the 8250 driver is modular or disabled.
>
> Indeed. I got SERIAL_8250_ISA=3Dy with SERIAL_8250=3Dn.
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds

From the Alpha side, I like moving the table into the 8250 driver.
My Alpha defconfig has SERIAL_8250_PNP=3Dy, and the compiled table for
ttyS0 through ttyS3 was byte-for-byte unchanged with Arnd's patch.
Thorsten's shared constants would fit in both the common table and
the Alpha Super I/O code. Would that combination work for you both?

Given the possible change from ttyS4 to ttyS1 on x86_64, I'd keep the
current probing default when moving the table. We could then consider
changing that default in a separate patch.

Regards,
Magnus
