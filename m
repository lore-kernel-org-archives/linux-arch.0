Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669250;
	b=HmCHBlqIK7D21iADAqlC8PpI3G7V96XNDKGT3IHn+Td+bWFYGyC+09OSUpUbrML83kfw
	 0opEcGHjSVIcrelswQAfB7eGeQ/fMWXq2MnYVsRmx4NCgv36JVYmhmOKidMwOJWR1RQhH
	 A11U0Cuxollvk5llaXL+ZfzCwM5LFb8jWmVT4MahGw0mKOVRsFe78TRzTKkgLXPj0HS6t
	 LSwoWtseiOg622BUYL5dQLB2fCHtlUiDIN/FytDe9AsxDVyduMYmfpeHfa85rPHSYjW2y
	 fIqM51WQ+mFvbyB0HBNSFiJdgaUq78rcjMEyQHpJaEuXdBmfqPh8qwCjTTF5Zl3Ne8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669250;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	b=ZLpJaKNSYjCQR1nkWe/C4QHTMLdjVa7i6g0kQ7wzFTHKbxUmkHq1fMfZnLEBTt76tdUp
	 uUPhnwVmALUiE/j7tq3REbdKyktwYJrC8C/S+RLXbrNnrHt75mUk4mKorrZHEWc1K5zie
	 WvXe5Q38JMSBnM/mHum1rzc/hIEoFgnemB/o13JboNa9qJ+IZNutbJo2UaCcrsrkAUV5y
	 yHIpo9KRsKljdb325Cd3ytF7cNndzOGmoNWv2ugi1A8jir92yiciAW5weujNUhdWG8w4o
	 NaioNnR2rkfiJXRK426lYGFQAdCnt4Ka9PLhaLekVIkzFB6mh5/KzN5uMyos4etrFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8BB606A335
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD0D1F00A17
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d556c05dso1856526d6.0
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0kuq/ulGamC3Vxy+5Lpg8MSiAQTg5sg5j1Wlut7vVfg4R2hK61Dw6u1KtejbAmsCxiIC6kGhwyOCa@vger.kernel.org
X-Gm-Message-State: AB4q+uHwaaqdyMBdo+cMjDNYgdQZTNAYTaX+zVMu3j3LA4YNg5hJE5BC
	AMGmezLHxvjoItwtBiuivVzk/BedTRCA2F/zYusqwMOhizcSf9Au6c5qs5i4Cq2e34m15WnVnoX
	pFkmrW3o36M4O/P2KCoAIBubm2NuMF4o=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> > Hi Masami,
> >
> > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > <mhiramat@kernel.org> wrote:
> [...]
> > > On the other hand, if notrace is removed from inline macro without st=
atic
> > > verification, an un-inlined "inline" helper called from notrace or
> > > ftrace pre-recursion paths has no such safeguard. That is why I belie=
ve
> > > we need compile-time validation (similar to noinstr checks) before
> > > changing inline globally.
> >
> > However, it appears that we are using "inline" as "notrace", which
> > seems wrong. IIUC, recursion avoidance is the requirement for the
> > tracing subsystem, but "inline means notrace" applies to the whole
> > kernel.
> >
> > Shall we review all the "inline" uses in the tracing subsystem, and
> > add "notrace" to functions that cannot be traced. Then, we can
> > remove notrace from "inline". Would this work? AFAICT, we may
> > or may not need a static analysis tool for this.
>
> Yes, I think that approach should work. In any case, I believe it would
> be better to introduce a post-build tool that performs static analysis.
> Steve, what do you think?

Thanks Masami!

To ensure we are on the same page, the next step would be:

1. Thoroughly review all instances of "inline" in the tracing subsystem.
   Add necessary "notrace" to functions that should not be traced.
2. Move notrace from "inline" to "__always_inline". This is just like the
   set does now.

Did I missing anything?

Steven,

Does this plan look good to you?

Thanks,
Song
