Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487205;
	b=xlEUljqXA7Nmh3BiE+Jey2aXIQiu/oY+dpAu5qJ/D/oxn6e1vOOPq6K3cWHBgcZRXKqG
	 CLYWUBiaGmSS4qBFgL08bBcLuXrM2dnl2m5A+PoMkUiKSj9auWw5ZafVQBohy9rUZHzzd
	 i5nCGFJLQ6SpFXdAHBR+1Cip0EzRq++UJG9B/hY0kfkPX7YjdobEfINbqYIV9uSkm8Dvf
	 DX3w25nDjjYx/q8yCZUdJeptBVbWy3ggZPuHzASkfNSQuCmg7TKjNl9bgnnZhCkIe2x2g
	 kW/NwCryuBW8TVycqY7rlxFeSF01kXabDbE5Gj1r4HMpqrCiL/BvmzuVPK2go4VcjtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=5WF2nXki1Ovbg+qcL1iDJTl05RuK0h5z+3Eh1RCD69FjxSOrQCsCeNeofc9y2t7VzMJB
	 44IUICx/ZZaWf5GOJmd5GPwrS4fXn/lnw6E+W0fTsBZISeliOzw0LMWFgMmyIOeRDaX+V
	 102eatEd1HsAXYstbyFt7IowUhh7FkdQSsBvGI7PQCv1Tkz7QGorNZfH9ArNArVFr+c1v
	 uoTilQ9eYg/1fFwFr3hfSCKASdUTKphxgNciRgx1VwTO9ig3afI0JxR7kOvJQED4Bi5Ew
	 RSQuxDQ1JdWyG4dNHNltBphiMchnyqmkIzVTW1SuNso2Oc0fKJ08R4gJWJ0nhfzWJPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DDC606A324
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DDC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560369c1dbbso180361cf.1
        for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=Epq/U4rKcziiw9IOdq5dwjOXXZzgGaVbLh/yZOSQSpFa4iUkSCGclvEmLDmyizYypU
         yFpkJQ+pUgQW+SBDLNVaNgvjfuUXus5JRm3IM5YUMIVafmxtcGRiKA/fk/wEqYIJkd4u
         B+QKZZ+2zMGfwVIWRMfhkhY2Z7ji1UspqvJqDOKF6EOqq5HltJav52QTh09GWXuJMXcR
         adRVvPD5OxyLm5DyYvVsag0lH2dK1EbePrEgtgqwqPxJrk2lKWdSIFIrSZpLH9qiotYE
         gYX6YB7bRz+xs28RlCRoPEIfliSgXEhMHERacWqeB4HDRT6AQoJk8SSQu6vqLNF/CrRF
         s5DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=EI09KV6u5OESvqVtUHGuKR7vv3TCXytjYCyYVC+3a4s=;
        b=Q0O27i0ZEVcQ1r8qOVVlBJ+iKQErzWhlIDwv8Z9INWZnhnmLq20BDAU4JyzHK+i6bJ
         xj5MZuRws9bc0x2XHqGnj/i9Sm3TD6JUK0zdx/3QlzfhNOWS7bY+6vqPVFgpp4zWVHUi
         AAr+oHxRJHs5LKZVgifVBp9FXoFanvM1tlJYUZBsRWqGfZl+B2qj+XHUv9wXIcRg4Npi
         mM6iWjqQMJaijFsF9lxnPvLDc0OyGVdeRfPqcWyMjWIjWkYWOvTEXQZzXhxgVDPWqqOr
         9ZNd55IHOOQOYTtlZHLY+KfMQwoj1n0Mt67KpPrbUFmn9Bx0ZXzHenxXdKQSSKWVidiU
         RKow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=n+jPJRJb5qw+IFVyyNJwGypjHAeGLIECx/fW1mDG+hw3KWA0EPO4YKb2GO8bzFCysJ
         9ejFmQY5E8MIzX0Wh28nUB+lHozPY9hJPsilWjNOqZmI0HgZ7b4rKNMcEG5S294jus71
         /rVBMRkHXf2/tvkZH8iytS3pf+gIxrLfshBLcWkXxcRIBbqns88Snhi6/7mHYwDAR3Cl
         EotqGkkAZq8MAtU7DGnYD/MXr6kotPDjdmMelYAGXXEVYS57NyCsZu3Apj/3zx/KxgCu
         XX/s8VxXTm1MTPayM4SWh/FeZa7kJGzZ5P+yC0FkGtlFh8erV5LNQRY+jenq3ZOzuxeL
         wTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=k2A31bS4m7gnC2zuZ4nRe2YsQLtfwv9vFCmSmH2i2l6RVU7XdPfFWD28bavHDsEk1j
         6DW7ePqgTg+SXQxQAheVLqqSWT7duKbwmHi2gQlDFEQkZ0U8wzg7UivIoJ4qS01/AxWX
         lDsJ7Et2B35SlsHmuwTm4xyo661VWv5Ih+vNLVZYqArAEHb+Bzi4mpMYWZw2X1LFr1T3
         ZJuykT6xdo6yT+4Xo9hSxk/ComnA4JKI+Z5lUHKodj92N3I+Q+zm3puacDWbitTizYsQ
         /Q6yB8YBDTBK1V+lmsNNyGFTVDRzGqa7b9xHC4RQz17WCGXyNLewqlfSNeksnjFVHkFl
         qMRg==
X-Forwarded-Encrypted: i=1; AL+hErFXz4TRGuzJutedxzQB9mFJW+B2FTTQfkXGNxa3C2ntCLKyJSUGRmy8eRq1MzxQ7Mg3Esv9TBTh7UV1@vger.kernel.org
X-Gm-Message-State: AB4q+uF42UcrCh3RmC2qhL/mhg89Ehz8M+XbfX4q3gHABazLk/h424J7
	XDsSTPI3HUsRzIYd8weptwJOLgHk/FM+GGK5Xno3tle0Cn/gd9B4uSWsr2jYssXbPUr62scd4mF
	wT07d0ACekx6hWv1Gsj8uBFaF4TLSzomIi5Y8foMYfaIyW8a9Zj7uvzLr
X-Gm-Gg: AZFdTZdgaJ3Jur9uEdRqb2fQJ/ZQ7fHpbHk6GjwnFI4mz2jpfRQZgewUwqfYCVV8r+F
	K6v6vq8AnABMI1GP2togi/Zg0nFTGBvXJfSFkgBywx4y6/aC6A2oSKKKXhzRaS3I4Lp9CVYYR55
	UP/X1gE0XHBeF3h+ufQYfIazSxHJyxU2JRsCq7Gsu0/CgHWErQQBsjyY/WSq580HgchEI7YxA1f
	tlcHcW1cAPUAHBF39PABpErEj0C2VelaLTbHqVVc7jG64IZsHbrYLZ1FLu+xkaGdGdnfdx589wg
	L81JSbyJFQM3L0Q52OdXztALcVSCRCn/X0r5LOrF2HhxABtUWB/Sv793aa4VjOuZaw+bxvvOoNM
	DhQ2pntIA8AUlL+lXIja5IIsWQCphHhURqd1fM2sNENH2DcQk4N9JdPTDVw==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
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
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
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

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
