Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=W0N5AwHFWrWXgQIiQ0qeEtgHg8pZwdkvpP7gh8dcTO7hzEw3LQq64zbXZjTXBrMmrTmg
	 MTAk+etgyaOtM5LiLgw19zUVxVGjRPt9bcg5AnHO1Aj9Cw+bQ9NiNcWrFOIr9qjk/sj7w
	 AqcOetkqz+RlFJyuleJ2jlg13Q+Ois6rFWqel1BIDjGTg20QwqmVbGIo1UDoourMWT71y
	 g7YDY0RE8aL88/+SBC26PRKONmTaxlDpjTz3RFXZIIn/W8uIEk8Tt59+BUD0BYKDxy7bd
	 z1O6Xk8wNIHSd0vX4geWG4UguxVo3yy3H5Xggms0NUHbrBZkk3qPHdsaGvY5EPgjiUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=2V9hqSG0n2i27EEz4Zg1pKIUcZ8VA9ko5S5uU4EBVdIjwndxUA5jDIvssoluPEMyNCjY
	 qSVVIs2SWaEpzN/ZZemZN1VGKGZf2/imDzvRBJIrQpAWpxI0xaZB8B87IZWxr7spfksuz
	 wln3avXY63DQfZKOyH7b+SRCK5T+dak5lmTouSzeta9cCZhzV3M5giXueQcTNNNJ/xVi6
	 rFo0kWiRiirESyRy9o8mWGSdxyi4n39y4AqV9Exdmn/vDo8cT7EikTbKUxefqoPl8Fghq
	 VrmHDAd+h3VUJFeL31cumBWALZ6lY3RuOC4ha5bgC0YXdebggmyHqANGSX9Fy37Y8Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80363606A339
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80363606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283467366b.0
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=XVSsDu3U9CJthq5T0f01khhrXMvp8czuPh2N0ET45SLZQvTnO/gc+9lu+f7aU55ZtW
         k2LHb+LGe2cU6G5u0NWKvOxtpS48xehdPN7WMR8r3FY9CgKbdrKz54o7t7zehzG+LJVX
         TElfFTIpp0NJ1AVQv1it2oL2UqoYqMlfp+NGCoaQqVBMP4neg031rm+CvNHgEYsm6xVf
         d4C/8S30/4SJpYw5L9i+OqJJyeuN8lkjLyH9bs537JVvEfmzwlHKFjK7aV1BclLG4ATt
         qrpSEcyQzz00HCSTPxQpU3axr2DoCnkEARl5qWeIprlIisSlqF6dU0VqWADmdk+Zm5RW
         6Cxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=ZjBZ+zi/Zkj8z9r+OXyvMkXtkJXcIcq6o0HGrK3MsMc=;
        b=PPexdgXfjeFeacw29vCCJJUoi/upL1zh/KaFEb644FujbmFBXKEOK+mq+qAbKQ1glQ
         2E2RO9hq8LktLFneY9UIyMLK2Pa2CN3sCHrYYVTj7mEGm5ADc8HS01v2/cYK6nv235hW
         Zlt+mpeEhxv3LZ80hatozm2BEZUXNs2DUDH3Bx2rEIEcDX0Vm1/w8xPJowKRMBqY4t+7
         Vib5h9oIXAWqcbzn5lGoPO0mPeF8QgAFpT/Hei40Xfeo24eVl2xtenqaEb0ShOP+Q5M3
         hKSx6+0+YwTgciFwi/BKBt4k2LYGbJY6yi9w+rdXciqzjCIs3tuBLJXeilAlBhqRX4b5
         qwjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=nIbop5F4JNUwpJiZTBIhniJiL2zvKJgl+AaiRGOya8fGKu6SLlNO3Z660uqPbitRKj
         uFUazzPRHqPxxcGzK7KQV/98cdqc8mcGaUodTP9ubi3a3b8HnOPxuQXGchVsqfOXREmu
         IYwZhnxy+LaFB4kpcLEylIRGZuMFm+Qtpd6lFUaIShjCwRPM+3IGd1pz6HrLBxTQ8MlU
         Aj/v0izZYdOZWLvtCY+UL2SYpUSRh7EitHVmLOU2xbZbv0iyw6J3ROLe3XNAtQ+irkws
         gSvextx5H6DGNp4F2fjEytXp+dwWVKDJaqgP05hQHTesRqVkSTlpvHIjFqoW2sad2I0r
         YWdg==
X-Forwarded-Encrypted: i=1; AL+hErH3pG6E5jYfvsSz/aWZU/UpTVOcaS2uuiDgJxLin0R3CCDQiC2SSsmPEoCqWFo5CLZe9V4MIUjI6qcr@vger.kernel.org
X-Gm-Message-State: APuU4Z/MpNPhYgxlkQ0B4oVRktigzOI3vqlSxcWhF/y1wFh0d+7FFyZw
	IVQPsFzLlw+qC65OTFQTlSZ/R/PwyMjhsPNAUuZS9krA8xAhMD/yvXcIJa8IVN6NFZCxM9xTCxN
	dE1Cp2w+2GiQhvtpbtp185K3kX87XsGz9F5zXBNPg
X-Gm-Gg: AZFdTZeD6xS78tB34cF8NNfPVyOVJwOgPjWnaf6KzAPTLEMRgNwS+no4io6XpopBxqR
	2Mw3R0YLA1EK6jO/26q2le7bNQpXIlBtDmoVSaUXDXwIlKDBg+rLzdnTBLAp5KpXnsl4K/gk2RU
	+svSfRuFQ54oDqnA2rt6X7cLao+x9WSbeGqCfLPve8BJwDsNiwbXkfMKwhRECNmVq0xe6yqCILW
	kaGSQ1Im4+ET0zuitSO5sMCvgzRra2cLlpu+4IX+LjBTKSwVmnYXrqtKnHuomPsKwxHY/Qw3OQ6
	e6ZpW16rbWZwzWXiPF7vqrV+ptVoQUqiBWVB0JIEHs4zqjUN7/pQn+mN8z2OyefZmK8W1OZR22N
	RM/yxtoUxLA5QtIVnDE4zqbqoCGxIyD7x/2XIHIcyDyfdVj6noMqnO3EDhbP+m1ECAIphXG0v15
	tPNIF8mHbTuwYfmNQUWttwmh0CyNdFiELx6MdY5JCGSbqg6/LHUWf8fYBBu9El+SgwfRUP9bDkF
	Emwi2tP
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
