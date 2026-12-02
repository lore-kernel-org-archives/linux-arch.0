Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=frjgObobZ+4P8PHeY9TEwNOcCMLDytTx1IrL4WIe9Zaed/BjOhI4iTa/V1JcNMwmbcA5
	 4VHwCqjhv3/psSfMWvZNuv9gxSI3Tit7hm4Au6OAD2qYB2nTU5AH+rr+gD4US7wQhWqXA
	 FvzVQDTxsOdSRW8tpNpN81cDa4P2MzdVLL/xbJB/ExxAiFL9Hq+aqExMzhVK/wiP2a3bi
	 SnWTEqCcluGPLUp8TGFT1Si2dE9BWShMhLOhvt+MQ8jte1N5CBm3WBNxtqupc3XcEcHxX
	 0KN+6Fb/Fnpb74kUKzcc2s1PqaDcrjXhaL7dghxw3+1JkkclVgKuGy9Xbl27BnFGmtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=0FggUK8au1TwZyR4xWMSCnojtWtmd2IcRG6I24DX8poQrbIBYpZM7+D9C0E6l9QiAlCT
	 +PvbP3BaKqMVlscU3RLNCm+IbQXzTgZBtqfM8g2/WkhpWiXjIzlT2uq3ffvImbWdGGiBD
	 yxJqmSi/oD+YJ1T+hgGKbShWKU0Hz9StaRBDAqi+2ENqSD78+BSUVZsXM1H3cUDY+QaVA
	 tLzo42i8p6XST588n0cFUHa75alIL6imBxB+Z5rAW93nOWWrjK6HvxeI7feO78QYS3dI5
	 PigZdG1Yijkc1mWMGWNe0/m5cR/pBpgybYPt7So9bEdKdXDPfzarCehQHNtG1BVKNGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B700A606A330
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B700A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2266012266b.3
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=i31a70oHbASBoBn4fSa9GMlbzj6cPDwupU7BC0OND5ct5Z1D1fO1aPxukKs1J+YsTd
         TfIZo22t3Y6T5UhF/Xq5F8V0dfKQA3QreNWFhvKHCO9zIw6LS5W099gRFT2dRlu7IFaG
         EDtRiAyGwYfAxzBHLsWmaXThonLiIJ/c473y/cUIGKdeDUjbniXfFmflO/mY7xv26RjD
         ZjJwKigaD97J3k7Fdl5iXY0U5PnvhERpKDz4QjUDpT60yPqaQFP3RYuAz+zNCJU0HRev
         eomu7AKr3R1IM6WH5O9bIL7hQ6K1mceA4qbKLDkCTYGhrHFFAaclb7bj3fEpULHvMVYY
         I4XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=muh20UPfkYOQMeeACN1YaGgnyfE5u1YH/Fy025MaE6Q=;
        b=UnHibmrJ/Z/l1+/2cYBCgum0LPyhxb6coxyFSRvMUn911ZzaHjwk3+F0Su3Y3Om2GC
         ZYDk95OwTG/tK4n9qr+QERgYTorMkZRFnE3wG5Ol2rbOGhk1CNV/d+eFnJKjO9V4R9zS
         eQRNFdPIfm5Vry/sqdbbFxYmfEnhXF04AFGCao6uCT9+SU5RWMSmLUTpichtZglt+L7+
         kru/FCsfwsv2TzHKdJUmt4Qz7sZbEQCx6/BgWyFe4vbzQzUlUvg2wFDRF1OKGUbfwj8i
         oMczSg7/r+5gncph4brs76AV4Clvd+vWV99PKMqV0eEbTIEozKQkz1x/JPShghnW3MZh
         zknQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=Nyair9y0x9poYgWhNuoLAhykQIsj2z34kSgUGEMgGjKMscEOIOFvtaULAvKKw1Uuon
         LGXCZJH//e0GuNpJz0bFcc4dqfY6z0zVBlzuONQ20jax0giG6vmIPCIFlE2jHtyFpKYm
         U0SK8Mbp7tu3wQh+vmIxEq1QWlANCbjAM9t6nwDPn3x2kHXWiit7e/gl72ceoBGLSYZE
         W71+Zgfd9OJ6XEN4P9mizkIgSyV6L/O+un/ZBe+T/PkTVJ44iZl5kxakbE4K+s6/oCPl
         EulX0MIub8NrXuXQ25EvQNsah+b597onLMldeV+DXxWGFjhZvKSPfKMD3NXK9Gg3hKRt
         V9Ow==
X-Forwarded-Encrypted: i=1; AL+hErE8DP3VIwU5vRzkMc9NHHaQ2gp6JuPv0RckJE5KbRiFeBnjvLP9k3fgNVDhDNUeJFoIi3TlaifIPz80@vger.kernel.org
X-Gm-Message-State: APuU4Z/SPYaT1e88JB8jPP/US/tGnC6fQf5DZd7bJEA+X81gQHo7bqt9
	JGXo6BJM9ecQC6ZFfCxnlfN9DttnU1SV56SADPWO/EHpkSpYC3y0MMAnTgHqajnOmeUY1v/4r9o
	gpTEAEhRIgd7iD6LSS4XeAWhpKe+zLCld6FeCjBIX
X-Gm-Gg: AZFdTZdq72Ky6vEPWZQtfTd0rgfaCHtzQnWNB8UtTiJIIp2LpuQl9hmvXiAeTIoPvVP
	62ESAeDDjVkMkct8KOKYc+ZGenqPaCXXxcyz7nmXKUUd8wmiMPdZd7T/8sudA8hvMPghPpFyGfA
	SaRHLOZ84hXuRi1KVvOg9z35LgIN8EXpkgaeqQGMB0TA48uYoj7bBxx0rFE0ASBYd7unw1Ogw5x
	eg919VuVaQeP7TMHY5LC7k4//rNRMJ8Vuoedp0SkaP/CB62WO6BTy5K4GMecmMP9aTvDOiykJE8
	ZGaWhNoXy2WxwLspJtOOfkThVc5p3d9FdX6JZ+TY0g+XR0/y1d6K6eGzPnDnwVAkzRfHxx1dVFp
	QbxQXd6p2hsn+BJAu/M72N7Kk35Scj0KVt0HlhgiQD+MDr6ItOIYmDKqMTw0otMQPSKZLbv2B0y
	LPiTnQZ72L/FVsnhA7LGuwihOa6/KuRRekQoO+6rF0HM7+ZJI1VfmBzstnKNqUywa3aDYRYL2U1
	pMAnsmF
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
