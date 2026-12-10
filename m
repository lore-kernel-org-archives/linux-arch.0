Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862390;
	b=1hLpTWf7HWPKacf02F1GK5iwblWOQnd4Vt+HeA5OIgjo7Qtq+uu/OrI+oB5hauC40bO9
	 ohE1ZlBgHVITPE0otntue3TeCXSAKF3ptpqrfbXxgByG6rTQzqht8RRykU3wkDzH0A13A
	 1lHUMqKxkhPMPwf2EFFyz80UJKLE+Dd2UyIYjl47auOLkFdSIvbY52sjTfWSZAmuQdYB5
	 9ofgkBYx7pQUnnP5ztsNT4nPp43auCWcfyQ6zbRZXqd588GPOd6LZ6JGyOkh1iLJx6kTN
	 dxn0/UM7v2LqPO/0eeun3EVA2KHYUjGHn5N+h8Vg2s1C/7PLxHiuSJ4d48+g7z4QWYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
	b=uR+BPc6G1YJa1+1e0tfmqlhSfVK24OcrR9fujdxvpaB19Y+zI9LcKq+ww3cEbg8t74J1
	 5fKxpdWaVDypCCqmGSyyNwIDF5Z/ijiGvKxxMu9KhJSNRTnqB3qvZs8bJIkVIaIsM0aBe
	 OlpnAFFc/72/9LkJ6bz9SaHnDEVS7/wHYODg5V8aZxhYJJ/Ul+y71O+WDGlhs7/UH5fp8
	 zubcZiCYBkc3/IUDb3XVGPe+tztrY0XCtRieeOMftBmn1NiKARetdkQhMEWP2bLdgcI0X
	 o6JBM7Ax31OPl5pFZBBr0kF5AyJKZajKHOnX+fbNQHzTHw8LboY1mriZ9+4nWhm4eKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A979B606A31A
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 00:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A979B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RnLjTwB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso11412795e9.3
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 16:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862388; cv=none;
        d=google.com; s=arc-20260327;
        b=oeMUKRgA/R0AYZmDlK85fkffImMhKXv4eiD6eK8hwQzSSKIluFA3v7kCvBOPcQ+mwI
         vFPuE7rUj7CCT/911zZRMQgf92h3zw76gytS2YVw/CDnW/9/FkUTgxCyMY8fC9grdwW6
         YsVjF2bMU/oJ4POlNvGYQuNnd3CMlzedkp+fh+RwQ/0jyuEy2w8J63nMCe2J8j2Yn3vG
         ox1e3u3Zrl72Q50JIX5DPCvPHdUpQGDnP6g0Nk0w+D00cXTqvhfDr0P8We4uZghW0VYU
         KZjAHZFh+EVnCTY5OBwYL4FDdU+lqnZ+q8scD6NmWoyJsUR4IumWG16/b7yjjBzxxJoQ
         G1Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        fh=34FwIZGAErq8h4NuBVPkIFOueXPmGaczJF7bHKZgmd4=;
        b=PAVnJV3615+XZaw9MqSL/GVtGFez8JxZoBkbB89rt0C/Q4PbNNng1d6/lfCeePk9Bu
         4+fNAh4273UaWdg8HiL+V6Ghk/n1mqehzg+CZ+9is0Yvmp7Jkqx9uENxgmPmp1mBswGf
         64t87l5DnE22uo80/y9c6x1ruUqpVTdXuNN3bO7oKKWwjB9wlkbXMwJ+2ZZbNAMnRcOy
         7a7HCRLyCo7J9DEqintSebnUmcwb2LOCMYJ2gOiiccBYLOR/O6neBPaUJpacsrhnyo3K
         7ospTF3d7gGZWnWNnUnoXDE5znlDyc3lG1tEtkqLTFCBQHiupEY8GHGmOzc22ZdXHHts
         olWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862388; x=1797467188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=0RnLjTwB7hK3NGOFJk8q+9ilF+q+vnssICTlTUWp5UPvBPhDlwW6y90mZWjMLux/qb
         TepGpKrkHTNae02PxeXncsl/sI/As7/DYaK3BTYetJUfm0gn8w8rkN4NtEZvDu8VqSBY
         w3NGrw2ZtiWn3s95ON4rOpAme3YxA3iMREJ5yWUJ52wwjFIoH0Zvpc33biqFc1oeCmIc
         kBIQUJZPqMFedIAAQknBZG4DaT6ehdgSVNFuPMjiI+UOUK8OWAB02aVHDu23gz931kI0
         pDWE1SSCsw+aULBUYVTUF9ynBs7yXpoCj3ow+8yPNTZ7tJ0mRxXxDrCYLwfa+1AZpIfe
         nyWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862388; x=1797467188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQcWXgUblH31v/GCI2mbghLs2OKnaMmiSnDvg8Vy9XA=;
        b=LtmRDUertcAIQI2lwz6cc+7k9DhPYee7BQ02SZyPCQPE8Y1NCL8ZoYI7WXlMiXHuzj
         /glV1etQ4fKRKaHGSbFaq7eHoksaQIN+qqXk7CkY8JgNGpyBu7ADYAc5BNljyaR4stvY
         mQsotCWg00gsdu0b4ntsF3FElD7vIOJ8S4t/+Fg6EzrtSjmyDCJZv15zospx9WoeCtoM
         K2QzFCAsKa9s6i/j9k9cnUH/e7JuwAF0xoD50jQXlpLkKwfchg3W5Ve6zSra8fCgTBbB
         TxRQ1ggMN7N6i3YdTLah+en0Y3E+8uhE6F7AWC7g1t1b2Uups8oxQ5zMqjDk9kYuazav
         dtqw==
