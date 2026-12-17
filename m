Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797514814;
	b=ftKs9ApHe7QoVhkXgGeP+npdTGlEF1ZumGvAQAAhXzjQIopqYRaXNczVzetm6ahUOwju
	 1QwiiHrxBqpjB+b0Ftm8UDqasjy7jSeBTYw67y+u1MmWdfTa42A6nMhSNdXS42rthEbxZ
	 r5YOogOZmt8nlAuUIE4Ofq3ayiATVRm/01EZtB78K9CdXzKwNkSgkbbXI6/1NbRCP3TyO
	 jJX/WxllUh8W/UkFFT3Z6NkDWpImO9ILJF/bkHOhQZQlLQWFxUeficVE3ahNVjfRjlgvL
	 dwp4KOjBRAMznhA7j6gANFqlEX3mVnLuOu6WqmD+rhFrDxfVg1ReXKh87Rf/sKxpoow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
	b=JL/sP44elP28aXl5zIaoDbF0D8RCUmEp3PiuJiFv+eSx4OB0t5L5HEHxRWpsE2J0OEw2
	 6g7tiXomQtDromIwPjGUvhwAPUvMMDHgdP2ez0ZYcwlcjy0O9Wk720pkH6vIF6sNhAky3
	 adps8X6boH6TAtJKIICf9H5c1vJs8ucSEcUA8Clu4L4dCIyUF+OKHn2RdbofZuJUfbzuu
	 X+Z2DDhZsDnlFhcygmmX6Vw8zhRAQYGWzNG1f9CLPBd62R04ZtSh7H2b3YEWNdSGZ3P3p
	 iR5Bx/fLZueoN45lK0ecMVgM6zLjrHjanBZB8yYCV3NDlwoq38IkESzuh0I371Tq/CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K;
	arc=fail smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682E3606A32C
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682E3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PzDw0G0K
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so313961cf.0
        for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=bbWPjRj+dNAfs6/Fm2SFYmcJ1VfqEJJdcPAIJtjMOhKvr80MdYaCWPzhooAyogTtm9
         61sm2NgoAETVqeXs9gsV6AkeJf/xSKlL8nicyN4gffB2Ll/WJ/mW2CllXD3cVPybU6aF
         rqPPSgmm+p6l0MS7drW5gmE7K69M1I0Onog0ir4ajeezTDFmP0ZHa8WrOWki6lLNkpsr
         tSZnTRuJjPLbErDk1X5myOY7tkk8N1Nb98d3X84FVtfj93G65sEVnz/smvKAFU6/1DBa
         FljTIJfFDRDte6e5TbP7BzI1IcgcyQWPHYU3egwBZ1PVJDiLxJ1WKmiqQYJGxUGQSxJe
         0lFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=usHfsrWUVs0zXZ1rMluovu52/x8uwgedJgtUhjRytTg=;
        b=AhyREYnr6zt2yKSsR9vjYw4tm21HRi6P9AATbe/wuMqMsCRt7Se9SnGuW7t6i9FY2V
         OF59bIUCOpWsi/D0XFKcZiDg2yvSEggEXtDmF8eXG3l0q9/O1P3LY4yiRvTR1tqTMoh+
         vk4Oojl3URsBLEmhySUhk1/YowmAUKYywc6MFGbpxbZuIRem3biYGjPOVFZRaWJX/aJD
         gsNNXXuR3PvDX5H9ussjlRgc19jgt22GJcaUsIQI/7lAdsPijy8YaJercxIyl85AbxOb
         fYwtt1XBVoJkM/hWOoeOXJJA8H2XSxpmP3Oozc1manVWQoKzfrCwhqcJgvDQjaKN2v6I
         WT4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=PzDw0G0KUYS2ZoqUaSFBpIOgtuc03dO79PYcs/nLtvIGuRwvL0Ov3hLUcJVLarxve6
         mbX1icl+OPuqt3OjfRxj2d/Z8hEYuaCtPZ+O98Xaq7cdEC72wsEcca8grDyz028/LLpg
         3K5Uz67WW6Nuk4eT+2oE+L7QBboHecSWvP/iDCFAQnHNRPjPYrhhU19dfFHXZR/osaNL
         tSUp9gF22M/u2dguZoNPmfiL7WpBrYo+VQVxI7vWcBZHc+Uaa1K1CrRa5JDMncTJsgIc
         up5UaZqvXEFCtUfuxa6pMFyUXH9urjxGZsnvCWudL0/U+2yR7uNJbS5yYzblLXSg045V
         sGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=0D3dEeabYE12Q95YZ6TJ9wsiQVtiAWzMT31R/11GDaj/b230mp4+EjrUGXVGsa3zg1
         HmwBDBiBgOyoMpEPHicH/I7dCQVmp4kaGcJmYasCnCzNmZCVOh7JU4745J4thphuTePV
         NJg89mDGVKTf/5FP78N1lghGzpX7BjKnnafEf1tVGzlNxQ45FiqSVAkzIzKVxAaPWSEI
         mNj/pg1sh5deSgjY8wq7w65z4pRaLCDfojHSB7gbpXHUFSh4jmWVYAKBAcOhAFnVP4lf
         t0qGZgPgw/K5G6AbzM5LiHjLlyQ7h2IulEL3qcX6216pqclar9cbYXm/x3RaPdfBh/Ga
         VSDw==
X-Forwarded-Encrypted: i=1; AL+hErE7NJj1/EejuFNB8b88qLp4al7evXOIX/CpRwKXeNValJhtcDzGfPlpYzJXsaPcobbMsupV8Wy6qfVA@vger.kernel.org
X-Gm-Message-State: AB4q+uFxmw9SGtf3GqvFi+gdz3rjxWTMpqB7UUKXPQiLm9Qbfr7q0zXY
	HxAhGwAT1p8ZDyIrmaVs+imeQ+9SRDYuJWs6qa0UvY8ViJ3W2XsMHM2JpQM62xhiUP7QKJQ5lmt
	YJ+zTj6DMmVnUJQjiZA04n/xScATqksIxMLPevaAv
X-Gm-Gg: AZFdTZf4vBw6cA+1vnYfFLk+Pa5Fn3Y772tKfMacnsQxDG7UsGyL3jFCh/BDI5D6ztv
	bd/fw892qgw0dQzhY+NA1vi5RON//JJCcxbpqeL93icR7lzL6oMNgSl3bv4TJqRJV+gc9axhMgj
	80u3lwr1fJk7ye3NEEKTPNf3kXmW9tAYQ7AfqwD1X9fVxWQunlcaBD8tdy1MwytmlkUp6jzFiqH
	Jd44fntQF+nR8gliuF5yYtcNZSV32RLQNyYto0bfo19XJxAKbLjId/Q6LPz6X51EkYPpgX5kHIC
	pmxkI7FzvmYChn4O8D+/adTSZY411kT2mO4/yNBrz2K3nlHNqMt9ZgW8mXEZJmzuZw5XeeXVLCg
	pEC1Sp04DUzLMexooV0H0M6crX6e+MdkRReqJPcJgO2/LhX3BsKM0/SDXUg==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette
