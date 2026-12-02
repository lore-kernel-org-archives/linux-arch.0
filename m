Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229679;
	b=N2ysLO5c7Pwyf4ym1kTWXMRkCesn2Icq+bPJ2WcLBzgIrCTJq7aW2YPS4T51UUHN/Yu3
	 TSMuj4iUjalA3vZVq/HX4lYU34HpuToLeX+5TZ4ROYdICQ3i5SOnXDBR3XJZPOzanRZEP
	 nJJtYz/FrROIhaFCsTU9IFXWV6GEhq6Kto084Vg6KUpP0C8RXnkLdqIjouQkfMrmZoNBw
	 gO68PuxCp75aEEa3IOlFMbILpYDTsdrY4PZqzgQ5RwDhwhiz75cHptRnz+xLf1+f/73mz
	 HUThCORKCstdRTOWFzo9/Fc0082ID5Xmk7W0ZX7ZAurklZIkx3+KtAGG6fVMxyI4jBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=HnuVIukGeWOA2bSHSbvSeC6avZDhGYkuJdixx0hWS/9tO0dHUsU8ZlzdiP6uNMfoxINS
	 yi6z/cEv+9zvwqZLSeYnCLMnC6ofGf+Rak29PLGafuyGrvlG6QmSDKwla0vIfnqsqBd9K
	 Y87TbS0JTkSc+UnVXLkm/ecnknIC9yZRpnFaImUWBjUIGaAHiFmFEMxqreHH/yWDgeEmc
	 cRDzIz6cPB7ftBQXWts+Ck3vnIlVvAoYmMvX82GT/P6wJP4z7f9cHAqR2PhxSeAgu6OAB
	 Us6gYFoLyiVtk6548fHEe4k/aW0Julr7m888asmodaJ2wTcbV6rK2sgGfvtrKnBimzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C310606A32F
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C310606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2265529566b.3
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=PPOO+IXNZbBtnKzlKvW8KYCZ6LBIMnBeHP7x6qEPWH6hKJuDTqldO2106u0B14gDGR
         egpCRcKOlxvXRgNg1iN0uzmsv4jmc2w8TiZR3Sio/y/AxJ+4p7+yFFy8pcK10Qh7gOoj
         mQ8UYYjdcuYAC3wqQEJ+OZD1SGaXpCna4clIxaPMmbgob0quil6SVAwiMfV5GS4G6BtS
         zJFHQ4SFhkyRgNT++gWLVgdu6CiKPBoOjRMNL7b4pInK2X1IM4y9b/sS0DBe8Dt14KPC
         0SG3SSh7/JnB9GaL399+d+cD6+PKJ+ruWR71+4qUN9Veis72Us7lDgiazvxO7BHydfx/
         EP3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=H+I1SPnjlJaYqA/TfcNOh4W+IW9HOEheUVQVOsMvJQk=;
        b=BZ+7Mc1IUKm0UhJLR/+6q6ciUgONLX0kbPVC9F0WNec1hYfK3i+c1ExZGqR4e57HWH
         YLZU/pRM27ITz1ZHv2vkLHJ8fUTVLJYgBMLScVipmyZIeSRRVL6xrfzItNiOn/2YlyNj
         HazpwfHvrqeBsPs726JxPWMht2U2hL1xgL4fqrtx8UMZdY3R8IWWvjj/OVOQmblHdG8V
         ZJ08jwxyJmHWDeLqDdx+siajFHbu4vc/SePdGX2gNL9YBWcjowLKKVK82t+jAVLbGMOt
         Whc15StRRYAAUvboGsKkoUbPsBpc2/Y6fjgqCETEGA70QUO/joBn2klbnSfmvC6ClZTR
         Hs2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=2pRglKVzCga+ZAXMmneop8B/niMPmVeEm6iUeChOlnR/P+v8nOMH+mqgny/he9g867
         4n3tWCv3EMhB9DO5iR/NV+f8KZEo2qDmZoW65crWaau1hFufS7q+/mmQ9whP7HnM4RsM
         SECQFjCBEgeuwkKtLFm9wQ+rNspcy8qqK7OHqAd7BDxQPltpAFnp7xveK2NLGjoZFBIj
         ppCPNz27ygFFJZSR/Xst5DgydFzZ4Z653E2owE+EZ/ty2hCqolkf/UNsuBC7Xji9+Ea2
         IJr47yPz4noEURpA72K7r+Xk0Xcky/5RGQ7ttlVD3DOh96BfKxd9xdTmomPzL0rbrsh2
         EQEw==
X-Forwarded-Encrypted: i=1; AL+hErHH65g0P6MNXDCEtqzVXysu3/XVpJlTAMWcRFXTb7KfJkV7OMAExW7n7iT5VUNfgdT+DJEC4EZZGjWO@vger.kernel.org
X-Gm-Message-State: APuU4Z/B+WhlVvCONJHv52lIXwGYmnuuGaGuBsn0lMU7roUasdnJfQey
	FzGz7u7XhWmrWKpR2V+E4P7akZYkuv9UJXmLnQAB4lk+31ijx7NcJ9VKGTwTqk0AGLH5XN9t30k
	reSWqVUib6fdcR2pirGBYcqIMTP4SPeJt4H+/M6HC
X-Gm-Gg: AZFdTZcA5aOQznRkUuT+YkfdnQq+y3JPTeikfCyiR4GAj4rUHKAC42lcQ/puo4hGoGK
	z3MI5aKmK15RZUuDihQTc05tTsdkonFHAwr6LBwQAo5LLyUBvreLeGqUyAhvcDUstinfpMEomX4
	CcGlEVjwMdB/XrAZWXHNGG25fnj5NqdEq6/qJbe2cSvvLBeBSKXa67zRZwOorjhLoua4nUM3jRr
	ImKoe4/nnXG0lsmSAOLTy7Ihvef6ygirrWsJ8TvCwnIE7BNX7YMiNDOmoB3XUPdVDszLXMWxoL3
	1ZlE77G2/iK7Oe0PItHNJ7wrszlElzbfOSHsYyF0SY5k8CbM6gyrconbu7yzVBoCWn6f9eLe6Tj
	vwxq1wHKbesI0UdW7ucriIpzs/Lk21b592Cu1zDsje9wtaikMSdBGetiutvBMtwzUmX1ylum425
	YMMC41c6t25Zj0GvJOfbH7wUnTBfmELLBwRyu+4wbfAFjoKlWKU2EN+KWEHgREFaZa/38kipKSS
	5K98zSx
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
