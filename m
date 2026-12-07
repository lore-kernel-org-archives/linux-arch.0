Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796679584;
	b=lntV+eCNboqHThqZYiTg+GMNzydRRssOYJdR+rwGM59e6dEtX13QVz/jSB4hfas9T5v7
	 SuipPbCLPoJnAxaGYzuyJh4E9TMga+vD7nwVzFAz6rGy8PE1XdXxspFcnHULqgnk6BYBy
	 gWpBh+d/NXwEeTrNjm7jH37eV5NkNp1qO3NFuMdfysdfBx0paKjPbrEsgVpAgH5xcMd8q
	 bqa/OKTl/IPQkT2LbYWp9Ah4K0HdteWYMaojEHuWSYxLCmm/26G/SWOVBHJfukfVefwgG
	 bE5Sst/8ouiXtqUwgStv1Vt4qIXbRXKT4ZdC4+zujDxjLaug+0r269B3AXW71T1hFFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
	b=MCXlF/nRK7dzrAiz8jI/Nz8y9Q9d5xmJUQ7asoHZlMtYEYsou+RnRP4/YMPi2sYfrE28
	 SdxVpvg6SiURQk+xmM9uJZ1S86C5YHD26pL9wJHfHmHw0Bm4CjxV1pWq+DWR6lH1W76t0
	 HUbzxPKEHjPjRoltGlwyjEWCJuXjFyR7q+8mX0o5tnwov4dieE644PSFdxXspOvZeOnlK
	 +J15v14h62vywVAOexbrJT2lh8gTtXK/iNnjFtDyL2BSxqxEfQpNVMnfQDxOwpo1WU378
	 MGmatIF7DaomwJoUhOUP1Kf7Va42DhkJpAT5IlwArYCCtR2S7d3Sq9mnlZaAhYfo1kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47141606A31C
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 21:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47141606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso4668577a12.2
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 13:39:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679582; cv=none;
        d=google.com; s=arc-20260327;
        b=W4i8ukLEOEX8mLmmMALunrAL1EyC0AriMDQV1X+qZyYIucecjvvtrcwAHrmsylF1zA
         VY3F2M1wiidEP9ItAMCtNC3LlO9aX9TqaGa6cKi2xEQXt16lN++AZV6D7x6dXNxznbSZ
         ME2lYsrc0lOFrvi++LM7SrtfOlnzE3jq0hDeKgjLaZjhWyQZGXiyTzWlACXacGtxvob8
         kICOo2NsqG4Vb/rpYX/X4s1CTFybW2/pGj9s4lyPoJLH1g6VJ/XdWHs0jZLfZTsCXTOo
         0M4fdz66varwUSqziqPlg/VBtM+TYQgB0phelo7aKVBmLvROARjBGLHzukBYkGKsxT09
         jRQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        fh=xBW98k6FEQ9eSSfIGyIL17NIw++PcgS9KFQGKklQUok=;
        b=pG6BZG3iTs+c97es/5pkjKERgcmkI0318nijO6NQ6xhG7iOuXncafPfgX0BUR62HZ+
         JJHYPbTJZlEZJ61+yidjOHm3hV7Fw6poj1hY0EZf/qKd5Rt+V2QCroPMI6a39TgP0jQi
         WtQPkD0sLn97GLEbWaoncKklu5KEBWamQwulA6khM4TcyvWmS5gsmlmZP/lgnbWH5i16
         vmpxsuSbcEoQeWn4JWest5XKxLwANm1FhCa+lyUeOCXd7jusqi2Ivwb6WJMYn6Pli0Et
         REjHbSHp3b+hWRn9ImITv3M4vVezidfvYjHz+u1fHH0OMCHCAmj1XOi6IyA/7VBhXahV
         u8PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679582; x=1797284382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=xHrPDxLpCAhHcAx4eS5eJci5a5SLu4sl4DOsTlj3293kAOwY45rWojnCoLX/KFl4Py
         ZtMKVRr9UxESGYfpDvHnoh7wBkLdBvbxUYDYiZVuARhxud6oRDYsagTieZSc31OCkGY3
         /yejMIAHstwo+YJCwSlzKTr7uLWrVYR59WsF4MyGL1PChaWwG2DBRmnlO70OXQvq2Skv
         /SI9+OJDXu/cxh5EAGFiq9hRtkQeEgfR6iqSyL6WWe1TzsUd2VF+aB/b1gMz4P1b6vl5
         mNtczZ2gh3pjJzF58+14ln7lath5GXol213li/47trjHGcpsvfXdZXfHvbHMsVCmhtAJ
         fdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679582; x=1797284382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=ykQymgIxpejIlea7nlEHTO6AzX3Oh9N9207mZ0rSio0Q9xGPgsNa6+ktdbf6Q4u0Vu
         qQEt7bc2CB8a4oWuMxU6gYKuHDYcAJU039eISGxBXXBDva6d5kDakp6R40VKpi4WQXTq
         seaQCz6o5P8Y3Lr1YzUgHqcNEazCTuQXU/6INdv9wPbQBmIBP3yub85yWw7f2655VV0M
         4tZ0mMbz79lc3kOV1oAgjvBmw9h5x5PcSDeHLVrOT2/u8YHV8R8boG4rh0ucngLKsXor
         ymCLNp4JnQ0DQxM6PZqCAt6G3dF+J1qm8+TPQfsCa2Xn13m25I5qtTv5iI3N/tnkeT98
         Qn4g==