X-Forwarded-Encrypted: i=1; AL+hErGCnshHIqkTrLi9NDurjTjaQyYFEqvdS/arEccbUCHi4TK//6R2ibWpmDe/MhIR+AtmUGxH/dNf0yXr@vger.kernel.org
X-Gm-Message-State: APuU4Z+bJJQFhjG3JdguBzPEVReHCep9u09kwrMWGy2OJR35qlLsZurN
	sQgHAsOgBid4WvIMCuQgv3wzRJcUuJ4nBHvRnnDjMzCdeva5ig5lXJAxscz4EoJbLTsNeKnRPsN
	BjLllAO4M1C5fQTiNqf7oYL9rBFns39g=
X-Gm-Gg: AZFdTZe9t0JCiMhax7TAbvvDNqJWX/YbUteXKeS6rG2Rpw7FKYHOL6c89oYxTIBHxx3
	Kx2kaee1Q97cPW/AvUlfg4lYxK3VtkhAZr/QBy8SX6mOiLYioE7wnjHysIp3hYGaDiRMLUhjGSw
	6UfKziuoyl9pOXm3oEIqvk+HkI0M6Oi1aH3Urt4XciidbP5dzf1CN8AnWe8mNxFG5UMHTw+XNap
	S3OCjV9M4AXerucoGK3JQhfeP4dA9zGfcg0Ee12+X9QJgCQAiNrgtkL68bLKVSntffPUszUJRPa
	j4EbLsd4w1xYTJqELUlBmDpPdwgrdMfJXY3ilpJ1fDqtm+gAOCqJkzeqb+6JIuHT9n9JvPx2GDn
	WAM/3ZGSnHJ/iLMDvGC5YnjakGZrx1FC3n5ZRzkihPkDEDsqh/PqMRVrsrxpKOOM9ifBDtN53Gq
	9pH+qZkuBNV4J7/qMhzxZ/dUoAeJPFIqXKzGEV74s=
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id
 5b1f17b1804b1-4bc0ed408dfmr60160455e9.10.1796862387971; Wed, 09 Dec 2026
 16:26:27 -0800 (PST)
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
 <87jyli3tda.fsf@oracle.com>
In-Reply-To: <87jyli3tda.fsf@oracle.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 16:26:16 -0800
X-Gm-Features: Aa3M54rAI8W6lsM1EYjBApgjRD6LHXAZ_t_hChrDmLj25oc9EDM1chcosSu6ZoQ
Message-ID: <CAEf4BzbLi_0g=xPp9BkpzUkCxKiv4uFnz+T=YdV3K8R_v=ZQBQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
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

On Wed, Dec 9, 2026 at 3:51=E2=80=AFPM Stephen Brennan
<stephen.s.brennan@oracle.com> wrote:
>
> Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:
> > On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@or=
acle.com> wrote:
> >> > Since this extra BTF data is not expected to be frequently used, we =
need
> >> > a way to have it enabled without costing much system memory. We use =
the
> >> > same tristate approach as was introduced for BTF inline call site in=
fo:
> >> > a new "vmlinux.global" sysfs file is created. The data itself can be
> >> > built-in, or built as a module which is loaded on demand.
> >>
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> I can't really speak to this. I'll let Alexei explain his reasoning.
> I'm willing to go either way maintainers prefer. At this point I have
> both approaches implemented and ready to share :)
>
> >> vmlinux.inline is loaded on demand already.
> >> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> >> The kernel code doesn't change, and the next kind of debug info can go
> >> there too.
> >>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >>
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> Yes, though this isn't as helpful as you'd think. It does avoid type
> mismatches. However, unless there is a way for a user to specify *which*
> static global by that name they want, the user can't reliably look up
> that variable anyway. Most of the time we lookup variables by name, not
> memory address.

user can at least enumerate all of them and have their type and
address. you can imagine situations where what you got is address and
you'd like to figure out which global variable it overlaps with (if
any).

also, why can't we encode CU path in DATASEC name or something along
those lines? or, you can have decl_tag attached to each VAR with
file:line info, or something.

all this is super custom convention, which is why having it in
separate vmlinux.globals would make it a bit more palatable, IMO

>
> Drgn can disambiguate variables using the filename of the CU that
> defines them[1]. This works for DWARF, but BTF doesn't have the
> necessary info.  It would be interesting to add such information to the
> BTF, if feasible. But I don't think it's necessary for this to be very
> useful as-is. Oracle currently uses drgn with CTF, which doesn't have
> the capability to disambiguate duplicate static globals either. It
> hasn't posed a problem to us.
>
> [1]: https://drgn.readthedocs.io/en/latest/api_reference.html#drgn.Progra=
m.variable
>
> Thanks,
> Stephen
>
> >> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> >> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> >> renamed. The diff doesn't do that.
> >>
> >> It replaces the whole series:
> >>
> >
> > [...]
