Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=HVZWk1thFl2h70EHbeRd3jioWShG+GR9PvQU06ZUUdFmwLwduxSuRC2SNESeHAn45OGq
	 vXdRhmxmPLn7drz3drcSteCoitjVeSePRQIHWty0lUCzwNgVpdVD5xgRd8WRcoB7kjUbf
	 X+3D/3vQmvzDT4+t+LONIqCdnFNkt9EhrAc7rbPrF/RlQMFK0RGcWlGEiVdo2TNSCIffW
	 6Y8ww3ijGnOjLFn/zfFSUrExZwh9LZ3SPlMetxhH/1ghoXfGWAAEV53/jeIMytOjbsaO7
	 itWZ9P3RHvIFB4PG5kpXdozz0j+RsM4JJcLPfuVbCyy+FA3pbYyADMldSvSyc9EbwNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=1GUJnOJUxqTTrmDitbBht+kKOCx6ZuOX5MyQZvnerHU4wT3J2dqEJo1XQqofhVO6U2i4
	 rMaQQtNCTvjqVJB6mjWHFgwuY9E+m8jalPEzh8Cj7WAXxHyxL3pMPi/AkRF0YTDSsNoXk
	 Se4zvXlSicNO+qf4fnKQ+UfG9H/qp3D1At7M+O9RrzXheRWjCLrIIdsaQVv4G+uX18CIH
	 SHut810rQkGwQQ2ZuUKlE9vUPGRlrJasJCcWCdrERisdt7o+sKy76k8uXYMAVI+mO2r+a
	 hzmQ9NFAmkdlfUUdsS0uPNuyXxXB7cY5NQYnGDUW3yFE9qAwAwO9p7qA7ApH4unoPCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3B2606A690
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3B2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso11030835e9.1
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=MlyfD9VkbXddKrNdSpHqBN0HC8Gv0kVhcoN0ZeITLo3xjU0AiVLZNbDkj0Wlq4SLzj
         Qi19NBiDryrSSbRL42nrIIcrPWryIB4BcqgJUeG7rNHa5XbXpq8WA5hyB1iWGzAcf538
         agd+x3AGRQmkfhfM3UwEIwQdVkuz/gBPE0tPjdmUp/Qtb8sdqe5ARcg/73JqPnLDaGke
         1do172YDrGI0ay8QuYgyVNb/9y+AmiGoD7IBvfxdfp5oi6RX7QCT2Y78SjxlwsJtZ5mV
         CweIH7B9C8t33lb8+vwhefOGkc0UoIuaLnKu9ac3bnKvLN6FhvNhW/GMUzksfssLLsfr
         mY+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=NUt3ZqKO4pvTxBxNorB46iWmv/PVmqhl4Lk4BFLwlzY=;
        b=RSAuBld71HZCgE+FAfDd5giBOyQR1v+jwc6J7dAhpZuvpuxt0EPxJ6A2NMUOKApNXz
         B7Pjqh8l7cjJezW0gfV8cEnrFOYZrKRGaebJW+NfJ1xNMRQ6CJPGTRITsZATOlA4ODKo
         rdi9EiIDsYuu7A0IL+PPsJATuFjD7Q7V3BTVsIDb7pV+XfETu8mylo0qbXFIgL3d8M62
         f1Dn8zWY/3int5tHPMxb6+BSBuvkbOHvcxySJBQPqoBYRqN2+mcaUfThD/UyhtmHc6+F
         lF3/gahLfYxqsRUVqaKiFyKVV/BbT7j3vBg3YbiaTSoXJbaK0iL9sWUjWkBnpNJyYGJA
         dEbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=0RrFAs+NHMchmZ/+21y7K/XCGaFjWBKFFHZ98Zg5BAcbeOm6+11MUwVWsWxfC4Nlg/
         DKUiFA8Okq/dHDuMvfd7oB2iAzbGW+L3ZcHU9FpEtEKFRiByl/Z0LTLKHscDDuP3KKVg
         MoJsGhL3+ZcJW5L4BHE6ptzo3lMQNCYO6OrUVY9i+Z9f9qLCDOa4f96AE0C1tyq5PB7+
         Xbx4JK8+e6nJySQFrELtJUX2yb5WEdca/tFeYDCompmV5QptAPMjlv9FvF7foA1BfGcx
         79SfmaidG85HUOVnRdgJEQG4A0V4yrpEL9tx/T5klWPUGq5MgSSmG8HuSJGGRoBeJN8Z
         CjLA==
X-Forwarded-Encrypted: i=1; AL+hErEQ1rTbT69lbOLJbHWySerepOaPrdARMcl73wsgtu0QUZFt8HdMTVXQrhwMMeuxShkC7bAsBuTAQZk+@vger.kernel.org
X-Gm-Message-State: APuU4Z/EKc9SDqDEtUn4ZdOQ8IR8cbuSeJmY+IwBSjFd97Sdgr58KJN1
	vEASlj47NA1X19q3cLQgPZym1ycYyv34E6uoVJdrxuoZj/BpSyTBOn9FSFDSYvGYKVicrRZRBHy
	5WcxHdPLWwbm6G4llkiMC+d2pF9lSeLI=
X-Gm-Gg: AZFdTZfcdzws1GGATtECwWQPsnTqL+NlNCH/83RDwtgQW4ejBXfBXn9/a3I8csnA417
	oBW1lH8eBSILniPXS+8vinfj93kUFlmBoYpNdMyuRnLHSEV/zaF3dJe/1SYmK8L2L+aBivT8GYq
	/vj3M0zDU3n87uKw36UL/IewY8wQYAQVSWhkJR+5iBGUxS+tP1BXMossQ8MDZe79Hi5nDF93znD
	rsf0RrDbUg6uQGhkw9cGAqDV1vgOEByW3a5zekYzMXS0jHGbssEflYKi0a7EtsVyrjge7bAzFr2
	7unwgEMVCO1aH1M3lUBN8v9XRGMXwhR+zvBY9w6axSoGtYBKEMroM0FZwwLwIol4wAVlYX8zSmd
	BhD5ODeU6sp6+X65WcPHH1Pz7QLfzOVZ+lc5I69WyOodmeQfxiWY1vlSNHNg3Y32CRf/JxYq78e
	8VhlJS/yhPytfFkpr2N5a5hG3rCupnHUwvvhTO2vo=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