X-Forwarded-Encrypted: i=1; AL+hErFUdxViylcS2PznWPstsPpubdBpzMvqNccNeDbElAqMJV6R8WHcNQF6lMlH3Upx65Ox6PUgwMSqrasu@vger.kernel.org
X-Gm-Message-State: AB4q+uHqqMTOYo78pXEsjcOq9VvzrOKqJOIc0m/+Wy4HpqKmjPl+m1n7
	39gforfhQDesdE+hqW1Z3MbQdi5gfApJd0dstzTjxw/VkFxvYvUD/5Nyv1HBeK8GW7Q4VFMvkBg
	L5bmOkv+Jw/YcizUJzHj6aUI9qSudomE=
X-Gm-Gg: AZFdTZdSxjOHlApCsdbA49yIgNkSGuTwR3Hmf9N4qtPN0oDcHNpDNNk6wFum3/8H6lk
	DoCDmiDkMZD4mgh9+QJN/vBbalkb5PWwt1sqsEmHlR1wVlTtcg5KJY8dGo7J3xvuwsAEp0BgClh
	iQnmEr9Lxuep5Dw5RCpMcvy2Cv1XsL/DFUr0XX7My1oVW6J8VpZfjlCkd60hPqoY238NBXqa7vs
	DG+9S49Rljhl9w3Lat95dvrUWI9dEcpcblhv/WA9W89P5yolijuW6/H/SeHB0/f191X73x01P/n
	ExxaYddjUp+TgL5vpVLQKMYDIMTDjvOchR74DgzJ5iLSEC8gd4OsXoky09dXN6zIV83nTI0XksY
	hJzqJXmb5IkcllxbhgvwkohF8mqJ2kMdQf37Lcz9fKuBHGMoVmUr6V0SPNghW0NyMVmTyjSTom/
	0XB1fQhEtEXYPItOF6xxfEL4w=
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr7327377a12.38.1796679582415; Mon, 07 Dec 2026
 13:39:42 -0800 (PST)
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
 <axaaB18hgF0mUc7t@kernel.org>
In-Reply-To: <axaaB18hgF0mUc7t@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 22:39:30 +0100
X-Gm-Features: Aa3M54rbLoSU7_hRKNzdBXSJW-mVcKYepnlJ8qvXgoB1nXSAICGTdHZ0z44hM8M
Message-ID: <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd, Geert,

On Mon, Dec 7, 2026 at 12:35=E2=80=AFPM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> > On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > > The legacy UART I/O port addresses are hard-coded in many places,
> > > including architecture code and serial drivers.
> > >
> > > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and st=
art
> > > by using them in Alpha and m68k code.
> > >
> > > No functional change.
> > >
> > > Thorsten Blum (5):
> > >   asm-generic: serial: Define legacy UART I/O port addresses
> > >   alpha/serial: Use shared legacy UART I/O port constants
> > >   alpha: Use shared legacy UART I/O port constants
> > >   m68k/serial: Use shared legacy UART I/O port constants
> > >   m68k: q40: Use shared legacy UART I/O port constants
> >
> > I have looked at this a while ago and I think we should remove the
> > macro entirely.
>
> Hi Arnd, Geert, Magnus,
>
> I haven't caught up on all the details here yet, but removing
> SERIAL_PORT_DFNS should be independent of this series, afaict.
>
> Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
> for now, or keep the series as is and have Arnd's patch remove the
> macro? Any preferences?
>

If Arnd sends a v2 moving SERIAL_PORT_DFNS into the 8250 driver with
the fixes discussed here, I'd suggest dropping both Alpha patches
(2/5 and 3/5) from this series.

Arnd's patch removes the Alpha table that 2/5 updates. The Super I/O
cleanup in 3/5 is still useful, but as posted it needs a change in my
Alpha for-next for <asm/serial.h> to expose the new constants.

Leaving those two out lets the rest go through the serial tree
independently of Alpha. Once 1/5 is upstream, I can pick up the
Super I/O cleanup through the Alpha tree.

Regards,
Magnus


> Thanks,
> Thorsten
