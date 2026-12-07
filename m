Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684218;
	b=aMRTEFj9wvPPAfste4j1xqrpjXtvAFwDenbUTg6o01P4oHclpk480GmyNmon3AhlOs7T
	 ZMOtLNAusHVOo29724JCDt+7wDgqRzTSGjYTepUSLPle298f3+oz8WFi9N41b+WQX11jT
	 IslGE7lqXlkR70vcBecK4v/Gjsm77Q3xjhbRNw44ki64/uRn9x667igXjg9NC5Q/RXrdi
	 i53DyeUrZZ9cuhgBT35ugQR62t46+7SsHbWn3OdTD8yqUK+9plQCT/UMI33nBSV6qg6qT
	 Kpd2qBQ2EjiCbjQTBSo5awpKBjSk/XQyvr6K1C5UbGiUWoPXIAXA/UOJX/9zwlQSwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684218;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	b=e7k5K4RNf0ghX3/6p2o0yJimcxUZeX0x1qzigwUAXj7mJ4GI609x0tukR76w1jchl6Qk
	 yFaR3mwV6QH3xEaLOGCZx6O4pg15mSHHMiAaF8+Kq2wfKAW9/LJP5r4WXrF1Wkh52gm4h
	 t+gvkA0LptmZFpiZkmw5cG6uDygVqTB6mGpFFFcLttGJhDn9/S4xa056uP3a4XJQdG4Bo
	 G/WbhvKgbZfe0s/INJLzH6uvZW+yhWQodeb5yUjO0pMzhVtd3nRf+QgimpU12WAYtzkgU
	 d4ceGuIXQVTj6BmGDkJ5SGdgZJ4v4wWExJHrH7NLwBrlkjml5jCDBJAH48AwuDbrgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0D3606A33B
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87611F00A13
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684217;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LMXqIHHEQXOE6JIicfRb001iR4pQpSrKF9yGj6ZbWSJcE5NaB7zBDiK2/5wKTBJxc
	 D+jMqv3Z4XoMXtX4GxhT+zTkWRYyIHNfKIivYT9Vsy/ZAoCX6X1vEA9eMiks+fBAyw
	 m8aGXvAkgV+5+FmxFq8n2C4e+QkeM3RUxRMjJDFXqs1y+gtU04QGguEVp2/iA3LJ6O
	 LcOD6hPtLaYEk7BofUuGKfK7df+NteNBb+UhJOT9PUjBBGpv9G+FVjqApzeLIgMzmG
	 3A2M7LYcHwXr58tGwhJj4qoORTXDc9rkZxVTiqpfp/8D4WOJUvO7mvGMywQl7IlqFH
	 FsNcXH+i31JDw==
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92123971d1bso36112976d6.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 14:56:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHh64WEyxvQVrzlp2c+BNrWVfTFK97A3XTBU7GvE6OafqvMumwoj+NPmjf/DpUXw+Ekf8pzBUW37Vrq@vger.kernel.org
X-Gm-Message-State: AB4q+uE0nnNDD4lCKVPe0AsgFX99Do7Wi0qecI/sNLLk0Ms0KSeapIef
	6gJq4z5eYznNGpwxzSRM7obFLr3+K/3/wrJv19/BAv5dMMPNKmTt9i46uKIcBDQ2vLA2U3lMIPD
	Fnjc2wgsEkC/72sPQhY+ZhqPEoqI9Fx0=
X-Received: by 2002:ad4:5aac:0:b0:921:d697:9f51 with SMTP id
 6a1803df08f44-921e267fd2bmr167203346d6.48.1796684216672; Mon, 07 Dec 2026
 14:56:56 -0800 (PST)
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
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
 <undine-1796398914565982910-3410a3bada702b0f@undined.local>
 <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <20261207150759.0c42485d@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 14:56:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
X-Gm-Features: Aa3M54oUNi3y-EbRvpXI653lfcq5z1PL9fs4LNShBwGBy6AUA93cHi4GfiEMbhc
Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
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

Hi Steven,

On Mon, Dec 7, 2026 at 12:08=E2=80=AFPM Steven Rostedt <rostedt@goodmis.org=
> wrote:
[...]
> Note, all of kernel/trace has notrace by default, unless you enable the n=
ew
> config CONFIG_FUNCTION_SELF_TRACING, which does selective enabling of fil=
es
> in the directory and makes sure all functions that should not be traced a=
re
> marked with notrace.
>
> There are likely a few places in ftrace.h that needs no trace that
> currently has inline (like function_graph_enter()).
>
> > > Yes, I think that approach should work. In any case, I believe it wou=
ld
> > > be better to introduce a post-build tool that performs static analysi=
s.
> > > Steve, what do you think?
> >
> > Thanks Masami!
> >
> > To ensure we are on the same page, the next step would be:
> >
> > 1. Thoroughly review all instances of "inline" in the tracing subsystem=
.
> >    Add necessary "notrace" to functions that should not be traced.
>
> You shouldn't need to look at the kernel/trace directory, as that's
> something that shouldn't be bothered with it.

To confirm, we mostly need to look at ftrace.h and trace functions in
arch/*. Is this correct?

> > 2. Move notrace from "inline" to "__always_inline". This is just like t=
he
> >    set does now.
>
> Well, notrace shouldn't need to be part of __always_inline as an inlined
> function is never traced ;-)

It appears to me that __always_inline doesn't guarantee there is no
out-of-line version of the function. There are multiple reasons for this:
1. An __always_inline function can be called via a function pointer, for
   example, tcp6_gro_receive.
2. An __always_inline function defined in .c file can be called from anothe=
r
   file, for example, current_obj_cgroup.

Therefore, I think we still need notrace in __always_inline. 22/22 of v2 he=
re
actually includes this change. WDYT?

Thanks,
Song
